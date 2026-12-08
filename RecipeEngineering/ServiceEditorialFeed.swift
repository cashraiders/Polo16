import Foundation
import Combine

enum ServiceHost {
    nonisolated static let editorialSocket = URL(string: "wss://forkform-kitchen-desk.netlify.app/api/live")!
}

private struct ServiceEditionMessage: Codable {
    let type: String
    let `protocol`: Int
    let date: String
    let recipeID: String
}

@MainActor
final class ServiceEditorialFeed: ObservableObject {
    @Published private(set) var featuredRecipeID: String?
    @Published private(set) var issueDate: String?
    @Published private(set) var isConnected = false
    private let endpoint: URL
    private let session: URLSession
    private let defaults: UserDefaults
    private let cacheKey = "forkform.lastEdition.v1"
    private var socket: URLSessionWebSocketTask?
    private var worker: Task<Void, Never>?
    private var heartbeat: Task<Void, Never>?
    private var lastReply = Date.distantPast
    private var failures = 0

    init(endpoint: URL = ServiceHost.editorialSocket, defaults: UserDefaults = .standard, session: URLSession = .shared) {
        self.endpoint = endpoint
        self.defaults = defaults
        self.session = session
        if let data = defaults.data(forKey: cacheKey),
           let edition = Self.decodeEdition(data) {
            featuredRecipeID = edition.recipeID
            issueDate = edition.date
        }
    }

    func start() {
        guard worker == nil else { return }
        failures = 0
        worker = Task { [weak self] in await self?.listen() }
    }

    func stop() {
        worker?.cancel()
        worker = nil
        disconnect()
    }

    private func listen() async {
        while !Task.isCancelled {
            var request = URLRequest(url: endpoint)
            request.timeoutInterval = 15
            let connection = session.webSocketTask(with: request)
            connection.maximumMessageSize = 8192
            socket = connection
            connection.resume()
            lastReply = Date()
            heartbeat = Task { [weak self] in await self?.keepAlive(connection) }
            do {
                while !Task.isCancelled {
                    let message = try await connection.receive()
                    guard !Task.isCancelled, socket === connection else { return }
                    if let data = Self.payload(message), let edition = Self.decodeEdition(data) {
                        accept(edition, data: data)
                    }
                }
            } catch {}
            guard !Task.isCancelled, socket === connection else { return }
            disconnect()
            failures = min(failures + 1, 6)
            let delay = min(60.0, pow(2.0, Double(failures))) + Double.random(in: 0...1)
            do { try await Task.sleep(for: .seconds(delay)) } catch { return }
        }
    }

    private func keepAlive(_ connection: URLSessionWebSocketTask) async {
        while !Task.isCancelled {
            do {
                try await Task.sleep(for: .seconds(25))
                guard !Task.isCancelled, socket === connection else { return }
                if Date().timeIntervalSince(lastReply) > 65 {
                    connection.cancel(with: .goingAway, reason: nil)
                    return
                }
                try await connection.send(.string(#"{"type":"refresh","protocol":1}"#))
            } catch {
                if !Task.isCancelled { connection.cancel(with: .goingAway, reason: nil) }
                return
            }
        }
    }

    private func disconnect() {
        heartbeat?.cancel()
        heartbeat = nil
        socket?.cancel(with: .goingAway, reason: nil)
        socket = nil
        isConnected = false
    }

    private static func payload(_ message: URLSessionWebSocketTask.Message) -> Data? {
        switch message {
        case .data(let data): data
        case .string(let value): Data(value.utf8)
        @unknown default: nil
        }
    }

    private static func decodeEdition(_ data: Data) -> ServiceEditionMessage? {
        guard let message = try? JSONDecoder().decode(ServiceEditionMessage.self, from: data),
              message.type == "edition", message.protocol == 1, message.date.count == 10,
              !message.recipeID.isEmpty, message.recipeID.utf8.count <= 120 else { return nil }
        return message
    }

    private func accept(_ edition: ServiceEditionMessage, data: Data) {
        if issueDate != edition.date || featuredRecipeID != edition.recipeID {
            issueDate = edition.date
            featuredRecipeID = edition.recipeID
            defaults.set(data, forKey: cacheKey)
        }
        if !isConnected { isConnected = true }
        lastReply = Date()
        failures = 0
    }
}
