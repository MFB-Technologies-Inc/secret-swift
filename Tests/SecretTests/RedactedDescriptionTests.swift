// RedactedDescriptionTests.swift
// Secret
//
// Copyright © 2023 MFB Technologies, Inc. All rights reserved.
//
// This source code is licensed under the MIT license found in the
// LICENSE file in the root directory of this source tree.

import Secret
import XCTest

final class RedactedDescriptionTests: XCTestCase {
    func testSinglePropertyStruct() {
        let value = Redacted(SinglePropertyStruct())
        XCTAssertEqual(value.description, "REDACTED")
    }

    func testMultiPropertyStruct() {
        let value = Redacted(MultiPropertyStruct())
        XCTAssertEqual(value.description, "REDACTED")
    }

    func testSinglePropertyClass() {
        let value = Redacted(SinglePropertyClass())
        XCTAssertEqual(value.description, "REDACTED")
    }

    func testSinglePropertySubClass() {
        let value = Redacted(SinglePropertySubClass())
        XCTAssertEqual(value.description, "REDACTED")
    }

    func testSinglePropertyFinalClass() {
        let value = Redacted(SinglePropertyFinalClass())
        XCTAssertEqual(value.description, "REDACTED")
    }

    func testSingleCaseEnum() {
        let value = Redacted(SingleCaseEnum.secret)
        XCTAssertEqual(value.description, "REDACTED")
    }

    func testMultiCaseEnum() {
        let value = Redacted(MultiCaseEnum.secretA)
        XCTAssertEqual(value.description, "REDACTED")
    }

    func testSingleCaseAssociatedValueEnum() {
        let value = Redacted(SingleCaseAssociatedValueEnum.secret("SECRET_VALUE"))
        XCTAssertEqual(value.description, "REDACTED")
    }

    func testMultiCaseAssociatedValueEnum() {
        let value = Redacted(MultiCaseAssociatedValueEnum.secretA("SECRET_VALUE"))
        XCTAssertEqual(value.description, "REDACTED")
    }

    @available(iOS 13, tvOS 13, macOS 10.15, watchOS 6, *)
    func testSinglePropertyActor() {
        let value = Redacted(SinglePropertyActor())
        XCTAssertEqual(value.description, "REDACTED")
    }

    @available(iOS 13, tvOS 13, macOS 10.15, watchOS 6, *)
    func testMultiPropertyActor() {
        let value = Redacted(MultiPropertyActor())
        XCTAssertEqual(value.description, "REDACTED")
    }
}
