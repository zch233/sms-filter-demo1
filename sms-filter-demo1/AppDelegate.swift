import UIKit

/// 应用程序委托类，管理应用程序生命周期
@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    /// 应用程序启动时调用
    /// - Parameters:
    ///   - application: 应用程序实例
    ///   - launchOptions: 启动选项
    /// - Returns: 是否继续启动
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // 配置App Group
        configureAppGroup()
        return true
    }

    /// 配置App Group，用于主App和Extension之间的数据共享
    private func configureAppGroup() {
        // App Group已在Xcode项目配置中设置，这里可以添加额外的配置逻辑
        print("App Group configured successfully")
    }

    // MARK: UISceneSession Lifecycle

    /// 创建新的场景会话配置
    /// - Parameters:
    ///   - application: 应用程序实例
    ///   - configuration: 场景配置
    /// - Returns: 场景会话配置
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // 使用默认配置
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    /// 场景会话断开连接
    /// - Parameters:
    ///   - application: 应用程序实例
    ///   - sceneSession: 场景会话
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // 可以在这里清理与已断开连接的场景相关的资源
    }
}
