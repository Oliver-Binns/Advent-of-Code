import XCTest
@testable import AdventOfCode

final class Day2Tests: XCTestCase, SolutionTest {
    typealias SUT = Day2

    func testParsing() throws {
        try XCTAssertEqual(sut.route.prefix(6), [
            .orange, .blue, .blue, .violet, .blue
        ])
    }

    func testDistances() {
        XCTAssertEqual(Waypoint.red.distance(to: .orange), 1)
        XCTAssertEqual(Waypoint.orange.distance(to: .blue), 3)
        XCTAssertEqual(Waypoint.blue.distance(to: .blue), 6)
        XCTAssertEqual(Waypoint.blue.distance(to: .violet), 1)
        XCTAssertEqual(Waypoint.violet.distance(to: .blue), 5)
    }

    func testPartOne() throws {
        try XCTAssertEqual(sut.calculatePartOne(), 16)
        XCTAssertEqual(SUT(input: "roygbv").calculatePartOne(), 11)
        XCTAssertEqual(SUT(input: "vbgyor").calculatePartOne(), 30)
        XCTAssertEqual(SUT(input: "vvvvvv").calculatePartOne(), 35)
    }
    
    func testPartTwo() throws {
        XCTAssertEqual(SUT(input: "rybryb").calculatePartTwo(), 32)
        XCTAssertEqual(SUT(input: "vrvbvg").calculatePartTwo(), 33)
        XCTAssertEqual(SUT(input: "groovyyoyo").calculatePartTwo(), 55)
        XCTAssertEqual(SUT(input: "roygbvroygbvroygbv").calculatePartTwo(), 103)
    }
}
