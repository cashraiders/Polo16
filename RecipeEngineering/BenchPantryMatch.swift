import Foundation

struct BenchPantryChoice: Identifiable {
    let name: String
    let primary: Bool
    var id: String { DeskPantryIndex.key(name) }
}

struct BenchPantryChange: Identifiable {
    let line: BenchLine
    let target: FormSwap?
    var id: String { line.id }
    var name: String { target?.name ?? line.source.name }

    func apply(to draft: inout BenchVariant) {
        var updated = line
        updated.substitute(target)
        draft.update(updated)
    }
}

enum BenchPantryMatch {
    static func candidates(for lines: [BenchLine]) -> [BenchPantryChoice] {
        let active = lines.filter(\.included)
        let originals = active.map { BenchPantryChoice(name: $0.source.name, primary: true) }
        let replacements = active.flatMap { line in
            (line.source.swaps + [line.replacement].compactMap { $0 }).map { BenchPantryChoice(name: $0.name, primary: false) }
        }
        var seen = Set<String>()
        return (originals + replacements).filter { seen.insert($0.id).inserted }
    }

    static func change(for line: BenchLine, available: Set<String>) -> BenchPantryChange? {
        guard line.included, !available.contains(DeskPantryIndex.key(line.name)) else { return nil }
        if available.contains(DeskPantryIndex.key(line.source.name)) {
            return BenchPantryChange(line: line, target: nil)
        }
        guard let swap = line.source.swaps.first(where: { available.contains(DeskPantryIndex.key($0.name)) }) else { return nil }
        return BenchPantryChange(line: line, target: swap)
    }

    static func changes(for draft: BenchVariant, available: Set<String>) -> [BenchPantryChange] {
        draft.lines.compactMap { change(for: $0, available: available) }
    }

    static func pending(for draft: BenchVariant, available: Set<String>) -> [String] {
        let matched = Set(changes(for: draft, available: available).map(\.id))
        return draft.activeLines.filter { !available.contains(DeskPantryIndex.key($0.name)) && !matched.contains($0.id) }.map(\.name)
    }
}

