# SMS Filter Demo

## 项目简介

本项目是一个基于iOS的SMS Filter Extension实现，用于在测试环境中获取非通讯录短信内容。项目包含主App和Message Filter Extension两个Target，通过App Group实现数据共享。

## 工程结构

```
sms-filter-demo1/
├── sms-filter-demo1/
│   ├── AppDelegate.swift
│   ├── SceneDelegate.swift
│   ├── ViewController.swift
│   ├── Main.storyboard
│   ├── LaunchScreen.storyboard
│   ├── Assets.xcassets
│   └── Info.plist
├── MessageFilterExtension/
│   ├── MessageFilterExtension.swift
│   └── Info.plist
└── sms-filter-demo1.xcodeproj/
    └── project.pbxproj
```

## Xcode工程创建步骤

1. **新建工程**
   - 打开Xcode，选择"Create a new Xcode project"
   - 选择"iOS" -> "App"
   - 填写项目信息，选择Swift作为开发语言，选择Storyboard作为用户界面
   - 点击"Create"创建工程

2. **添加Message Filter Extension**
   - 在Xcode中，选择"File" -> "New" -> "Target"
   - 选择"iOS" -> "Message Filter Extension"
   - 填写Extension名称，如"MessageFilterExtension"
   - 点击"Finish"完成添加

## App Group配置全流程

1. **在Apple Developer账户中创建App Group**
   - 登录Apple Developer网站
   - 进入"Certificates, Identifiers & Profiles"
   - 选择"Identifiers" -> "App Groups"
   - 点击"+"按钮，创建新的App Group
   - 填写App Group名称，如"group.com.example.smsfilterdemo1"
   - 点击"Continue" -> "Register"完成创建

2. **在Xcode中配置App Group**
   - 选择主App Target，进入"Signing & Capabilities"
   - 点击"+"按钮，添加"App Groups" capability
   - 勾选刚刚创建的App Group
   - 对Message Filter Extension Target执行相同操作

3. **更新代码中的App Group标识符**
   - 在`ViewController.swift`和`MessageFilterExtension.swift`中，将`appGroupIdentifier`变量的值修改为你创建的App Group标识符

## 测试机部署步骤

1. **系统设置授权**
   - 在测试设备上安装应用
   - 进入"设置" -> "信息"
   - 选择"未知与垃圾信息"
   - 启用你的应用的短信过滤功能

2. **短信测试方法**
   - 使用非通讯录中的号码发送短信到测试设备
   - 打开应用，查看是否能接收到短信内容

## 工程编译/运行注意事项

1. **iOS版本要求**
   - 最低支持iOS 11.0+
   - 推荐使用iOS 13.0+以获得最佳体验

2. **证书配置**
   - 确保你有有效的开发者证书
   - 确保App Group已正确配置到证书中

3. **崩溃排查**
   - 检查App Group标识符是否正确
   - 检查Info.plist文件中的配置是否正确
   - 查看Xcode控制台的错误信息

## 核心限制

1. **仅非通讯录短信**
   - 由于iOS的限制，SMS Filter Extension只能获取非通讯录中的短信内容

2. **无历史短信访问**
   - 只能获取Extension启用后收到的新短信，无法访问历史短信

3. **数据仅本地**
   - 所有短信数据仅存储在本地，不会上传到网络

## 代码说明

### 主App

- **AppDelegate.swift**: 应用程序委托，管理应用程序生命周期
- **SceneDelegate.swift**: 场景委托，管理应用程序的场景生命周期
- **ViewController.swift**: 主视图控制器，展示短信内容，监听Extension数据

### Message Filter Extension

- **MessageFilterExtension.swift**: 短信过滤器扩展，实现ILMessageFilterQueryHandling协议，提取短信内容并通过App Group共享给主App

## 运行效果

当有新的非通讯录短信到达时，Message Filter Extension会：
1. 提取短信内容（发件人、文本、时间）
2. 通过App Group将数据共享给主App
3. 发送通知给主App
4. 主App收到通知后更新UI，显示最新的短信内容

## 注意事项

- 本项目仅用于测试环境，不建议上架App Store
- 请遵守Apple的开发者 guidelines，不要滥用SMS Filter Extension功能
- 测试时请使用真实的测试设备，模拟器可能无法接收到短信
