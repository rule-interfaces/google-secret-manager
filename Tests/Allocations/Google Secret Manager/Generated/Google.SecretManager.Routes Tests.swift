#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Secret_Manager
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Backups.List.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Backups.List.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Backups.Create.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Create.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Backups.Get.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Get.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Backups.Update.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Update.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Backups.Delete.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Delete.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Backups.Restore.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Backups.Restore.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Operations.Cancel.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Operations.Get.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Operations.List.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Access.route", expected: 5) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Access.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Destroy.route", expected: 5) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Destroy.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Disable.route", expected: 5) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Disable.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Enable.route", expected: 5) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Enable.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Get.route", expected: 5) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Get.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.List.route", expected: 5) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.List.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.AddVersion.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.AddVersion.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.List.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.List.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Create.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Create.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Get.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Get.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Update.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Update.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Delete.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Delete.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.EnableManagedRotation.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.EnableManagedRotation.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.GetIamPolicy.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.RotateSecret.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.RotateSecret.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.SetIamPolicy.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Secrets.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Secrets.TestIamPermissions.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.Get.route", expected: 3) { Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.Get.route) }
            Self.record("GoogleSecretManagerContracts.API.Projects.Locations.List.route", expected: 3) { Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Locations.List.route) }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Access.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Access.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Destroy.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Destroy.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Disable.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Disable.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Enable.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Enable.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Get.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Get.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Versions.List.route", expected: 4) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Versions.List.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.AddVersion.route", expected: 3) { Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.AddVersion.route) }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.List.route", expected: 3) { Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.List.route) }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Create.route", expected: 3) { Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Create.route) }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Get.route", expected: 3) { Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Get.route) }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Update.route", expected: 3) { Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Update.route) }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.Delete.route", expected: 3) { Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.Delete.route) }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.EnableManagedRotation.route", expected: 3) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.EnableManagedRotation.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.GetIamPolicy.route", expected: 3) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.GetIamPolicy.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.RotateSecret.route", expected: 3) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.RotateSecret.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.SetIamPolicy.route", expected: 3) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.SetIamPolicy.route)
            }
            Self.record("GoogleSecretManagerContracts.API.Projects.Secrets.TestIamPermissions.route", expected: 3) {
                Benchmark.consume(GoogleSecretManagerContracts.API.Projects.Secrets.TestIamPermissions.route)
            }
        }
    }
#endif
