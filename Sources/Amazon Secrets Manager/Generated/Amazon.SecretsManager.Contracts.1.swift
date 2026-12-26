public import Amazon_SecretsManager_Types
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension AmazonSecretsManagerContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            func associateCrossAccountReplica(
                _ request: AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.AssociateCrossAccountReplicaResponse
            func batchGetSecretValue(
                _ request: AmazonSecretsManagerContracts.API.Request.BatchGetSecretValue
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.BatchGetSecretValueResponse
            func cancelRotateSecret(
                _ request: AmazonSecretsManagerContracts.API.Request.CancelRotateSecret
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.CancelRotateSecretResponse
            func createSecret(_ request: AmazonSecretsManagerContracts.API.Request.CreateSecret) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.CreateSecretResponse
            func deleteResourcePolicy(
                _ request: AmazonSecretsManagerContracts.API.Request.DeleteResourcePolicy
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.DeleteResourcePolicyResponse
            func deleteSecret(_ request: AmazonSecretsManagerContracts.API.Request.DeleteSecret) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.DeleteSecretResponse
            func describeSecret(_ request: AmazonSecretsManagerContracts.API.Request.DescribeSecret) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.DescribeSecretResponse
            func disassociateCrossAccountReplica(
                _ request: AmazonSecretsManagerContracts.API.Request.DisassociateCrossAccountReplica
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.DisassociateCrossAccountReplicaResponse
            func getRandomPassword(
                _ request: AmazonSecretsManagerContracts.API.Request.GetRandomPassword
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.GetRandomPasswordResponse
            func getResourcePolicy(
                _ request: AmazonSecretsManagerContracts.API.Request.GetResourcePolicy
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.GetResourcePolicyResponse
            func getSecretValue(_ request: AmazonSecretsManagerContracts.API.Request.GetSecretValue) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.GetSecretValueResponse
            func listResourcePolicies(
                _ request: AmazonSecretsManagerContracts.API.Request.ListResourcePolicies
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ListResourcePoliciesResponse
            func listSecretVersionIds(
                _ request: AmazonSecretsManagerContracts.API.Request.ListSecretVersionIds
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ListSecretVersionIdsResponse
            func listSecrets(_ request: AmazonSecretsManagerContracts.API.Request.ListSecrets) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ListSecretsResponse
            func putResourcePolicy(
                _ request: AmazonSecretsManagerContracts.API.Request.PutResourcePolicy
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.PutResourcePolicyResponse
            func putSecretValue(_ request: AmazonSecretsManagerContracts.API.Request.PutSecretValue) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.PutSecretValueResponse
            func removeRegionsFromReplication(
                _ request: AmazonSecretsManagerContracts.API.Request.RemoveRegionsFromReplication
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.RemoveRegionsFromReplicationResponse
            func replicateSecretToRegions(
                _ request: AmazonSecretsManagerContracts.API.Request.ReplicateSecretToRegions
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ReplicateSecretToRegionsResponse
            func restoreSecret(_ request: AmazonSecretsManagerContracts.API.Request.RestoreSecret) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.RestoreSecretResponse
            func rotateSecret(_ request: AmazonSecretsManagerContracts.API.Request.RotateSecret) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.RotateSecretResponse
            func stopReplicationToReplica(
                _ request: AmazonSecretsManagerContracts.API.Request.StopReplicationToReplica
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.StopReplicationToReplicaResponse
            func tagResource(_ request: AmazonSecretsManagerContracts.API.Request.TagResource) async throws(Amazon.SecretsManager.Failure)
            func untagResource(_ request: AmazonSecretsManagerContracts.API.Request.UntagResource) async throws(Amazon.SecretsManager.Failure)
            func updateSecret(_ request: AmazonSecretsManagerContracts.API.Request.UpdateSecret) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.UpdateSecretResponse
            func updateSecretVersionStage(
                _ request: AmazonSecretsManagerContracts.API.Request.UpdateSecretVersionStage
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.UpdateSecretVersionStageResponse
            func validateResourcePolicy(
                _ request: AmazonSecretsManagerContracts.API.Request.ValidateResourcePolicy
            ) async throws(Amazon.SecretsManager.Failure) -> Amazon.SecretsManager.ValidateResourcePolicyResponse
        }
    }
}

extension AmazonSecretsManagerContracts.API: HTTP.Interface {}

extension AmazonSecretsManagerContracts.API.AssociateCrossAccountReplica: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.AssociateCrossAccountReplica"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.BatchGetSecretValue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.BatchGetSecretValue"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.BatchGetSecretValue.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.CancelRotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.CancelRotateSecret"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.CancelRotateSecret.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.CreateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.CreateSecret"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.CreateSecret.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.DeleteResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.DeleteResourcePolicy"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.DeleteResourcePolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.DeleteSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.DeleteSecret"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.DeleteSecret.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.DescribeSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.DescribeSecret"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.DescribeSecret.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.DisassociateCrossAccountReplica: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.DisassociateCrossAccountReplica"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.DisassociateCrossAccountReplica.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.GetRandomPassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.GetRandomPassword"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.GetRandomPassword.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.GetResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.GetResourcePolicy"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.GetResourcePolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.GetSecretValue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.GetSecretValue"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.GetSecretValue.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.ListResourcePolicies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.ListResourcePolicies"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.ListResourcePolicies.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.ListSecretVersionIds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.ListSecretVersionIds"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.ListSecretVersionIds.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.ListSecrets: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.ListSecrets"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.ListSecrets.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.PutResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.PutResourcePolicy"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.PutResourcePolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.PutSecretValue: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.PutSecretValue"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.PutSecretValue.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.RemoveRegionsFromReplication: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.RemoveRegionsFromReplication"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.RemoveRegionsFromReplication.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.ReplicateSecretToRegions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.ReplicateSecretToRegions"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.ReplicateSecretToRegions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.RestoreSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.RestoreSecret"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.RestoreSecret.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.RotateSecret"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.RotateSecret.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.StopReplicationToReplica: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.StopReplicationToReplica"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.StopReplicationToReplica.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.TagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.TagResource"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.TagResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.UntagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.UntagResource"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.UntagResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.UpdateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.UpdateSecret"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.UpdateSecret.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.UpdateSecretVersionStage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.UpdateSecretVersionStage"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.UpdateSecretVersionStage.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API.ValidateResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "secretsmanager.ValidateResourcePolicy"))
        HTTP.Body.json(AmazonSecretsManagerContracts.API.Request.ValidateResourcePolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSecretsManagerContracts.API {
    public enum Request {}
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociateCrossAccountReplica: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("CrossAccountReplicaARN")
        public var crossAccountReplicaArn: String
        @Named("ReplicaRestriction")
        public var replicaRestriction: AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica.ReplicaRestriction?
        @Named("ReplicationRoleARN")
        public var replicationRoleArn: String?

        public init(
            secretId: String,
            crossAccountReplicaArn: String,
            replicaRestriction: AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica.ReplicaRestriction? = nil,
            replicationRoleArn: String? = nil
        ) {
            self.secretId = secretId
            self.crossAccountReplicaArn = crossAccountReplicaArn
            self.replicaRestriction = replicaRestriction
            self.replicationRoleArn = replicationRoleArn
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetSecretValue: Hashable, Sendable, JSON.Coded {
        @Named("SecretIdList")
        public var secretIdList: [String]?
        @Named("Filters")
        public var filters: [Amazon.SecretsManager.Filter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(secretIdList: [String]? = nil, filters: [Amazon.SecretsManager.Filter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.secretIdList = secretIdList
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelRotateSecret: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String

        public init(secretId: String) {
            self.secretId = secretId
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSecret: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("ClientRequestToken")
        public var clientRequestToken: String?
        @Named("Description")
        public var description: String?
        @Named("KmsKeyId")
        public var kmsKeyId: String?
        @Named("SecretBinary")
        public var secretBinary: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SecretString")
        public var secretString: String?
        @Named("Tags")
        public var tags: [Amazon.SecretsManager.Tag]?
        @Named("AddReplicaRegions")
        public var addReplicaRegions: [Amazon.SecretsManager.ReplicaRegion]?
        @Named("ForceOverwriteReplicaSecret")
        public var forceOverwriteReplicaSecret: Bool?
        @Named("Type")
        public var type: String?
        @Named("CrossAccountPrimaryARN")
        public var crossAccountPrimaryArn: String?

        public init(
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
        ) {
            self.name = name
            self.clientRequestToken = clientRequestToken
            self.description = description
            self.kmsKeyId = kmsKeyId
            self.secretBinary = secretBinary
            self.secretString = secretString
            self.tags = tags
            self.addReplicaRegions = addReplicaRegions
            self.forceOverwriteReplicaSecret = forceOverwriteReplicaSecret
            self.type = type
            self.crossAccountPrimaryArn = crossAccountPrimaryArn
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("PolicyName")
        public var policyName: String?

        public init(secretId: String, policyName: String? = nil) {
            self.secretId = secretId
            self.policyName = policyName
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSecret: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("RecoveryWindowInDays")
        public var recoveryWindowInDays: Int64?
        @Named("ForceDeleteWithoutRecovery")
        public var forceDeleteWithoutRecovery: Bool?

        public init(secretId: String, recoveryWindowInDays: Int64? = nil, forceDeleteWithoutRecovery: Bool? = nil) {
            self.secretId = secretId
            self.recoveryWindowInDays = recoveryWindowInDays
            self.forceDeleteWithoutRecovery = forceDeleteWithoutRecovery
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeSecret: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String

        public init(secretId: String) {
            self.secretId = secretId
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisassociateCrossAccountReplica: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("CrossAccountReplicaARN")
        public var crossAccountReplicaArn: String

        public init(secretId: String, crossAccountReplicaArn: String) {
            self.secretId = secretId
            self.crossAccountReplicaArn = crossAccountReplicaArn
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRandomPassword: Hashable, Sendable, JSON.Coded {
        @Named("PasswordLength")
        public var passwordLength: Int64?
        @Named("ExcludeCharacters")
        public var excludeCharacters: String?
        @Named("ExcludeNumbers")
        public var excludeNumbers: Bool?
        @Named("ExcludePunctuation")
        public var excludePunctuation: Bool?
        @Named("ExcludeUppercase")
        public var excludeUppercase: Bool?
        @Named("ExcludeLowercase")
        public var excludeLowercase: Bool?
        @Named("IncludeSpace")
        public var includeSpace: Bool?
        @Named("RequireEachIncludedType")
        public var requireEachIncludedType: Bool?

        public init(
            passwordLength: Int64? = nil,
            excludeCharacters: String? = nil,
            excludeNumbers: Bool? = nil,
            excludePunctuation: Bool? = nil,
            excludeUppercase: Bool? = nil,
            excludeLowercase: Bool? = nil,
            includeSpace: Bool? = nil,
            requireEachIncludedType: Bool? = nil
        ) {
            self.passwordLength = passwordLength
            self.excludeCharacters = excludeCharacters
            self.excludeNumbers = excludeNumbers
            self.excludePunctuation = excludePunctuation
            self.excludeUppercase = excludeUppercase
            self.excludeLowercase = excludeLowercase
            self.includeSpace = includeSpace
            self.requireEachIncludedType = requireEachIncludedType
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("PolicyName")
        public var policyName: String?

        public init(secretId: String, policyName: String? = nil) {
            self.secretId = secretId
            self.policyName = policyName
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSecretValue: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("VersionId")
        public var versionId: String?
        @Named("VersionStage")
        public var versionStage: String?

        public init(secretId: String, versionId: String? = nil, versionStage: String? = nil) {
            self.secretId = secretId
            self.versionId = versionId
            self.versionStage = versionStage
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourcePolicies: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(secretId: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.secretId = secretId
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecretVersionIds: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?
        @Named("IncludeDeprecated")
        public var includeDeprecated: Bool?

        public init(secretId: String, maxResults: Int32? = nil, nextToken: String? = nil, includeDeprecated: Bool? = nil) {
            self.secretId = secretId
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.includeDeprecated = includeDeprecated
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecrets: Hashable, Sendable, JSON.Coded {
        @Named("IncludePlannedDeletion")
        public var includePlannedDeletion: Bool?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?
        @Named("Filters")
        public var filters: [Amazon.SecretsManager.Filter]?
        @Named("SortOrder")
        public var sortOrder: AmazonSecretsManagerContracts.API.Request.ListSecrets.SortOrder?
        @Named("SortBy")
        public var sortBy: AmazonSecretsManagerContracts.API.Request.ListSecrets.SortBy?

        public init(
            includePlannedDeletion: Bool? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            filters: [Amazon.SecretsManager.Filter]? = nil,
            sortOrder: AmazonSecretsManagerContracts.API.Request.ListSecrets.SortOrder? = nil,
            sortBy: AmazonSecretsManagerContracts.API.Request.ListSecrets.SortBy? = nil
        ) {
            self.includePlannedDeletion = includePlannedDeletion
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.filters = filters
            self.sortOrder = sortOrder
            self.sortBy = sortBy
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("ResourcePolicy")
        public var resourcePolicy: String
        @Named("PolicyName")
        public var policyName: String?
        @Named("BlockPublicPolicy")
        public var blockPublicPolicy: Bool?

        public init(secretId: String, resourcePolicy: String, policyName: String? = nil, blockPublicPolicy: Bool? = nil) {
            self.secretId = secretId
            self.resourcePolicy = resourcePolicy
            self.policyName = policyName
            self.blockPublicPolicy = blockPublicPolicy
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutSecretValue: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("ClientRequestToken")
        public var clientRequestToken: String?
        @Named("SecretBinary")
        public var secretBinary: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SecretString")
        public var secretString: String?
        @Named("VersionStages")
        public var versionStages: [String]?
        @Named("RotationToken")
        public var rotationToken: String?

        public init(
            secretId: String,
            clientRequestToken: String? = nil,
            secretBinary: IETF.RFC.`4648`.Base64.Bytes? = nil,
            secretString: String? = nil,
            versionStages: [String]? = nil,
            rotationToken: String? = nil
        ) {
            self.secretId = secretId
            self.clientRequestToken = clientRequestToken
            self.secretBinary = secretBinary
            self.secretString = secretString
            self.versionStages = versionStages
            self.rotationToken = rotationToken
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveRegionsFromReplication: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("RemoveReplicaRegions")
        public var removeReplicaRegions: [String]

        public init(secretId: String, removeReplicaRegions: [String]) {
            self.secretId = secretId
            self.removeReplicaRegions = removeReplicaRegions
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicateSecretToRegions: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("AddReplicaRegions")
        public var addReplicaRegions: [Amazon.SecretsManager.ReplicaRegion]
        @Named("ForceOverwriteReplicaSecret")
        public var forceOverwriteReplicaSecret: Bool?

        public init(secretId: String, addReplicaRegions: [Amazon.SecretsManager.ReplicaRegion], forceOverwriteReplicaSecret: Bool? = nil) {
            self.secretId = secretId
            self.addReplicaRegions = addReplicaRegions
            self.forceOverwriteReplicaSecret = forceOverwriteReplicaSecret
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreSecret: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String

        public init(secretId: String) {
            self.secretId = secretId
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateSecret: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("ClientRequestToken")
        public var clientRequestToken: String?
        @Named("RotationLambdaARN")
        public var rotationLambdaArn: String?
        @Named("RotationRules")
        public var rotationRules: Amazon.SecretsManager.RotationRules?
        @Named("ExternalSecretRotationMetadata")
        public var externalSecretRotationMetadata: [Amazon.SecretsManager.ExternalSecretRotationMetadataItem]?
        @Named("ExternalSecretRotationRoleArn")
        public var externalSecretRotationRoleArn: String?
        @Named("RotateImmediately")
        public var rotateImmediately: Bool?

        public init(
            secretId: String,
            clientRequestToken: String? = nil,
            rotationLambdaArn: String? = nil,
            rotationRules: Amazon.SecretsManager.RotationRules? = nil,
            externalSecretRotationMetadata: [Amazon.SecretsManager.ExternalSecretRotationMetadataItem]? = nil,
            externalSecretRotationRoleArn: String? = nil,
            rotateImmediately: Bool? = nil
        ) {
            self.secretId = secretId
            self.clientRequestToken = clientRequestToken
            self.rotationLambdaArn = rotationLambdaArn
            self.rotationRules = rotationRules
            self.externalSecretRotationMetadata = externalSecretRotationMetadata
            self.externalSecretRotationRoleArn = externalSecretRotationRoleArn
            self.rotateImmediately = rotateImmediately
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopReplicationToReplica: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String

        public init(secretId: String) {
            self.secretId = secretId
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagResource: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("Tags")
        public var tags: [Amazon.SecretsManager.Tag]

        public init(secretId: String, tags: [Amazon.SecretsManager.Tag]) {
            self.secretId = secretId
            self.tags = tags
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UntagResource: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("TagKeys")
        public var tagKeys: [String]

        public init(secretId: String, tagKeys: [String]) {
            self.secretId = secretId
            self.tagKeys = tagKeys
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSecret: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("ClientRequestToken")
        public var clientRequestToken: String?
        @Named("Description")
        public var description: String?
        @Named("KmsKeyId")
        public var kmsKeyId: String?
        @Named("SecretBinary")
        public var secretBinary: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SecretString")
        public var secretString: String?
        @Named("Type")
        public var type: String?

        public init(
            secretId: String,
            clientRequestToken: String? = nil,
            description: String? = nil,
            kmsKeyId: String? = nil,
            secretBinary: IETF.RFC.`4648`.Base64.Bytes? = nil,
            secretString: String? = nil,
            type: String? = nil
        ) {
            self.secretId = secretId
            self.clientRequestToken = clientRequestToken
            self.description = description
            self.kmsKeyId = kmsKeyId
            self.secretBinary = secretBinary
            self.secretString = secretString
            self.type = type
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSecretVersionStage: Hashable, Sendable, JSON.Coded {
        @Named("SecretId")
        public var secretId: String
        @Named("VersionStage")
        public var versionStage: String
        @Named("RemoveFromVersionId")
        public var removeFromVersionId: String?
        @Named("MoveToVersionId")
        public var moveToVersionId: String?

        public init(secretId: String, versionStage: String, removeFromVersionId: String? = nil, moveToVersionId: String? = nil) {
            self.secretId = secretId
            self.versionStage = versionStage
            self.removeFromVersionId = removeFromVersionId
            self.moveToVersionId = moveToVersionId
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("ResourcePolicy")
        public var resourcePolicy: String
        @Named("SecretId")
        public var secretId: String?

        public init(resourcePolicy: String, secretId: String? = nil) {
            self.resourcePolicy = resourcePolicy
            self.secretId = secretId
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica.ReplicaRestriction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SameOrg": .sameOrg
            case "NoRestriction": .noRestriction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sameOrg: "SameOrg"
        case .noRestriction: "NoRestriction"
        case .other(let value): value
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request.AssociateCrossAccountReplica {
    public enum ReplicaRestriction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sameOrg
        case noRestriction
        case other(String)
    }
}

extension AmazonSecretsManagerContracts.API.Request.CreateSecret: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "clientRequestToken": clientRequestToken as Any,
                "description": description as Any,
                "kmsKeyId": kmsKeyId as Any,
                "secretBinary": secretBinary.map { _ in "hidden" } as Any,
                "secretString": secretString.map { _ in "hidden" } as Any,
                "tags": tags as Any,
                "addReplicaRegions": addReplicaRegions as Any,
                "forceOverwriteReplicaSecret": forceOverwriteReplicaSecret as Any,
                "type": type as Any,
                "crossAccountPrimaryArn": crossAccountPrimaryArn as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSecretsManagerContracts.API.Request.ListSecrets.SortOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request.ListSecrets.SortBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created-date": .createdDate
            case "last-accessed-date": .lastAccessedDate
            case "last-changed-date": .lastChangedDate
            case "name": .name
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .createdDate: "created-date"
        case .lastAccessedDate: "last-accessed-date"
        case .lastChangedDate: "last-changed-date"
        case .name: "name"
        case .other(let value): value
        }
    }
}

extension AmazonSecretsManagerContracts.API.Request.ListSecrets {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension AmazonSecretsManagerContracts.API.Request.ListSecrets {
    public enum SortBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case createdDate
        case lastAccessedDate
        case lastChangedDate
        case name
        case other(String)
    }
}

extension AmazonSecretsManagerContracts.API.Request.PutSecretValue: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "secretId": secretId as Any,
                "clientRequestToken": clientRequestToken as Any,
                "secretBinary": secretBinary.map { _ in "hidden" } as Any,
                "secretString": secretString.map { _ in "hidden" } as Any,
                "versionStages": versionStages as Any,
                "rotationToken": rotationToken.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSecretsManagerContracts.API.Request.UpdateSecret: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "secretId": secretId as Any,
                "clientRequestToken": clientRequestToken as Any,
                "description": description as Any,
                "kmsKeyId": kmsKeyId as Any,
                "secretBinary": secretBinary.map { _ in "hidden" } as Any,
                "secretString": secretString.map { _ in "hidden" } as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}
