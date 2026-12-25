import Foundation
import Tea

extension String {
    private static let randomDict = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

    func toBytes() -> [UInt8] {
        [UInt8](self.utf8)
    }

    private func hasTrailingComma() -> Bool {
        let bytes = Array(utf8)
        var inString = false
        var escaped = false
        var index = 0
        while index < bytes.count {
            let byte = bytes[index]
            if inString {
                if escaped {
                    escaped = false
                } else if byte == 92 {
                    escaped = true
                } else if byte == 34 {
                    inString = false
                }
            } else if byte == 34 {
                inString = true
            } else if byte == 44 {
                var next = index + 1
                while next < bytes.count && (bytes[next] == 9 || bytes[next] == 10 || bytes[next] == 13 || bytes[next] == 32) {
                    next += 1
                }
                if next < bytes.count && (bytes[next] == 93 || bytes[next] == 125) {
                    return true
                }
            }
            index += 1
        }
        return false
    }

    func jsonDecode() throws -> Any {
        let trimmed = trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            return [String: Any]()
        }
        if trimmed.hasTrailingComma() {
            throw TeaError("Failed to parse the value as json format")
        }
        do {
            return try JSONSerialization.jsonObject(with: Data(self.utf8), options: [.mutableContainers, .fragmentsAllowed])
        } catch {
            throw TeaError("Failed to parse the value as json format")
        }
    }

    func urlEncode() -> String {
        let unreserved = "*-._"
        let allowedCharacterSet = NSMutableCharacterSet.alphanumeric()
        allowedCharacterSet.addCharacters(in: unreserved)
        allowedCharacterSet.addCharacters(in: " ")
        var encoded = addingPercentEncoding(withAllowedCharacters: allowedCharacterSet as CharacterSet)
        encoded = encoded?.replacingOccurrences(of: " ", with: "%20")
        return encoded ?? ""
    }

    func isNumber() -> Bool {
        !isEmpty && rangeOfCharacter(from: CharacterSet.decimalDigits.inverted) == nil
    }
}

extension Date {
    public func toTimestamp() -> TimeInterval {
        TimeInterval(self.timeIntervalSince1970)
    }
}
