extension Amazon.SecretsManager {
    public static func origin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(37 + region.utf8.count)
        address += "https://secretsmanager."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(37 + region.utf8.count)
        address += "https://secretsmanager."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(42 + region.utf8.count)
        address += "https://secretsmanager-fips."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(42 + region.utf8.count)
        address += "https://secretsmanager-fips."
        address += region
        address += ".amazonaws.com"
        return address
    }
}
