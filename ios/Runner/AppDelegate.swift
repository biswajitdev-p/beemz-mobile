import UIKit
import Flutter
import GoogleMaps
// import workmanager

@main
@objc class AppDelegate: FlutterAppDelegate {

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
      UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
      GeneratedPluginRegistrant.register(with: self)
      UNUserNotificationCenter.current().delegate = self

//       GMSServices.provideAPIKey("AIzaSyAGa6jwKuLXH7jmYkC1fH7JW0RRdeqtpBE")
      GMSServices.provideAPIKey("AIzaSyC3UGn3N2TFMN45rw-nA2b3cbvuheBVWE8")

      // WorkmanagerPlugin.setPluginRegistrantCallback { registry in
      //     // Registry in this case is the FlutterEngine that is created in Workmanager's
      //     // performFetchWithCompletionHandler or BGAppRefreshTask.
      //     // This will make other plugins available during a background operation.
      //     GeneratedPluginRegistrant.register(with: registry)
      // }

//       WorkmanagerPlugin.registerTask(withIdentifier: "com.beemxyz.location")
      
      // UIApplication.shared.setMinimumBackgroundFetchInterval(TimeInterval(60*1))

      return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
    
    override func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        
        if #available(iOS 14.0, *) {
            completionHandler([.banner, .sound, .badge]) // shows banner in iOS 14+ and handles sound & badge
        } else {
            completionHandler([.alert, .sound, .badge]) // for iOS 13 and below
        }
    }
}
