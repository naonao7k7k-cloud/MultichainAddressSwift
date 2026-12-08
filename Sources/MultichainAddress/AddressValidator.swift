import Foundation

public struct AddressValidationResult: Sendable, Equatable {
    public let valid: Bool
    public let memoRequired: Bool
    public let network: String

    public init(valid: Bool, memoRequired: Bool, network: String) {
        self.valid = valid
        self.memoRequired = memoRequired
        self.network = network
    }
}

public enum MultichainAddressValidator {
    private static let patterns: [String: (regex: String, memo: Bool)] = [
        "eth": ("^0x[0-9a-fA-F]{40}$", false),
        "btc": ("^(bc1|[13])[a-zA-HJ-NP-Z0-9]{25,62}$", false),
        "sol": ("^[1-9A-HJ-NP-Za-km-z]{32,44}$", false),
        "trx": ("^T[1-9A-HJ-NP-Za-km-z]{33}$", false),
        "xrp": ("^r[1-9A-HJ-NP-Za-km-z]{24,34}$", true),
        "xlm": ("^G[A-Z2-7]{55}$", true),
        "ton": ("^(EQ|UQ)[A-Za-z0-9_-]{46}$", true)
    ]

    public static func validate(network: String, address: String) -> AddressValidationResult {
        let key = network.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let trimmed = address.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let rule = patterns[key],
              let regex = try? NSRegularExpression(pattern: rule.regex) else {
            return AddressValidationResult(valid: false, memoRequired: false, network: key)
        }
        let range = NSRange(trimmed.startIndex..., in: trimmed)
        let ok = regex.firstMatch(in: trimmed, range: range) != nil
        return AddressValidationResult(valid: ok, memoRequired: rule.memo, network: key)
    }
}
