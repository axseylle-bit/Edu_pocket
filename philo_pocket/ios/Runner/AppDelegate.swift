import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  private let securityChannel = "com.edupocket/security"
  private var isSecureMode = false
  private var blurOverlayView: UIView?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    let controller = window?.rootViewController as? FlutterViewController
    if let messenger = controller?.binaryMessenger {
      let channel = FlutterMethodChannel(name: securityChannel, binaryMessenger: messenger)
      channel.setMethodCallHandler { [weak self] (call, result) in
        guard let self = self else { return }
        switch call.method {
        case "enableSecure":
          self.isSecureMode = true
          self.checkScreenRecording(channel: channel)
          result(true)
        case "disableSecure":
          self.isSecureMode = false
          self.removeBlurOverlay()
          result(true)
        default:
          result(FlutterMethodNotImplemented)
        }
      }

      // 1. Détection de capture d'écran (Screenshot)
      NotificationCenter.default.addObserver(
        forName: UIApplication.userDidTakeScreenshotNotification,
        object: nil,
        queue: .main
      ) { [weak self] _ in
        guard let self = self, self.isSecureMode else { return }
        channel.invokeMethod("onScreenshotTaken", arguments: nil)
      }

      // 2. Détection d'enregistrement vidéo d'écran (Screen Recording)
      NotificationCenter.default.addObserver(
        forName: UIScreen.capturedDidChangeNotification,
        object: nil,
        queue: .main
      ) { [weak self] _ in
        guard let self = self, self.isSecureMode else { return }
        self.checkScreenRecording(channel: channel)
      }
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // Vérifier et masquer si enregistrement d'écran actif
  private func checkScreenRecording(channel: FlutterMethodChannel) {
    let isCaptured = UIScreen.main.isCaptured
    if isCaptured && isSecureMode {
      applyBlurOverlay(message: "Enregistrement d'écran interdit sur les cours EduPocket")
    } else if !isCaptured && blurOverlayView != nil && UIApplication.shared.applicationState == .active {
      removeBlurOverlay()
    }
  }

  // 3. Masquer l'écran dans le multitâche (App Switcher)
  override func applicationWillResignActive(_ application: UIApplication) {
    super.applicationWillResignActive(application)
    if isSecureMode {
      applyBlurOverlay(message: "EduPocket - Contenu protégé")
    }
  }

  override func applicationDidBecomeActive(_ application: UIApplication) {
    super.applicationDidBecomeActive(application)
    if !UIScreen.main.isCaptured {
      removeBlurOverlay()
    }
  }

  private func applyBlurOverlay(message: String) {
    guard blurOverlayView == nil, let window = self.window else { return }
    let overlay = UIView(frame: window.bounds)
    overlay.backgroundColor = UIColor.systemBackground
    overlay.autoresizingMask = [.flexibleWidth, .flexibleHeight]

    let label = UILabel()
    label.text = message
    label.font = UIFont.boldSystemFont(ofSize: 17)
    label.textColor = UIColor.label
    label.textAlignment = .center
    label.numberOfLines = 0
    label.translatesAutoresizingMaskIntoConstraints = false
    overlay.addSubview(label)

    NSLayoutConstraint.activate([
      label.centerXAnchor.constraint(equalTo: overlay.centerXAnchor),
      label.centerYAnchor.constraint(equalTo: overlay.centerYAnchor),
      label.leadingAnchor.constraint(greaterThanOrEqualTo: overlay.leadingAnchor, constant: 24),
      label.trailingAnchor.constraint(lessThanOrEqualTo: overlay.trailingAnchor, constant: -24),
    ])

    window.addSubview(overlay)
    self.blurOverlayView = overlay
  }

  private func removeBlurOverlay() {
    blurOverlayView?.removeFromSuperview()
    blurOverlayView = nil
  }
}
