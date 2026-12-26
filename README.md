# amazon-secrets-manager

An unofficial interface for the Amazon API. Not affiliated with Amazon.

The whole API of Amazon Secrets Manager in Swift: contracts, types and a signed HTTP client

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-secrets-manager", branch: "main")`
- `.product(name: "Amazon Secrets Manager", package: "amazon-secrets-manager")`
- `.product(name: "Amazon Secrets Manager HTTP Client", package: "amazon-secrets-manager")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon Secrets Manager Test Support", package: "amazon-secrets-manager")`

## Products

- `Amazon Secrets Manager` (library)
- `Amazon Secrets Manager HTTP Client` (library)
- `Amazon Secrets Manager Test Support` (library)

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

### `AmazonSecretsManagerContracts.API`

- `associateCrossAccountReplica(_:)`: `POST /`
- `batchGetSecretValue(_:)`: `POST /`
- `cancelRotateSecret(_:)`: `POST /`
- `createSecret(_:)`: `POST /`
- `deleteResourcePolicy(_:)`: `POST /`
- `deleteSecret(_:)`: `POST /`
- `describeSecret(_:)`: `POST /`
- `disassociateCrossAccountReplica(_:)`: `POST /`
- `getRandomPassword(_:)`: `POST /`
- `getResourcePolicy(_:)`: `POST /`
- `getSecretValue(_:)`: `POST /`
- `listResourcePolicies(_:)`: `POST /`
- `listSecretVersionIds(_:)`: `POST /`
- `listSecrets(_:)`: `POST /`
- `putResourcePolicy(_:)`: `POST /`
- `putSecretValue(_:)`: `POST /`
- `removeRegionsFromReplication(_:)`: `POST /`
- `replicateSecretToRegions(_:)`: `POST /`
- `restoreSecret(_:)`: `POST /`
- `rotateSecret(_:)`: `POST /`
- `stopReplicationToReplica(_:)`: `POST /`
- `tagResource(_:)`: `POST /`
- `untagResource(_:)`: `POST /`
- `updateSecret(_:)`: `POST /`
- `updateSecretVersionStage(_:)`: `POST /`
- `validateResourcePolicy(_:)`: `POST /`

## Laws

- `Amazon.SecretsManager.API.Laws.reads(_:)`

## Left out

- A `clientRequestToken` made for you. Amazon's model calls it optional because its own SDKs make one; `putSecretValue`, `rotateSecret`, and `createSecret` and `updateSecret` with a value need it. Give a UUID, and the same one when the call is repeated: it becomes the id of the version.
- The addresses of Amazon's partition in China and of its isolated regions: give `HTTP.Client.origin` an address of your own.
- Going through the pages of a list by itself: a reply holds `nextToken`, which the next call takes.
- Keeping a secret for a time, as Amazon's caching libraries do.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 26 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/secrets-manager/service/2017-10-17/secrets-manager-2017-10-17.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

`swift run --traits Generator "Amazon Secrets Manager Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.SecretsManager.client(credential:region:now:over:)` signs each call.

A type that holds the value of a secret, a random password or a rotation token prints `hidden` in its place, and a failure holds no part of a reply it could not read. The value itself, once taken out, prints as any text: do not log `secretString`.
