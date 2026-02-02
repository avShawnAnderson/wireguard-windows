## Plan: Elevation-Or-Group Access Policy

I will adjust the enforcement logic so that a user is allowed when either the existing group membership check passes (keep the current group, i.e., Builtin Administrators) or the process token is elevated, and then apply this consistently across the UI startup checks, manager session gating, and IPC authorization. This keeps the existing group-based policy intact while adding the elevated-token allowance you requested. I will also update documentation and add targeted tests around the membership/elevation helpers to lock in the new behavior.

**Steps**
1. Update the core policy helper in [elevate/membership.go](elevate/membership.go#L12-L36) by either extending `TokenIsElevatedOrElevatable()` or introducing a new helper (e.g., `TokenIsElevatedOrAdmin()`) that returns true if `token.IsElevated()` or `isAdmin()` succeeds; then migrate callers to this new policy decision.
2. Apply the new policy at startup UX gates in [main.go](main.go#L112-L128) so `checkForAdminGroup()` and `checkForAdminDesktop()` accept either group membership or elevated token (as defined by the updated helper).
3. Update manager session gating in [manager/service.go](manager/service.go#L78-L110) to allow UI sessions when the token is elevated even if group membership fails, while preserving the Limited Operator UI path (Network Configuration Operators) as-is.
4. Reconcile IPC admin-only restrictions in [manager/ipc_server.go](manager/ipc_server.go#L44-L71) and the redaction/denial paths in [manager/ipc_server.go](manager/ipc_server.go#L154-L201) and [manager/ipc_server.go](manager/ipc_server.go#L227-L265) so elevated sessions are treated as admin regardless of group membership.
5. Update documentation in [docs/attacksurface.md](docs/attacksurface.md#L33-L34) to describe the new OR policy (group membership or elevated token) and how it affects UI gating and IPC authorization.
6. Add tests around the policy helper in [elevate/membership.go](elevate/membership.go#L12-L36) using the current process token to validate: (a) elevated token yields allow even if group membership check is false, and (b) group membership still yields allow. If necessary, guard tests to skip when not running elevated to avoid false failures.

**Verification**
- Run Go tests for the updated packages: `go test ./elevate ./manager ./conf`
- Manual check: start the UI under an elevated token that is not in the admin group (per your environment), confirm UI starts and admin-only IPC paths work.

**Decisions**
- Keep the current group check unchanged (Builtin Administrators) and add an elevated-token OR path.
- Preserve Limited Operator UI behavior while elevating admin-equivalent access for elevated tokens.
