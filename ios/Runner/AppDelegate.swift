import UIKit
import Flutter

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
	print(">>> Entering application(application=\(application),launchOptions=\(launchOptions))")
    GeneratedPluginRegistrant.register(with: self)
	print("<<< Exiting application(application=\(application),launchOptions=\(launchOptions))")
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
