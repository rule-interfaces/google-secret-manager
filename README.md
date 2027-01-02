# google-secret-manager

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Google's Secret Manager API in Swift.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-secret-manager", branch: "main")`
- `.product(name: "Google Secret Manager", package: "google-secret-manager")`
- `.product(name: "Google Secret Manager HTTP Client", package: "google-secret-manager")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Secret Manager Test Support", package: "google-secret-manager")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

The client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one. A server signs in with the key file of a service account, through the product `Google Identity Service` (trait `Service`); `http` is an `HTTP.Client`, and the session asks for a new token before the old one ends, so ask it for `access()` before each use:

```swift
let account = try Google.Identity.Service.Account(file: file)
let session = Google.Identity.Service.Session(
    account,
    scope: "https://www.googleapis.com/auth/cloud-platform",
    over: Google.Identity.Tokens(over: Google.Identity.client(over: http)),
    clock: Clock.Wall { Time.Instant.realtime() }
)
let secrets = Google.SecretManager.API(over: try Google.SecretManager.client(access: try await session.access(), over: http))
```

A program that runs at Google needs no key: `Google.Identity.Service.Session(over: Google.Identity.Metadata(over: Google.Identity.client(over: http)), clock: clock)`.

`swift run --traits Generator "Google Secret Manager Generator" generate` writes the files in the `Generated` folders again, and `coverage` in its place lists what is missing.

## Products

- `Google Secret Manager` (library)
- `Google Secret Manager HTTP Client` (library)
- `Google Secret Manager Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Google_SecretManager_Types

- `Google.SecretManager` (enum)
- `Google.SecretManager.AccessSecretVersionResponse` (struct)
- `Google.SecretManager.AuditConfig` (struct)
- `Google.SecretManager.AuditLogConfig` (struct)
- `Google.SecretManager.AuditLogConfig.LogType` (enum)
- `Google.SecretManager.Automatic` (struct)
- `Google.SecretManager.AutomaticStatus` (struct)
- `Google.SecretManager.Backup` (struct)
- `Google.SecretManager.Backup.State` (enum)
- `Google.SecretManager.Binding` (struct)
- `Google.SecretManager.CloudSqlSingleUserCredentials` (struct)
- `Google.SecretManager.CustomerManagedEncryption` (struct)
- `Google.SecretManager.CustomerManagedEncryptionStatus` (struct)
- `Google.SecretManager.Expr` (struct)
- `Google.SecretManager.Failure` (enum)
- `Google.SecretManager.Failure.Explanation` (struct)
- `Google.SecretManager.Failure.Refusal` (struct)
- `Google.SecretManager.Failure.Refusal.Body` (typealias)
- `Google.SecretManager.Failure.Refusal.Buffer` (typealias)
- `Google.SecretManager.Failure.Refusal.Failure` (typealias)
- `Google.SecretManager.Failure.Refusal.Input` (typealias)
- `Google.SecretManager.Failure.Refusal.Output` (typealias)
- `Google.SecretManager.ListBackupsResponse` (struct)
- `Google.SecretManager.ListLocationsResponse` (struct)
- `Google.SecretManager.ListOperationsResponse` (struct)
- `Google.SecretManager.ListSecretVersionsResponse` (struct)
- `Google.SecretManager.ListSecretsResponse` (struct)
- `Google.SecretManager.Location` (struct)
- `Google.SecretManager.ManagedRotationStatus` (struct)
- `Google.SecretManager.ManagedRotationStatus.State` (enum)
- `Google.SecretManager.Operation` (struct)
- `Google.SecretManager.Policy` (struct)
- `Google.SecretManager.Replica` (struct)
- `Google.SecretManager.ReplicaStatus` (struct)
- `Google.SecretManager.Replication` (struct)
- `Google.SecretManager.ReplicationStatus` (struct)
- `Google.SecretManager.ResourcePolicyMember` (struct)
- `Google.SecretManager.Rotation` (struct)
- `Google.SecretManager.Secret` (struct)
- `Google.SecretManager.Secret.SecretType` (enum)
- `Google.SecretManager.Secret.State` (enum)
- `Google.SecretManager.SecretPayload` (struct)
- `Google.SecretManager.SecretVersion` (struct)
- `Google.SecretManager.SecretVersion.State` (enum)
- `Google.SecretManager.Status` (struct)
- `Google.SecretManager.TestIamPermissionsResponse` (struct)
- `Google.SecretManager.Topic` (struct)
- `Google.SecretManager.UserManaged` (struct)
- `Google.SecretManager.UserManagedStatus` (struct)

### Google_Secret_Manager

- `Google.SecretManager.API` (typealias)
- `Google.SecretManager.Path` (struct)
- `Google.SecretManager.Path.Project` (struct)
- `Google.SecretManager.Path.Project.Location` (struct)
- `Google.SecretManager.Path.Project.Location.Backup` (struct)
- `Google.SecretManager.Path.Project.Location.Backups` (struct)
- `Google.SecretManager.Path.Project.Location.Operation` (struct)
- `Google.SecretManager.Path.Project.Location.Operations` (struct)
- `Google.SecretManager.Path.Project.Location.Secret` (struct)
- `Google.SecretManager.Path.Project.Location.Secret.Version` (struct)
- `Google.SecretManager.Path.Project.Location.Secret.Versions` (struct)
- `Google.SecretManager.Path.Project.Location.Secrets` (struct)
- `Google.SecretManager.Path.Project.Locations` (struct)
- `Google.SecretManager.Path.Project.Secret` (struct)
- `Google.SecretManager.Path.Project.Secret.Version` (struct)
- `Google.SecretManager.Path.Project.Secret.Versions` (struct)
- `Google.SecretManager.Path.Project.Secrets` (struct)
- `Google.SecretManager.Path.Projects` (struct)
- `GoogleSecretManagerContracts` (enum)
- `GoogleSecretManagerContracts.API` (struct)
- `GoogleSecretManagerContracts.API.Interface` (protocol)
- `GoogleSecretManagerContracts.API.Projects` (struct)
- `GoogleSecretManagerContracts.API.Projects.Interface` (protocol)
- `GoogleSecretManagerContracts.API.Projects.Locations` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Interface` (protocol)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Create.State` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.CreateQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.DeleteQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.ListQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Restore` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.Update.State` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Backups.Request.UpdateQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Interface` (protocol)
- `GoogleSecretManagerContracts.API.Projects.Locations.Operations` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Operations.Interface` (protocol)
- `GoogleSecretManagerContracts.API.Projects.Locations.Operations.Request` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Operations.Request.ListQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Request` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Request.ListQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Interface` (protocol)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.AddVersion` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create.SecretType` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Create.State` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.CreateQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.DeleteQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.EnableManagedRotation` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.GetIamPolicyQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.ListQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.SetIamPolicy` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.TestIamPermissions` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update.SecretType` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.Update.State` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Request.UpdateQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Interface` (protocol)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request` (enum)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Destroy` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Disable` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.Enable` (struct)
- `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions.Request.ListQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Interface` (protocol)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request` (enum)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.AddVersion` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.Create` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.Create.SecretType` (enum)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.Create.State` (enum)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.CreateQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.DeleteQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.EnableManagedRotation` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.GetIamPolicyQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.ListQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.SetIamPolicy` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.TestIamPermissions` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.Update` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.Update.SecretType` (enum)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.Update.State` (enum)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Request.UpdateQuery` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Versions` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Interface` (protocol)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Request` (enum)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Request.Destroy` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Request.Disable` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Request.Enable` (struct)
- `GoogleSecretManagerContracts.API.Projects.Secrets.Versions.Request.ListQuery` (struct)

### Google_Secret_Manager_Test_Support

- `GoogleSecretManagerContracts.API.Laws` (enum)

## Operations

### `GoogleSecretManagerContracts.API.Projects.Locations`

- `get(projectId:locationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/locations`

### `GoogleSecretManagerContracts.API.Projects.Locations.Backups`

- `restore(projectId:locationId:backupId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/backups/{backupId}:restore`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/backups`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/backups`
- `get(projectId:locationId:backupId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/backups/{backupId}`
- `update(projectId:locationId:backupId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/backups/{backupId}`
- `delete(projectId:locationId:backupId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/backups/{backupId}`

### `GoogleSecretManagerContracts.API.Projects.Locations.Operations`

- `cancel(projectId:locationId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}:cancel`
- `get(projectId:locationId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/operations`

### `GoogleSecretManagerContracts.API.Projects.Locations.Secrets`

- `addVersion(projectId:locationId:secretId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}:addVersion`
- `enableManagedRotation(projectId:locationId:secretId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}:enableManagedRotation`
- `getIamPolicy(projectId:locationId:secretId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}:getIamPolicy`
- `rotateSecret(projectId:locationId:secretId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}:rotateSecret`
- `setIamPolicy(projectId:locationId:secretId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:secretId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/secrets`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/secrets`
- `get(projectId:locationId:secretId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}`
- `update(projectId:locationId:secretId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}`
- `delete(projectId:locationId:secretId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}`

### `GoogleSecretManagerContracts.API.Projects.Locations.Secrets.Versions`

- `access(projectId:locationId:secretId:versionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}/versions/{versionId}:access`
- `destroy(projectId:locationId:secretId:versionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}/versions/{versionId}:destroy`
- `disable(projectId:locationId:secretId:versionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}/versions/{versionId}:disable`
- `enable(projectId:locationId:secretId:versionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}/versions/{versionId}:enable`
- `get(projectId:locationId:secretId:versionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}/versions/{versionId}`
- `list(projectId:locationId:secretId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/secrets/{secretId}/versions`

### `GoogleSecretManagerContracts.API.Projects.Secrets`

- `addVersion(projectId:secretId:_:)`: `POST /v1/projects/{projectId}/secrets/{secretId}:addVersion`
- `enableManagedRotation(projectId:secretId:_:)`: `POST /v1/projects/{projectId}/secrets/{secretId}:enableManagedRotation`
- `getIamPolicy(projectId:secretId:_:)`: `GET /v1/projects/{projectId}/secrets/{secretId}:getIamPolicy`
- `rotateSecret(projectId:secretId:_:)`: `POST /v1/projects/{projectId}/secrets/{secretId}:rotateSecret`
- `setIamPolicy(projectId:secretId:_:)`: `POST /v1/projects/{projectId}/secrets/{secretId}:setIamPolicy`
- `testIamPermissions(projectId:secretId:_:)`: `POST /v1/projects/{projectId}/secrets/{secretId}:testIamPermissions`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/secrets`
- `create(projectId:_:_:)`: `POST /v1/projects/{projectId}/secrets`
- `get(projectId:secretId:)`: `GET /v1/projects/{projectId}/secrets/{secretId}`
- `update(projectId:secretId:_:_:)`: `PATCH /v1/projects/{projectId}/secrets/{secretId}`
- `delete(projectId:secretId:_:)`: `DELETE /v1/projects/{projectId}/secrets/{secretId}`

### `GoogleSecretManagerContracts.API.Projects.Secrets.Versions`

- `access(projectId:secretId:versionId:)`: `GET /v1/projects/{projectId}/secrets/{secretId}/versions/{versionId}:access`
- `destroy(projectId:secretId:versionId:_:)`: `POST /v1/projects/{projectId}/secrets/{secretId}/versions/{versionId}:destroy`
- `disable(projectId:secretId:versionId:_:)`: `POST /v1/projects/{projectId}/secrets/{secretId}/versions/{versionId}:disable`
- `enable(projectId:secretId:versionId:_:)`: `POST /v1/projects/{projectId}/secrets/{secretId}/versions/{versionId}:enable`
- `get(projectId:secretId:versionId:)`: `GET /v1/projects/{projectId}/secrets/{secretId}/versions/{versionId}`
- `list(projectId:secretId:_:)`: `GET /v1/projects/{projectId}/secrets/{secretId}/versions`

## Laws

- `Google.SecretManager.API.Laws.reads(_:)`

## Left out

- `OperationMetadata` and `Progress`: the description declares these messages, and no operation takes or gives them.
- The value of a secret once taken out of its payload: the types give `hidden` for `SecretPayload` and for the database password of managed rotation in every printed form, but `payload.data` itself prints as its bytes, and the request that `HTTP.Client` sends holds the value.
- Regional addresses: the client takes an origin argument, such as `https://secretmanager.europe-west4.rep.googleapis.com`, for the calls under `locations`.
- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one. A server signs in with the key file of a service account, through the product `Google Identity Service` (trait `Service`); `http` is an `HTTP.Client`, and the session asks for a new token before the old one ends, so ask it for `access()` before each use:

  ```swift
  let account = try Google.Identity.Service.Account(file: file)
  let session = Google.Identity.Service.Session(
      account,
      scope: "https://www.googleapis.com/auth/cloud-platform",
      over: Google.Identity.Tokens(over: Google.Identity.client(over: http)),
      clock: Clock.Wall { Time.Instant.realtime() }
  )
  let secrets = Google.SecretManager.API(over: try Google.SecretManager.client(access: try await session.access(), over: http))
  ```

  A program that runs at Google needs no key: `Google.Identity.Service.Session(over: Google.Identity.Metadata(over: Google.Identity.client(over: http)), clock: clock)`.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/secretmanager.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/secretmanager.v1.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Secret Manager Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
