import Flutter
import UIKit

public class SwiftPermissionManagerPlugin: NSObject, FlutterPlugin {
    var methodResult: FlutterResult? = nil
    let permissionManager = PermissionManager()
    
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "com.elaunch.permissions", binaryMessenger: registrar.messenger())
        let instance = SwiftPermissionManagerPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }
    
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "checkPermissionStatus" :
            let permission = Codec.decodePermissionGroupFrom(event: Int(truncating: call.arguments as! NSNumber))
            PermissionManager.checkPermissionStatus(permission: permission, result: result)
            break
        case "checkServiceStatus" :
            let permission = Codec.decodePermissionGroupFrom(event: Int(truncating: call.arguments as! NSNumber))
            PermissionManager.checkServiceStatus(permission : permission, result: result)
            break
        case "requestPermissions" :
            if self.methodResult != nil {
                result(FlutterError(
                    code: "ERROR_ALREADY_REQUESTING_PERMISSIONS",
                    message: "A request for permissions is already running, please wait for it to finish before doing another request (note that you can request multiple permissions at the same time).",
                    details: nil
                ))
            }
            self.methodResult = result
            var  perms = [Int]()
            for obj in call.arguments as! [AnyObject] {
                perms.append(Int(truncating: obj as! NSNumber))
            }
            guard let permissions = Codec.decodePermissionGroupsFrom(event: perms) as? [PermissionGroup] else {
                result(FlutterError(
                    code: "ERROR_PERMISSIONS_CANNOT_BE_NULL",
                    message: "A request for permissions cannot be empty.",
                    details: nil
                ))
                return
            }
            self.permissionManager.requestPermissions(permissions: permissions) { permissionResultRequest in
                if self.methodResult != nil {
                    self.methodResult!(permissionResultRequest)
                }
                self.methodResult = nil
            }
            break
        case "shouldShowRequestPermissionRationale":
            result(false)
            break
        case "openAppSettings":
            PermissionManager.openAppSettings(result: result)
            break
        default:
            result(FlutterMethodNotImplemented)
            break
        }
    }
}
