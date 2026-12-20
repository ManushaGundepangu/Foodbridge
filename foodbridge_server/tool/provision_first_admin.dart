import 'dart:io';

import 'package:foodbridge_server/src/generated/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

const _targetEmail = 'manushagundepangu@gmail.com';
const _confirmationFlag = '--confirm-email';

Future<void> main(List<String> args) async {
  if (args.length != 2 ||
      args[0] != _confirmationFlag ||
      args[1] != _targetEmail) {
    stderr.writeln(
      'This one-time tool is restricted to $_targetEmail.\n'
      'Run it with: dart run tool\\provision_first_admin.dart '
      '$_confirmationFlag $_targetEmail',
    );
    exitCode = 64;
    return;
  }

  final pod = Serverpod(
    const ['--role=maintenance'],
    configOverride: (config) => config.copyWith(
      applyMigrations: false,
      applyRepairMigration: false,
      futureCallExecutionEnabled: false,
      healthCheckInterval: Duration.zero,
    ),
  );
  pod.initializeAuthServices(
    tokenManagerBuilders: [JwtConfigFromPasswords()],
    identityProviderBuilders: [
      ServerpodCloudEmailIdpConfig(appDisplayName: 'foodbridge'),
    ],
  );

  try {
    await pod.start(runInGuardedZone: false);
    final result = await pod.withSession((session) async {
      late UuidValue authUserId;
      late Set<String> previousScopeNames;
      late bool previouslyBlocked;
      var alreadyAdministrator = false;

      await session.db.transaction((transaction) async {
        final profiles = await AuthServices.instance.userProfiles.admin
            .listUserProfiles(
              session,
              email: _targetEmail,
              limit: 2,
              transaction: transaction,
            );
        if (profiles.length != 1 || profiles.single.email != _targetEmail) {
          throw StateError(
            'Expected exactly one Serverpod account with email $_targetEmail; '
            'found ${profiles.length}. No changes were made.',
          );
        }

        authUserId = profiles.single.authUserId;
        final authUser = await AuthServices.instance.authUsers.get(
          session,
          authUserId: authUserId,
          transaction: transaction,
        );
        if (authUser.blocked) {
          throw StateError(
            'The account is blocked. No scopes or profile data were changed.',
          );
        }

        previousScopeNames = Set<String>.from(authUser.scopeNames);
        previouslyBlocked = authUser.blocked;
        if (previousScopeNames.contains(Scope.admin.name)) {
          alreadyAdministrator = true;
          return;
        }

        final updatedScopes = <Scope>{
          for (final scopeName in previousScopeNames) Scope(scopeName),
          Scope.admin,
        };
        await AuthServices.instance.authUsers.update(
          session,
          authUserId: authUserId,
          scopes: updatedScopes,
          transaction: transaction,
        );

        final updatedUser = await AuthServices.instance.authUsers.get(
          session,
          authUserId: authUserId,
          transaction: transaction,
        );
        if (!updatedUser.scopeNames.contains(Scope.admin.name) ||
            !updatedUser.scopeNames.containsAll(previousScopeNames) ||
            updatedUser.blocked != previouslyBlocked) {
          throw StateError(
            'Scope verification failed. The transaction was rolled back.',
          );
        }
      });

      final committedUser = await AuthServices.instance.authUsers.get(
        session,
        authUserId: authUserId,
      );
      if (!committedUser.scopeNames.contains(Scope.admin.name) ||
          !committedUser.scopeNames.containsAll(previousScopeNames) ||
          committedUser.blocked != previouslyBlocked) {
        throw StateError(
          'Post-commit verification failed for $_targetEmail.',
        );
      }

      return (
        alreadyAdministrator: alreadyAdministrator,
        preservedScopeCount: previousScopeNames.length,
      );
    }, enableLogging: false);

    if (result.alreadyAdministrator) {
      stdout.writeln(
        '$_targetEmail already has Scope.admin; no changes were needed.',
      );
    } else {
      stdout.writeln('Granted Scope.admin to $_targetEmail.');
    }
    stdout.writeln(
      'Verified after commit; preserved all ${result.preservedScopeCount} '
      'existing scope(s), account status, and profile data.',
    );
  } catch (error) {
    stderr.writeln('Admin provisioning failed: $error');
    exitCode = 1;
  } finally {
    if (pod.isStartupComplete) {
      await pod.shutdown(exitProcess: false);
    }
  }
}
