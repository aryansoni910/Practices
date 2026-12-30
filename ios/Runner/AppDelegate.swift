import Flutter
import LocalAuthentication
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: "com.example.app/biometric",
      binaryMessenger: engineBridge.applicationRegistrar.messenger())

    channel.setMethodCallHandler { call, result in
      let context = LAContext()
      var error: NSError?
      let canUse = context.canEvaluatePolicy(
        .deviceOwnerAuthenticationWithBiometrics, error: &error)

      switch call.method {
      case "checkBiometric":
        if canUse {
          result("available")
          return
        }
        switch error.flatMap({ LAError.Code(rawValue: $0.code) }) {
        case .biometryNotEnrolled: result("not_enrolled")
        case .biometryLockout: result("unavailable")
        default: result("not_available")
        }

      case "authenticate":
        context.evaluatePolicy(
          .deviceOwnerAuthenticationWithBiometrics,
          localizedReason: "Authenticate to continue"
        ) { success, authError in
          DispatchQueue.main.async {
            if success {
              result("success")
            } else {
              result(FlutterError(
                code: "AUTH_ERROR",
                message: authError?.localizedDescription,
                details: nil))
            }
          }
        }

      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
