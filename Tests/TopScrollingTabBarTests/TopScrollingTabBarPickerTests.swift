import SwiftUI
import TopScrollingTabBar
import XCTest

final class TopScrollingTabBarPickerTests: XCTestCase {
    private enum ExampleTab: String, TopTab {
        case saved
        case archived

        var id: String { rawValue }
        var title: String { rawValue.capitalized }
    }

    @MainActor
    func testPublicViewAcceptsConsumerDefinedTabs() {
        let view = TopScrollingTabBar(selection: .constant(ExampleTab.saved)) { tab in
            Text(tab.title)
        }
        _ = view.body
    }
}
