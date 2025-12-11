// filepath: /Users/vivekvardhankasthuri/Desktop/Example/ExampleTests/PrimaryButtonViewTests.swift
//
//  PrimaryButtonViewTests.swift
//  ExampleTests
//
//  Created by automated test generator on 11/03/2025.
//

import XCTest
import SwiftUI
@testable import Example

final class PrimaryButtonViewTests: XCTestCase {

    func testActionCalled() {
        var count = 0
        let view = PrimaryButtonView(title: "Test", action: { count += 1 }, font: .title, isDisabled: .constant(false))

        XCTAssertEqual(count, 0)
        // directly call the stored action to simulate a tap
        view.action()
        XCTAssertEqual(count, 1)
    }

    func testBindingReflectsExternalState() {
        var externalDisabled = false
        let binding = Binding<Bool>(get: { externalDisabled }, set: { externalDisabled = $0 })

        var view = PrimaryButtonView(title: "Test", action: {}, font: .title, isDisabled: binding)

        // initial state should reflect external value
        XCTAssertFalse(view.isDisabled)

        // writing to the view's binding should update the external value
        view.isDisabled = true
        XCTAssertTrue(externalDisabled)
    }

    func testDefaultInitializerValues() {
        // use defaults: title default to empty string and isDisabled default false
        var view = PrimaryButtonView(action: {})

        XCTAssertEqual(view.title, "")
        XCTAssertFalse(view.isDisabled)
    }
}
