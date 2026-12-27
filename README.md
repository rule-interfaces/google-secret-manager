# google-secret-manager

An unofficial interface for the Google API. Not affiliated with Google.

Google's Secret Manager API in Swift.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-secret-manager", branch: "main")`
- `.product(name: "Google Secret Manager", package: "google-secret-manager")`
- `.product(name: "Google Secret Manager HTTP Client", package: "google-secret-manager")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Secret Manager Test Support", package: "google-secret-manager")`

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

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/secretmanager.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/74974bffca749de796f2156a42beba36873053a6/discoveries/secretmanager.v1.json) of googleapis/discovery-artifact-manager, revision 20261211, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Secret Manager Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
