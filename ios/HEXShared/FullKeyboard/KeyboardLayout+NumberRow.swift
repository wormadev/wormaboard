import CoreGraphics

/// Settings › Keyboard › Number row's band, above row 1 on an iPhone (`KeyboardMetrics.numberRowHeight`).
extension KeyboardLayout {
    /// `KeyboardKey.row` for the band's keys (row 1 is 0, the strip's Hex key -1).
    static let numberRowIndex = -2
    static let numberRowDigits = "1234567890".map(String.init)

    /// Whether this layout has the band: its switch is on and this is an iPhone. Every page
    /// draws keys in it, so the keyboard keeps its height from page to page.
    static func drawsNumberRow(_ metrics: KeyboardMetrics) -> Bool {
        metrics.numberRowHeight > 0
    }

    /// What the band holds on a page: 1 to 0 on the letters and #+= pages, and the 123 page's
    /// own digits on that page, so the digits stay on top from page to page (`rowsUnderNumberRow`).
    static func numberRowKeys(for layer: KeyboardLayer, language: KeyboardLanguage) -> [String] {
        layer == .numbers ? characterRows(for: .numbers, language: language)[0] : numberRowDigits
    }

    /// The page's rows under the band: on the 123 page the digits moved up into the band, so
    /// row 1 takes the #+= page's row 1 ([ ] { } # % ^ * + =), none of it on the 123 page already.
    static func rowsUnderNumberRow(_ rows: [[String]], layer: KeyboardLayer, language: KeyboardLanguage, metrics: KeyboardMetrics) -> [[String]] {
        guard layer == .numbers, drawsNumberRow(metrics) else { return rows }
        return [characterRows(for: .symbols, language: language)[0]] + rows.dropFirst()
    }
}
