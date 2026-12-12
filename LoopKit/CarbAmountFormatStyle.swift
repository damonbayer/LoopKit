import Foundation
import RegexBuilder

public struct CarbAmountFormatStyle: ParseableFormatStyle, ParseStrategy {
    public var locale: Locale

    public init(locale: Locale = .current) {
        self.locale = locale
    }

    public var parseStrategy: Self { self }

    public func format(_ amount: Double) -> String {
        amount.formatted(.number.locale(locale).grouping(.never).precision(.fractionLength(0...16)))
    }

    public func parse(_ text: String) throws -> Double {
        let input = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let amount = input.wholeMatch(of: .localizedDouble(locale: locale))?.output, amount.isFinite else {
            throw CocoaError(.formatting)
        }
        return amount
    }
}
