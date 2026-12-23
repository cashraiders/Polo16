import Foundation

enum BenchCookLogFilter: String, CaseIterable {
    case all = "All sessions"
    case inProgress = "In progress"
    case completed = "Completed"
    case topRated = "Top rated"

    func includes(_ run: BenchRun) -> Bool {
        switch self {
        case .all: true
        case .inProgress: !run.isComplete
        case .completed: run.isComplete
        case .topRated: run.isComplete && (run.review?.rating ?? 0) >= 4
        }
    }
}

enum BenchCookLogQuery {
    static func entries(in runs: [BenchRun], filter: BenchCookLogFilter, search: String) -> [BenchRun] {
        let terms = DeskPantryIndex.key(search).split(whereSeparator: \.isWhitespace)
        return runs.filter { run in
            guard filter.includes(run) else { return false }
            guard !terms.isEmpty else { return true }
            let labels = [run.recipe.title, run.recipe.category, run.review?.note ?? ""]
                + run.recipe.ingredients.map(\.name) + run.notes
            let haystack = DeskPantryIndex.key(labels.joined(separator: " "))
            return terms.allSatisfy { haystack.contains($0) }
        }.sorted { $0.logDate > $1.logDate }
    }
}
