import XCTest
@testable import AdventOfCode

final class Day5Tests: XCTestCase, SolutionTest {
    typealias SUT = Day5

    func testParsing() throws {
        try XCTAssertEqual(
            sut.commands,
            [.append(9), .multiply(9), .divide(2),
             .transform(1, into: 9), .octify, .backspace]
        )
    }

    func testAppend() {
        XCTAssertEqual(
            MicrowaveCommand.append(3).apply(to: 0),
            3
        )
        XCTAssertEqual(
            MicrowaveCommand.append(3).apply(to: 3),
            33
        )
    }

    func testMultiply() {
        XCTAssertEqual(
            MicrowaveCommand.multiply(11).apply(to: 0),
            0
        )
        XCTAssertEqual(
            MicrowaveCommand.multiply(11).apply(to: 123),
            1353
        )
    }

    func testDivide() {
        XCTAssertEqual(
            MicrowaveCommand.divide(7).apply(to: 118),
            16
        )
        XCTAssertEqual(
            MicrowaveCommand.divide(7).apply(to: 17),
            2
        )
    }

    func testTransform() {
        XCTAssertEqual(
            MicrowaveCommand.transform(1, into: 8).apply(to: 101),
            808
        )
        XCTAssertEqual(
            MicrowaveCommand.transform(0, into: 8).apply(to: 0),
            8
        )
    }

    func testOctify() {
        XCTAssertEqual(
            MicrowaveCommand.octify.apply(to: 123),
            173
        )
        XCTAssertEqual(
            MicrowaveCommand.octify.apply(to: 173),
            255
        )
    }

    func testBackspace() {
        XCTAssertEqual(
            MicrowaveCommand.backspace.apply(to: 26),
            2
        )
        XCTAssertEqual(
            MicrowaveCommand.backspace.apply(to: 2),
            0
        )
    }

    func testPartOne() throws {
        try XCTAssertEqual(sut.calculatePartOne(), 4268)
    }
    
    func testPartTwo() throws {
        try XCTAssertEqual(sut.calculatePartTwo(), 35332647)
    }
}
