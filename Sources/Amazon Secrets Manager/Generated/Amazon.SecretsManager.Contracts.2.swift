public import Amazon_SecretsManager_Types
public import IETF_RFC_4648

extension Amazon.SecretsManager {
    public struct Path: Sendable {
        package let contract: AmazonSecretsManagerContracts.API

        public init(_ api: AmazonSecretsManagerContracts.API) { contract = api }
    }
}

extension Amazon.SecretsManager.Path {
    public func associateCrossAccountReplica(
        secretId: String,
        crossAccountReplicaArn: String,
        replicaRestriction: AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica.ReplicaRestriction? = nil,
        replicationRoleArn: String? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.AssociateCrossAccountReplicaResponse {
        try await self.contract.associateCrossAccountReplica(
            AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica(
                secretId: secretId,
                crossAccountReplicaArn: crossAccountReplicaArn,
                replicaRestriction: replicaRestriction,
                replicationRoleArn: replicationRoleArn
            )
        )
    }

    public func batchGetSecretValue(
        secretIdList: [String]? = nil,
        filters: [Amazon.SecretsManager.Filter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.BatchGetSecretValueResponse {
        try await self.contract.batchGetSecretValue(
            AmazonSecretsManagerContracts.API.Request.BatchGetSecretValue(secretIdList: secretIdList, filters: filters, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func cancelRotateSecret(secretId: String) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.CancelRotateSecretResponse {
        try await self.contract.cancelRotateSecret(AmazonSecretsManagerContracts.API.Request.CancelRotateSecret(secretId: secretId))
    }

    public func createSecret(
        name: String,
        clientRequestToken: String? = nil,
        description: String? = nil,
        kmsKeyId: String? = nil,
        secretBinary: IETF.RFC.`4648`.Base64.Bytes? = nil,
        secretString: String? = nil,
        tags: [Amazon.SecretsManager.Tag]? = nil,
        addReplicaRegions: [Amazon.SecretsManager.ReplicaRegion]? = nil,
        forceOverwriteReplicaSecret: Bool? = nil,
        type: String? = nil,
        crossAccountPrimaryArn: String? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.CreateSecretResponse {
        try await self.contract.createSecret(
            AmazonSecretsManagerContracts.API.Request.CreateSecret(
                name: name,
                clientRequestToken: clientRequestToken,
                description: description,
                kmsKeyId: kmsKeyId,
                secretBinary: secretBinary,
                secretString: secretString,
                tags: tags,
                addReplicaRegions: addReplicaRegions,
                forceOverwriteReplicaSecret: forceOverwriteReplicaSecret,
                type: type,
                crossAccountPrimaryArn: crossAccountPrimaryArn
            )
        )
    }

    public func deleteResourcePolicy(secretId: String, policyName: String? = nil) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.DeleteResourcePolicyResponse {
        try await self.contract.deleteResourcePolicy(AmazonSecretsManagerContracts.API.Request.DeleteResourcePolicy(secretId: secretId, policyName: policyName))
    }

    public func deleteSecret(
        secretId: String,
        recoveryWindowInDays: Int64? = nil,
        forceDeleteWithoutRecovery: Bool? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.DeleteSecretResponse {
        try await self.contract.deleteSecret(
            AmazonSecretsManagerContracts.API.Request.DeleteSecret(secretId: secretId, recoveryWindowInDays: recoveryWindowInDays, forceDeleteWithoutRecovery: forceDeleteWithoutRecovery)
        )
    }

    public func describeSecret(secretId: String) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.DescribeSecretResponse {
        try await self.contract.describeSecret(AmazonSecretsManagerContracts.API.Request.DescribeSecret(secretId: secretId))
    }

    public func disassociateCrossAccountReplica(
        secretId: String,
        crossAccountReplicaArn: String
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.DisassociateCrossAccountReplicaResponse {
        try await self.contract.disassociateCrossAccountReplica(
            AmazonSecretsManagerContracts.API.Request.DisassociateCrossAccountReplica(secretId: secretId, crossAccountReplicaArn: crossAccountReplicaArn)
        )
    }

    public func getRandomPassword(
        passwordLength: Int64? = nil,
        excludeCharacters: String? = nil,
        excludeNumbers: Bool? = nil,
        excludePunctuation: Bool? = nil,
        excludeUppercase: Bool? = nil,
        excludeLowercase: Bool? = nil,
        includeSpace: Bool? = nil,
        requireEachIncludedType: Bool? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.GetRandomPasswordResponse {
        try await self.contract.getRandomPassword(
            AmazonSecretsManagerContracts.API.Request.GetRandomPassword(
                passwordLength: passwordLength,
                excludeCharacters: excludeCharacters,
                excludeNumbers: excludeNumbers,
                excludePunctuation: excludePunctuation,
                excludeUppercase: excludeUppercase,
                excludeLowercase: excludeLowercase,
                includeSpace: includeSpace,
                requireEachIncludedType: requireEachIncludedType
            )
        )
    }

    public func getResourcePolicy(secretId: String, policyName: String? = nil) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.GetResourcePolicyResponse {
        try await self.contract.getResourcePolicy(AmazonSecretsManagerContracts.API.Request.GetResourcePolicy(secretId: secretId, policyName: policyName))
    }

    public func getSecretValue(secretId: String, versionId: String? = nil, versionStage: String? = nil) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.GetSecretValueResponse {
        try await self.contract.getSecretValue(AmazonSecretsManagerContracts.API.Request.GetSecretValue(secretId: secretId, versionId: versionId, versionStage: versionStage))
    }

    public func listResourcePolicies(
        secretId: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ListResourcePoliciesResponse {
        try await self.contract.listResourcePolicies(AmazonSecretsManagerContracts.API.Request.ListResourcePolicies(secretId: secretId, maxResults: maxResults, nextToken: nextToken))
    }

    public func listSecretVersionIds(
        secretId: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        includeDeprecated: Bool? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ListSecretVersionIdsResponse {
        try await self.contract.listSecretVersionIds(
            AmazonSecretsManagerContracts.API.Request.ListSecretVersionIds(secretId: secretId, maxResults: maxResults, nextToken: nextToken, includeDeprecated: includeDeprecated)
        )
    }

    public func listSecrets(
        includePlannedDeletion: Bool? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        filters: [Amazon.SecretsManager.Filter]? = nil,
        sortOrder: AmazonSecretsManagerContracts.API.Request.ListSecrets.SortOrder? = nil,
        sortBy: AmazonSecretsManagerContracts.API.Request.ListSecrets.SortBy? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ListSecretsResponse {
        try await self.contract.listSecrets(
            AmazonSecretsManagerContracts.API.Request.ListSecrets(
                includePlannedDeletion: includePlannedDeletion,
                maxResults: maxResults,
                nextToken: nextToken,
                filters: filters,
                sortOrder: sortOrder,
                sortBy: sortBy
            )
        )
    }

    public func putResourcePolicy(
        secretId: String,
        resourcePolicy: String,
        policyName: String? = nil,
        blockPublicPolicy: Bool? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.PutResourcePolicyResponse {
        try await self.contract.putResourcePolicy(
            AmazonSecretsManagerContracts.API.Request.PutResourcePolicy(secretId: secretId, resourcePolicy: resourcePolicy, policyName: policyName, blockPublicPolicy: blockPublicPolicy)
        )
    }

    public func putSecretValue(
        secretId: String,
        clientRequestToken: String? = nil,
        secretBinary: IETF.RFC.`4648`.Base64.Bytes? = nil,
        secretString: String? = nil,
        versionStages: [String]? = nil,
        rotationToken: String? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.PutSecretValueResponse {
        try await self.contract.putSecretValue(
            AmazonSecretsManagerContracts.API.Request.PutSecretValue(
                secretId: secretId,
                clientRequestToken: clientRequestToken,
                secretBinary: secretBinary,
                secretString: secretString,
                versionStages: versionStages,
                rotationToken: rotationToken
            )
        )
    }

    public func removeRegionsFromReplication(
        secretId: String,
        removeReplicaRegions: [String]
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.RemoveRegionsFromReplicationResponse {
        try await self.contract.removeRegionsFromReplication(AmazonSecretsManagerContracts.API.Request.RemoveRegionsFromReplication(secretId: secretId, removeReplicaRegions: removeReplicaRegions))
    }

    public func replicateSecretToRegions(
        secretId: String,
        addReplicaRegions: [Amazon.SecretsManager.ReplicaRegion],
        forceOverwriteReplicaSecret: Bool? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ReplicateSecretToRegionsResponse {
        try await self.contract.replicateSecretToRegions(
            AmazonSecretsManagerContracts.API.Request.ReplicateSecretToRegions(secretId: secretId, addReplicaRegions: addReplicaRegions, forceOverwriteReplicaSecret: forceOverwriteReplicaSecret)
        )
    }

    public func restoreSecret(secretId: String) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.RestoreSecretResponse {
        try await self.contract.restoreSecret(AmazonSecretsManagerContracts.API.Request.RestoreSecret(secretId: secretId))
    }

    public func rotateSecret(
        secretId: String,
        clientRequestToken: String? = nil,
        rotationLambdaArn: String? = nil,
        rotationRules: Amazon.SecretsManager.RotationRules? = nil,
        externalSecretRotationMetadata: [Amazon.SecretsManager.ExternalSecretRotationMetadataItem]? = nil,
        externalSecretRotationRoleArn: String? = nil,
        rotateImmediately: Bool? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.RotateSecretResponse {
        try await self.contract.rotateSecret(
            AmazonSecretsManagerContracts.API.Request.RotateSecret(
                secretId: secretId,
                clientRequestToken: clientRequestToken,
                rotationLambdaArn: rotationLambdaArn,
                rotationRules: rotationRules,
                externalSecretRotationMetadata: externalSecretRotationMetadata,
                externalSecretRotationRoleArn: externalSecretRotationRoleArn,
                rotateImmediately: rotateImmediately
            )
        )
    }

    public func stopReplicationToReplica(secretId: String) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.StopReplicationToReplicaResponse {
        try await self.contract.stopReplicationToReplica(AmazonSecretsManagerContracts.API.Request.StopReplicationToReplica(secretId: secretId))
    }

    public func tagResource(secretId: String, tags: [Amazon.SecretsManager.Tag]) async throws(Amazon.SecretsManager.Failure) {
        try await self.contract.tagResource(AmazonSecretsManagerContracts.API.Request.TagResource(secretId: secretId, tags: tags))
    }

    public func untagResource(secretId: String, tagKeys: [String]) async throws(Amazon.SecretsManager.Failure) {
        try await self.contract.untagResource(AmazonSecretsManagerContracts.API.Request.UntagResource(secretId: secretId, tagKeys: tagKeys))
    }

    public func updateSecret(
        secretId: String,
        clientRequestToken: String? = nil,
        description: String? = nil,
        kmsKeyId: String? = nil,
        secretBinary: IETF.RFC.`4648`.Base64.Bytes? = nil,
        secretString: String? = nil,
        type: String? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.UpdateSecretResponse {
        try await self.contract.updateSecret(
            AmazonSecretsManagerContracts.API.Request.UpdateSecret(
                secretId: secretId,
                clientRequestToken: clientRequestToken,
                description: description,
                kmsKeyId: kmsKeyId,
                secretBinary: secretBinary,
                secretString: secretString,
                type: type
            )
        )
    }

    public func updateSecretVersionStage(
        secretId: String,
        versionStage: String,
        removeFromVersionId: String? = nil,
        moveToVersionId: String? = nil
    ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.UpdateSecretVersionStageResponse {
        try await self.contract.updateSecretVersionStage(
            AmazonSecretsManagerContracts.API.Request.UpdateSecretVersionStage(
                secretId: secretId,
                versionStage: versionStage,
                removeFromVersionId: removeFromVersionId,
                moveToVersionId: moveToVersionId
            )
        )
    }

    public func validateResourcePolicy(resourcePolicy: String, secretId: String? = nil) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ValidateResourcePolicyResponse {
        try await self.contract.validateResourcePolicy(AmazonSecretsManagerContracts.API.Request.ValidateResourcePolicy(resourcePolicy: resourcePolicy, secretId: secretId))
    }
}
