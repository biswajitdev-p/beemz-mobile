import Foundation
import CoreLocation

class LocationPermissionStrategy : NSObject, PermissionStrategy, CLLocationManagerDelegate{
    private var locationManager = CLLocationManager()
    private var permissionStatusHandler : PermissionStatusHandler? = nil
    private var requestedPermission: PermissionGroup? = nil
    
    override init() {
        super.init()
        locationManager.delegate = self
    }
    
    func checkPermissionStatus(permission:PermissionGroup) -> PermissionStatus {
        return LocationPermissionStrategy.permissionStatus(permission: permission)
    }
    
    func checkServiceStatus(permission:PermissionGroup) -> ServiceStatus {
        return CLLocationManager.locationServicesEnabled() ? ServiceStatus.Enabled : ServiceStatus.Disabled
    }
    
    func requestPermission(permission:PermissionGroup, completionHandler : @escaping PermissionStatusHandler) {
        let status:PermissionStatus = self.checkPermissionStatus(permission: permission)
        if CLLocationManager.authorizationStatus() == CLAuthorizationStatus.authorizedWhenInUse && permission == PermissionGroup.LocationAlways {
            // don't do anything and continue requesting permissions
        } else if status != PermissionStatus.Denied {
            completionHandler(status)
        }
        
        permissionStatusHandler = completionHandler
        requestedPermission = permission
        
        if permission == PermissionGroup.Location {
            if Bundle.main.object(forInfoDictionaryKey: "NSLocationAlwaysUsageDescription") != nil {
                locationManager.requestAlwaysAuthorization()
            } else if Bundle.main.object(forInfoDictionaryKey: "NSLocationWhenInUseUsageDescription") != nil {
                locationManager.requestWhenInUseAuthorization()
            } else {
                NSException.init(name : NSExceptionName.internalInconsistencyException, reason:"To use location in iOS8 you need to define either NSLocationWhenInUseUsageDescription or NSLocationAlwaysUsageDescription in the app bundle's Info.plist file", userInfo:nil).raise()
            }
        } else if permission == PermissionGroup.LocationAlways {
            if Bundle.main.object(forInfoDictionaryKey: "NSLocationAlwaysUsageDescription") != nil {
                locationManager.requestAlwaysAuthorization()
            } else {
                NSException.init(name : NSExceptionName.internalInconsistencyException, reason:"To use location in iOS8 you need to define NSLocationAlwaysUsageDescription in the app bundle's Info.plist file", userInfo:nil).raise()
            }
        } else if permission == PermissionGroup.LocationWhenInUse {
            if Bundle.main.object(forInfoDictionaryKey: "NSLocationWhenInUseUsageDescription") != nil {
                locationManager.requestWhenInUseAuthorization()
            } else {
                NSException.init(name: NSExceptionName.internalInconsistencyException, reason:"To use location in iOS8 you need to define NSLocationWhenInUseUsageDescription in the app bundle's Info.plist file", userInfo:nil).raise()
            }
        }
    }
    
    internal func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        guard status != .notDetermined else { return }
        guard permissionStatusHandler != nil || requestedPermission != nil else { return }
        let permissionStatus:PermissionStatus = LocationPermissionStrategy.determinePermissionStatus(permission: requestedPermission!, authorizationStatus: status)
        permissionStatusHandler?(permissionStatus)
    }
    
    class func permissionStatus(permission: PermissionGroup) -> PermissionStatus {
        let authorizationStatus:CLAuthorizationStatus = CLLocationManager.authorizationStatus()
        let status:PermissionStatus = LocationPermissionStrategy.determinePermissionStatus(permission: permission, authorizationStatus:authorizationStatus)
        return status
    }
    
    class func determinePermissionStatus(permission:PermissionGroup, authorizationStatus:CLAuthorizationStatus) -> PermissionStatus {
        if permission == PermissionGroup.LocationAlways {
            switch (authorizationStatus) {
            case CLAuthorizationStatus.notDetermined:
                return PermissionStatus.Denied
            case CLAuthorizationStatus.restricted:
                return PermissionStatus.Restricted
            case CLAuthorizationStatus.authorizedWhenInUse,
                 CLAuthorizationStatus.denied:
                return PermissionStatus.PermanentlyDenied
            case CLAuthorizationStatus.authorizedAlways:
                return PermissionStatus.Granted
            default:
                return PermissionStatus.Denied
            }
        }
        
        switch (authorizationStatus) {
        case CLAuthorizationStatus.notDetermined:
            return PermissionStatus.Denied
        case CLAuthorizationStatus.restricted:
            return PermissionStatus.Restricted
        case CLAuthorizationStatus.denied:
            return PermissionStatus.PermanentlyDenied
        case CLAuthorizationStatus.authorizedWhenInUse,
             CLAuthorizationStatus.authorizedAlways:
            return PermissionStatus.Granted
        default:
            return PermissionStatus.Denied
        }
    }
}
