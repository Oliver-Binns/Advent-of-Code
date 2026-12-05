import Foundation

struct Day5: Solution {
    static let day = 5

    let commands: [MicrowaveCommand]

    init(input: String) {
        commands = input
            .matches(of: /\[(\S+)\]/)
            .map { $0.output.1 }
            .map(String.init)
            .compactMap(MicrowaveCommand.init)
    }
    
    func calculatePartOne() -> Int {
        (0..<3).reduce(Set(arrayLiteral: 0)) { values, _ in
            Set(values.flatMap { value in
                commands.map {
                    $0.apply(to: value)
                }
            })
        }.reduce(0, +)
    }
    
    func calculatePartTwo() -> Int {
        var currentValues = Set(arrayLiteral: 0)

        while true {
            let newValues: Set<Int>
            defer { currentValues = newValues }

            newValues = Set(currentValues.flatMap { value in
                commands.compactMap {
                    let newValue = $0.apply(to: value)
                    return newValue <= 9999 ? newValue: nil
                }
            })

            if currentValues == newValues {
                break
            }
        }

        return currentValues.reduce(0, +)
    }
}

enum MicrowaveCommand: Equatable, RawRepresentable {
    case append(Int)
    case multiply(Int)
    case divide(Int)
    case transform(Int, into: Int)
    case octify
    case backspace

    init?(rawValue: String) {
        switch rawValue {
        case "bksp": self = .backspace
        case "oct": self = .octify
        case _ where rawValue.starts(with: "*"):
            let number = Int(rawValue.filter { $0.isNumber})
            self = .multiply(number!)
        case _ where rawValue.starts(with: "/"):
            let number = Int(rawValue.filter { $0.isNumber})
            self = .divide(number!)
        case _ where rawValue.contains("->"):
            let matches = rawValue.matches(of: /\d+/)
                .map(\.output)
                .map(String.init)
                .compactMap(Int.init)
            self = .transform(matches[0], into: matches[1])
        case let value where rawValue.contains(/^\d+$/):
            self = .append(Int(value)!)
        default: return nil
        }
    }

    var rawValue: String {
        switch self {
        case .append(let value):
            "\(value)"
        case .multiply(let value):
            "*\(value)"
        case .divide(let value):
            "/\(value)"
        case .transform(let lhs, into: let rhs):
            "\(lhs)->\(rhs)"
        case .octify:
            "oct"
        case .backspace:
            "bksp"
        }
    }

    func apply(to value: Int) -> Int {
        return switch self {
        case .append(let amount):
            Int("\(value)\(amount)")!
        case .multiply(let multiplier):
            value * multiplier
        case .divide(let divisor):
            value / divisor
        case .transform(let from, into: let into):
            Int(
                value.description
                .replacingOccurrences(
                    of: from.description,
                    with: into.description
                )
            )!
        case .octify:
            Int(String(value, radix: 8))!
        case .backspace where value.description.count > 1:
            Int(value.description.prefix(
                upTo: value.description.index(before: value.description.endIndex)
            ))!
        default: 0
        }
    }
}
