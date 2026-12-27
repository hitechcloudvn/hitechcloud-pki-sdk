// Example: credentials come from HITECHCLOUD_PKI_KEY.
// Run: swift run HiTechCloudPkiExample
import Foundation
import HiTechCloudPki

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Pki()
            print("Client ready: \(client.transport.baseURL)")
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
