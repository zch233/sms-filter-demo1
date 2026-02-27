import UIKit

/// 场景委托类，管理应用程序的场景生命周期
class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    /// 应用程序窗口
    var window: UIWindow?

    /// 场景连接时调用
    /// - Parameters:
    ///   - scene: 场景实例
    ///   - session: 场景会话
    ///   - connectionOptions: 连接选项
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // 确保场景是窗口场景
        guard let _ = (scene as? UIWindowScene) else { return }
    }

    /// 场景断开连接时调用
    /// - Parameter scene: 场景实例
    func sceneDidDisconnect(_ scene: UIScene) {
        // 可以在这里清理与场景相关的资源
    }

    /// 场景变为活动状态时调用
    /// - Parameter scene: 场景实例
    func sceneDidBecomeActive(_ scene: UIScene) {
        // 场景变为活动状态时的处理
    }

    /// 场景将要变为非活动状态时调用
    /// - Parameter scene: 场景实例
    func sceneWillResignActive(_ scene: UIScene) {
        // 场景将要变为非活动状态时的处理
    }

    /// 场景进入后台时调用
    /// - Parameter scene: 场景实例
    func sceneDidEnterBackground(_ scene: UIScene) {
        // 场景进入后台时的处理
    }

    /// 场景将要进入前台时调用
    /// - Parameter scene: 场景实例
    func sceneWillEnterForeground(_ scene: UIScene) {
        // 场景将要进入前台时的处理
    }
}
