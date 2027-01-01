import CoreGraphics

/// Settings › Labs › Comma key and Period key: which of the two the space bar gives up.
nonisolated struct CommaPeriodKeys: OptionSet, Equatable, Sendable {
    let rawValue: Int
    static let comma = CommaPeriodKeys(rawValue: 1)
    static let period = CommaPeriodKeys(rawValue: 2)
    static let both: CommaPeriodKeys = [.comma, .period]
}

/// Settings › Labs › Comma key and Period key: the keys one space bar gives up at its ends.
nonisolated extension KeyboardLayout {
    /// `space` with a letter-wide key taken out of its leading (a comma) or trailing (a period)
    /// end, and that key. nil where the bar would not still hold a letter-wide space after it.
    static func spaceBar(
        _ space: CGRect,
        takingPunctuation trailing: Bool,
        keyWidth: CGFloat,
        gap: CGFloat
    ) -> (space: CGRect, key: CGRect)? {
        guard space.width >= 2 * keyWidth + gap else { return nil }
        let remaining = space.width - keyWidth - gap
        if trailing {
            return (
                CGRect(x: space.minX, y: space.minY, width: remaining, height: space.height),
                CGRect(x: space.maxX - keyWidth, y: space.minY, width: keyWidth, height: space.height)
            )
        }
        return (
            CGRect(x: space.minX + keyWidth + gap, y: space.minY, width: remaining, height: space.height),
            CGRect(x: space.minX, y: space.minY, width: keyWidth, height: space.height)
        )
    }

    /// The joined keyboard's one space bar: a comma out of its leading end and a period out of
    /// its trailing one (either alone where only one is on, as Apple's web search `.` is), where
    /// it still holds a letter-wide space after every key asked for.
    static func addCommaPeriodKeys(
        _ keys: CommaPeriodKeys,
        to drawn: inout [(kind: KeyKind, row: Int, frame: CGRect, label: String, shifted: String?)],
        keyWidth: CGFloat,
        gap: CGFloat
    ) {
        guard let i = drawn.firstIndex(where: { $0.kind == .space && $0.row == 3 }) else { return }
        var space = drawn[i].frame
        var period: CGRect?
        if keys.contains(.period) {
            guard let carved = spaceBar(space, takingPunctuation: true, keyWidth: keyWidth, gap: gap) else { return }
            (space, period) = (carved.space, carved.key)
        }
        var comma: CGRect?
        if keys.contains(.comma) {
            guard let carved = spaceBar(space, takingPunctuation: false, keyWidth: keyWidth, gap: gap) else { return }
            (space, comma) = (carved.space, carved.key)
        }
        drawn[i] = (.space, 3, space, "space", nil)
        if let comma { drawn.append((.character(","), 3, comma, ",", nil)) }
        if let period { drawn.append((.character("."), 3, period, ".", nil)) }
    }

    /// The split keyboard's two bars: a comma out of the left half's leading end and a period
    /// out of the right half's trailing one, where each still holds a letter-wide space after.
    static func addSplitCommaPeriodKeys(
        _ keys: CommaPeriodKeys,
        to drawn: inout [(kind: KeyKind, row: Int, frame: CGRect, label: String, rightHalf: Bool, shifted: String?)],
        keyWidth: CGFloat,
        gap: CGFloat
    ) {
        for i in drawn.indices where drawn[i].kind == .space && drawn[i].row == 3 {
            let trailing = drawn[i].rightHalf
            guard keys.contains(trailing ? .period : .comma),
                  let carved = spaceBar(drawn[i].frame, takingPunctuation: trailing, keyWidth: keyWidth, gap: gap)
            else { continue }
            let mark = trailing ? "." : ","
            drawn[i] = (.space, 3, carved.space, "space", trailing, nil)
            drawn.append((.character(mark), 3, carved.key, mark, trailing, nil))
        }
    }
}
