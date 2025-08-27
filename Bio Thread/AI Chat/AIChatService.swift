import Foundation

struct AIChatService {
    static let endpoint = "https://1k6ibml23b.execute-api.us-east-1.amazonaws.com/prod/chat"

    static func sendMessage(_ prompt: String, completion: @escaping (Result<String, Error>) -> Void) {
        guard let url = URL(string: endpoint) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }

        let body: [String: Any] = ["prompt": prompt]
        let requestData = try? JSONSerialization.data(withJSONObject: body)

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = requestData

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let body = json["body"] as? String,
                  let bodyData = body.data(using: .utf8),
                  let replyObj = try? JSONSerialization.jsonObject(with: bodyData) as? [String: Any],
                  let reply = replyObj["reply"] as? String else {
                completion(.failure(NSError(domain: "Invalid response", code: 0)))
                return
            }

            completion(.success(reply))
        }.resume()
    }
}
