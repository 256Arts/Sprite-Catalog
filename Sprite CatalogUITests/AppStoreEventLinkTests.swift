import XCTest

/// Pure `URLComponents` checks mirroring the `appstoreevent` link parsing in `MainWindow.onOpenURL`
/// (host/path exactness, duplicate query items). No app launch, unlike `ScreenshotTests`.
///
/// This UI test target runs out-of-process from the app, so it cannot `@testable import` the app
/// module to exercise `MainScreen.appStoreEventDestination` directly — there is no unit test target
/// for that. See `AGENTS.md` for the canonical link and the allowlisted destination names.
final class AppStoreEventLinkTests: XCTestCase {

    func testLinkParsingIgnoresWrongHostOrPath() {
        func components(_ url: URL) -> URLComponents {
            URLComponents(url: url, resolvingAgainstBaseURL: false)!
        }

        let matching = components(URL(string: "https://www.256arts.com/spritecatalog/appstoreevent?destination=fonts")!)
        XCTAssertEqual(matching.host, "www.256arts.com")
        XCTAssertEqual(matching.path, "/spritecatalog/appstoreevent")

        let wrongHost = components(URL(string: "https://evil.example.com/spritecatalog/appstoreevent?destination=fonts")!)
        XCTAssertNotEqual(wrongHost.host, "www.256arts.com")

        let wrongPath = components(URL(string: "https://www.256arts.com/spritecatalog/appstoreevent/extra?destination=fonts")!)
        XCTAssertNotEqual(wrongPath.path, "/spritecatalog/appstoreevent")
    }

    func testDuplicateQueryItemsTakeTheFirstValue() {
        let url = URL(string: "https://www.256arts.com/spritecatalog/appstoreevent?title=First&title=Second&destination=fonts&destination=palettes")!
        let queryItems = URLComponents(url: url, resolvingAgainstBaseURL: false)!.queryItems!

        XCTAssertEqual(queryItems.first(where: { $0.name == "title" })?.value, "First")
        XCTAssertEqual(queryItems.first(where: { $0.name == "destination" })?.value, "fonts")
    }

    func testMalformedQueryIsHandledSafely() {
        let url = URL(string: "https://www.256arts.com/spritecatalog/appstoreevent?title=&destination=")!
        let queryItems = URLComponents(url: url, resolvingAgainstBaseURL: false)!.queryItems!

        XCTAssertEqual(queryItems.first(where: { $0.name == "title" })?.value, "")
        XCTAssertEqual(queryItems.first(where: { $0.name == "destination" })?.value, "")
    }

}
