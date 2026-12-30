import Flutter
import LocalAuthentication
import UIKit
import XCTest
@testable import Runner

final class RunnerTests: XCTestCase {

  func testAppBootsWithSwiftAppDelegateNotKotlin() {
    let delegate = UIApplication.shared.delegate
    XCTAssertNotNil(delegate, "UIApplication delegate should exist on iOS")
    XCTAssertTrue(delegate is AppDelegate, "iOS must launch Swift AppDelegate")
  }

  func testFaceIdUsageDescriptionPresentInInfoPlist() {
    let usage = Bundle.main.object(forInfoDictionaryKey: "NSFaceIDUsageDescription") as? String
    XCTAssertNotNil(usage, "NSFaceIDUsageDescription is required in Info.plist for iOS biometrics")
    XCTAssertFalse((usage ?? "").isEmpty)
  }

  func testLocalAuthenticationContextRunsOnIOS() {
    let context = LAContext()
    var error: NSError?
    let canUse = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error)
    // On iOS Simulator without enrolled Face ID, canUse is false with an LAError, which is valid
    XCTAssertTrue(canUse || error != nil, "LAContext should evaluate biometric policy on iOS")
  }
}
