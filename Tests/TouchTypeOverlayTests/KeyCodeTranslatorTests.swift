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

    func testUnknownKeyCodeReturnsNil() {
        XCTAssertNil(translator.keyIdentity(for: 122))
    }
}
