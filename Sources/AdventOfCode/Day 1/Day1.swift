struct Day1: Solution {
    static let day = 1

    let idCounts: Dictionary<Int, Int>

    /// Initialise your solution
    ///
    /// - parameters:
    ///   - input: Contents of the `Day1.input` file within the same folder as this source file
    init(input: String) {
        let allIDs = input
            .components(separatedBy: "\n")
            .compactMap(Int.init)

        idCounts = Dictionary(
            allIDs.map { ($0, 1) }, 
            uniquingKeysWith: +
        )
    }

    /// Return your answer to the main activity of the advent calendar
    ///
    /// If you need to, you can change the return type of this method to any type that conforms to `CustomStringConvertible`, i.e. `String`, `Float`, etc.
    func calculatePartOne() -> Int {
        idCounts
            .sorted(by: >)
            .map(\.key)
            .prefix(3)
            .reduce(1, *)
    }

    /// Return your solution to the extension activity
    /// _ N.B. This is only unlocked when you have completed part one! _
    func calculatePartTwo() -> Int {
        idCounts
            .sorted(by: <)
            .map(\.key)
            .prefix(3)
            .reduce(1, *)
    }
}
