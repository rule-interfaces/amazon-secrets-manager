extension Amazon.SecretsManager {
    public static func origin(region: String = "us-east-1") -> String {
        "https://secretsmanager.\(region).amazonaws.com"
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        "https://secretsmanager.\(region).amazonaws.com"
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        "https://secretsmanager-fips.\(region).amazonaws.com"
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        "https://secretsmanager-fips.\(region).amazonaws.com"
    }
}
