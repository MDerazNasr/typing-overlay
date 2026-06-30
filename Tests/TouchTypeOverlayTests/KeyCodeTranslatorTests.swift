import XCTest
@testable import TouchTypeOverlay

final class KeyCodeTranslatorTests: XCTestCase {
    private var translator: KeyCodeTranslator!

    override func setUp() {
        super.setUp()
        translator = KeyCodeTranslator()
    }

    override func tearDown() {
        translator = nil
        super.tearDown()
    }

    func testLetterKeyCodes() {
        XCTAssertEqual(translator.keyIdentity(for: 0), KeyIdentity("A"))
        XCTAssertEqual(translator.keyIdentity(for: 17), KeyIdentity("T"))
        XCTAssertEqual(translator.keyIdentity(for: 40), KeyIdentity("K"))
    }

    func testPunctuationKeyCodes() {
        XCTAssertEqual(translator.keyIdentity(for: 27), KeyIdentity("-"))
        XCTAssertEqual(translator.keyIdentity(for: 33), KeyIdentity("["))
        XCTAssertEqual(translator.keyIdentity(for: 39), KeyIdentity("'"))
        XCTAssertEqual(translator.keyIdentity(for: 43), KeyIdentity(","))
        XCTAssertEqual(translator.keyIdentity(for: 47), KeyIdentity("."))
    }

    func testSpaceKeyCode() {
        XCTAssertEqual(translator.keyIdentity(for: 49), KeyIdentity("Space"))
    }

    func testBottomRowModifierKeyCodes() {
        XCTAssertEqual(translator.keyIdentity(for: 55), KeyIdentity("LeftCommand"))
        XCTAssertEqual(translator.keyIdentity(for: 58), KeyIdentity("LeftAlt"))
        XCTAssertEqual(translator.keyIdentity(for: 59), KeyIdentity("LeftControl"))
        XCTAssertEqual(translator.keyIdentity(for: 54), KeyIdentity("RightCommand"))
        XCTAssertEqual(translator.keyIdentity(for: 61), KeyIdentity("RightAlt"))
        XCTAssertEqual(translator.keyIdentity(for: 62), KeyIdentity("RightControl"))
        XCTAssertEqual(translator.keyIdentity(for: 63), KeyIdentity("Fn"))
    }

    func testArrowKeyCodes() {
        XCTAssertEqual(translator.keyIdentity(for: 123), KeyIdentity("LeftArrow"))
        XCTAssertEqual(translator.keyIdentity(for: 124), KeyIdentity("RightArrow"))
        XCTAssertEqual(translator.keyIdentity(for: 125), KeyIdentity("DownArrow"))
        XCTAssertEqual(translator.keyIdentity(for: 126), KeyIdentity("UpArrow"))
    }

    func testOuterColumnKeyCodes() {
        XCTAssertEqual(translator.keyIdentity(for: 50), KeyIdentity("`"))
        XCTAssertEqual(translator.keyIdentity(for: 48), KeyIdentity("Tab"))
        XCTAssertEqual(translator.keyIdentity(for: 57), KeyIdentity("CapsLock"))
        XCTAssertEqual(translator.keyIdentity(for: 56), KeyIdentity("LeftShift"))
        XCTAssertEqual(translator.keyIdentity(for: 51), KeyIdentity("Delete"))
        XCTAssertEqual(translator.keyIdentity(for: 42), KeyIdentity("\\"))
        XCTAssertEqual(translator.keyIdentity(for: 36), KeyIdentity("Return"))
        XCTAssertEqual(translator.keyIdentity(for: 60), KeyIdentity("RightShift"))
    }

    func testUnknownKeyCodeReturnsNil() {
        XCTAssertNil(translator.keyIdentity(for: 122))
    }
}
