# amazon-secrets-manager

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

The whole API of Amazon Secrets Manager in Swift: contracts, types and a signed HTTP client

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-secrets-manager", branch: "main")`
- `.product(name: "Amazon Secrets Manager", package: "amazon-secrets-manager")`
- `.product(name: "Amazon Secrets Manager HTTP Client", package: "amazon-secrets-manager")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon Secrets Manager Test Support", package: "amazon-secrets-manager")`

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

## Interface

### Amazon_SecretsManager_Types

- `Amazon.SecretsManager` (enum)
- `Amazon.SecretsManager.APIError` (struct)
- `Amazon.SecretsManager.AssociateCrossAccountReplicaResponse` (struct)
- `Amazon.SecretsManager.AssociateCrossAccountReplicaResponse.ReplicationStatus` (enum)
- `Amazon.SecretsManager.BatchGetSecretValueResponse` (struct)
- `Amazon.SecretsManager.CancelRotateSecretResponse` (struct)
- `Amazon.SecretsManager.CreateSecretResponse` (struct)
- `Amazon.SecretsManager.CrossAccountPrimary` (struct)
- `Amazon.SecretsManager.CrossAccountPrimary.ReplicationStatus` (enum)
- `Amazon.SecretsManager.CrossAccountReplicaEntry` (struct)
- `Amazon.SecretsManager.CrossAccountReplicaEntry.ReplicationStatus` (enum)
- `Amazon.SecretsManager.DeleteResourcePolicyResponse` (struct)
- `Amazon.SecretsManager.DeleteSecretResponse` (struct)
- `Amazon.SecretsManager.DescribeSecretResponse` (struct)
- `Amazon.SecretsManager.DisassociateCrossAccountReplicaResponse` (struct)
- `Amazon.SecretsManager.ExternalSecretRotationMetadataItem` (struct)
- `Amazon.SecretsManager.Failure` (enum)
- `Amazon.SecretsManager.Failure.Reason` (struct)
- `Amazon.SecretsManager.Failure.Refusal` (struct)
- `Amazon.SecretsManager.Failure.Refusal.Body` (typealias)
- `Amazon.SecretsManager.Failure.Refusal.Buffer` (typealias)
- `Amazon.SecretsManager.Failure.Refusal.Failure` (typealias)
- `Amazon.SecretsManager.Failure.Refusal.Input` (typealias)
- `Amazon.SecretsManager.Failure.Refusal.Output` (typealias)
- `Amazon.SecretsManager.Filter` (struct)
- `Amazon.SecretsManager.Filter.Key` (enum)
- `Amazon.SecretsManager.GetRandomPasswordResponse` (struct)
- `Amazon.SecretsManager.GetResourcePolicyResponse` (struct)
- `Amazon.SecretsManager.GetSecretValueResponse` (struct)
- `Amazon.SecretsManager.ListResourcePoliciesResponse` (struct)
- `Amazon.SecretsManager.ListSecretVersionIdsResponse` (struct)
- `Amazon.SecretsManager.ListSecretsResponse` (struct)
- `Amazon.SecretsManager.PutResourcePolicyResponse` (struct)
- `Amazon.SecretsManager.PutSecretValueResponse` (struct)
- `Amazon.SecretsManager.RemoveRegionsFromReplicationResponse` (struct)
- `Amazon.SecretsManager.ReplicaRegion` (struct)
- `Amazon.SecretsManager.ReplicateSecretToRegionsResponse` (struct)
- `Amazon.SecretsManager.ReplicationStatus` (struct)
- `Amazon.SecretsManager.ReplicationStatus.Status` (enum)
- `Amazon.SecretsManager.ResourcePolicySummary` (struct)
- `Amazon.SecretsManager.RestoreSecretResponse` (struct)
- `Amazon.SecretsManager.RotateSecretResponse` (struct)
- `Amazon.SecretsManager.RotationRules` (struct)
- `Amazon.SecretsManager.SecretListEntry` (struct)
- `Amazon.SecretsManager.SecretValueEntry` (struct)
- `Amazon.SecretsManager.SecretVersionsListEntry` (struct)
- `Amazon.SecretsManager.StopReplicationToReplicaResponse` (struct)
- `Amazon.SecretsManager.Tag` (struct)
- `Amazon.SecretsManager.UpdateSecretResponse` (struct)
- `Amazon.SecretsManager.UpdateSecretVersionStageResponse` (struct)
- `Amazon.SecretsManager.ValidateResourcePolicyResponse` (struct)
- `Amazon.SecretsManager.ValidationErrorsEntry` (struct)

### Amazon_Secrets_Manager

- `Amazon.SecretsManager.API` (typealias)
- `Amazon.SecretsManager.Path` (struct)
- `AmazonSecretsManagerContracts` (enum)
- `AmazonSecretsManagerContracts.API` (struct)
- `AmazonSecretsManagerContracts.API.Interface` (protocol)
- `AmazonSecretsManagerContracts.API.Request` (enum)
- `AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica` (struct)
- `AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica.ReplicaRestriction` (enum)
- `AmazonSecretsManagerContracts.API.Request.BatchGetSecretValue` (struct)
- `AmazonSecretsManagerContracts.API.Request.CancelRotateSecret` (struct)
- `AmazonSecretsManagerContracts.API.Request.CreateSecret` (struct)
- `AmazonSecretsManagerContracts.API.Request.DeleteResourcePolicy` (struct)
- `AmazonSecretsManagerContracts.API.Request.DeleteSecret` (struct)
- `AmazonSecretsManagerContracts.API.Request.DescribeSecret` (struct)
- `AmazonSecretsManagerContracts.API.Request.DisassociateCrossAccountReplica` (struct)
- `AmazonSecretsManagerContracts.API.Request.GetRandomPassword` (struct)
- `AmazonSecretsManagerContracts.API.Request.GetResourcePolicy` (struct)
- `AmazonSecretsManagerContracts.API.Request.GetSecretValue` (struct)
- `AmazonSecretsManagerContracts.API.Request.ListResourcePolicies` (struct)
- `AmazonSecretsManagerContracts.API.Request.ListSecretVersionIds` (struct)
- `AmazonSecretsManagerContracts.API.Request.ListSecrets` (struct)
- `AmazonSecretsManagerContracts.API.Request.ListSecrets.SortBy` (enum)
- `AmazonSecretsManagerContracts.API.Request.ListSecrets.SortOrder` (enum)
- `AmazonSecretsManagerContracts.API.Request.PutResourcePolicy` (struct)
- `AmazonSecretsManagerContracts.API.Request.PutSecretValue` (struct)
- `AmazonSecretsManagerContracts.API.Request.RemoveRegionsFromReplication` (struct)
- `AmazonSecretsManagerContracts.API.Request.ReplicateSecretToRegions` (struct)
- `AmazonSecretsManagerContracts.API.Request.RestoreSecret` (struct)
- `AmazonSecretsManagerContracts.API.Request.RotateSecret` (struct)
- `AmazonSecretsManagerContracts.API.Request.StopReplicationToReplica` (struct)
- `AmazonSecretsManagerContracts.API.Request.TagResource` (struct)
- `AmazonSecretsManagerContracts.API.Request.UntagResource` (struct)
- `AmazonSecretsManagerContracts.API.Request.UpdateSecret` (struct)
- `AmazonSecretsManagerContracts.API.Request.UpdateSecretVersionStage` (struct)
- `AmazonSecretsManagerContracts.API.Request.ValidateResourcePolicy` (struct)

### Amazon_Secrets_Manager_Test_Support

- `AmazonSecretsManagerContracts.API.Laws` (enum)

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
