import Foundation
import Observation

@Observable
public class ExportViewModel {
    public var raffle: Raffle = Raffle()
    public var isGeneratingExcel: Bool = false
    public var isError: Bool = false
    public var successMessage: String? = nil
    public var errorMessage: String? = nil

    public init() {}

    public func loadData() {
        if let currentRaffle = Global.raffle {
            raffle = currentRaffle
        }
    }

    public func generateExcel(completion: @escaping (URL?) -> Void) {
        isGeneratingExcel = true
        errorMessage = nil
        successMessage = nil

        DispatchQueue.global(qos: .userInitiated).async {
            Thread.sleep(forTimeInterval: 1.5) // Simulate file generation
            let fileName = "Raffle_\(self.raffle.name.replacingOccurrences(of: " ", with: "_"))_\(Int(Date().timeIntervalSince1970)).csv"
            let url = FileManager.default.temporaryDirectory.appendingPathComponent(fileName)

            let csvContent = "TicketNumber,BuyerName,BuyerPhone,Status,Price\n1,John Doe,+123456789,Paid,10.0\n2,Jane Smith,+987654321,Pending,10.0"

            do {
                try csvContent.write(to: url, atomically: true, encoding: .utf8)
                DispatchQueue.main.async {
                    self.isGeneratingExcel = false
                    self.successMessage = String(localized: "Report generated successfully!")
                    completion(url)
                }
            } catch {
                DispatchQueue.main.async {
                    self.isGeneratingExcel = false
                    self.isError = true
                    self.errorMessage = String(localized: "Failed to generate report: \(error.localizedDescription)")
                    completion(nil)
                }
            }
        }
    }
}
