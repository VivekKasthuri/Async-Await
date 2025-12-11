//
//  ExampleTests.swift
//  ExampleTests
//
//  Created by Vivekvardhan Kasthuri on 10/5/25.
//

import XCTest
import SwiftUI
@testable import Example

final class ExampleTests: XCTestCase {

    func testPrimaryButtonActionCalled() {
        var count = 0
        let view = PrimaryButtonView(title: "Test", action: { count += 1 }, font: .title, isDisabled: .constant(false))

        XCTAssertEqual(count, 0)
        // directly call the stored action to simulate a tap
        view.action()
        XCTAssertEqual(count, 1)
    }

    func testPrimaryButtonBindingReflectsExternalState() {
        var externalDisabled = false
        let binding = Binding<Bool>(get: { externalDisabled }, set: { externalDisabled = $0 })

        var view = PrimaryButtonView(title: "Test", action: {}, font: .title, isDisabled: binding)

        // initial state should reflect external value
        XCTAssertFalse(view.isDisabled)

        // writing to the view's binding should update the external value
        view.isDisabled = true
        XCTAssertTrue(externalDisabled)
    }

    func testProfilePictureBindingForwardsChanges() {
        var externalUrl = "https://example.com/image.jpg"
        let binding = Binding<String>(get: { externalUrl }, set: { externalUrl = $0 })

        var view = ProfilePictureView(imageUrl: binding)

        // initial read
        XCTAssertEqual(view.imageUrl, "https://example.com/image.jpg")

        // update through the view and ensure external updated
        view.imageUrl = "https://example.com/new.jpg"
        XCTAssertEqual(externalUrl, "https://example.com/new.jpg")
    }

}
