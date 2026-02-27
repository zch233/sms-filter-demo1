import IdentityLookup

/// 短信过滤器扩展，实现ILMessageFilterQueryHandling协议
class MessageFilterExtension: ILMessageFilterExtension {

    /// 处理短信查询请求
    /// - Parameters:
    ///   - queryRequest: 短信查询请求，包含发件人和消息内容
    ///   - completion: 完成回调，返回过滤结果
    override func handle(_ queryRequest: ILMessageFilterQueryRequest, completion: @escaping (ILMessageFilterQueryResponse) -> Void) {
        // 提取短信内容
        extractMessageContent(from: queryRequest)
        
        // 创建响应，标记为正常短信，不拦截
        let response = ILMessageFilterQueryResponse()
        response.action = .none // 不拦截短信
        
        // 调用完成回调
        completion(response)
    }

    /// 提取短信内容并通过App Group共享给主App
    /// - Parameter queryRequest: 短信查询请求
    private func extractMessageContent(from queryRequest: ILMessageFilterQueryRequest) {
        // 获取发件人
        guard let sender = queryRequest.sender else { return }
        
        // 获取短信内容
        guard let messageBody = queryRequest.messageBody else { return }
        
        // 获取当前时间
        let timestamp = getCurrentTimestamp()
        
        // 创建短信模型
        let message = Message(sender: sender, content: messageBody, timestamp: timestamp)
        
        // 保存到App Group的UserDefaults
        saveMessageToAppGroup(message)
        
        // 发送通知给主App
        notifyMainApp()
    }

    /// 获取当前时间戳
    /// - Returns: 格式化的时间字符串
    private func getCurrentTimestamp() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return dateFormatter.string(from: Date())
    }

    /// 保存短信到App Group的UserDefaults
    /// - Parameter message: 短信模型
    private func saveMessageToAppGroup(_ message: Message) {
        // App Group标识符
        let appGroupIdentifier = "group.com.example.smsfilterdemo1"
        
        // 获取App Group的UserDefaults
        guard let userDefaults = UserDefaults(suiteName: appGroupIdentifier) else { return }
        
        // 读取现有短信
        var messages: [Message] = []
        if let messagesData = userDefaults.data(forKey: "messages"),
           let decodedMessages = try? JSONDecoder().decode([Message].self, from: messagesData) {
            messages = decodedMessages
        }
        
        // 添加新短信
        messages.append(message)
        
        // 限制短信数量，只保留最近100条
        if messages.count > 100 {
            messages = Array(messages.suffix(100))
        }
        
        // 保存回UserDefaults
        if let encodedMessages = try? JSONEncoder().encode(messages) {
            userDefaults.set(encodedMessages, forKey: "messages")
        }
    }

    /// 发送通知给主App
    private func notifyMainApp() {
        // 使用达尔文通知中心发送通知
        let notificationName = "NewMessageReceived"
        CFNotificationCenterPostNotification(CFNotificationCenterGetDarwinNotifyCenter(), CFNotificationName(notificationName as CFString), nil, nil, true)
    }

    /// 短信模型
    struct Message: Codable {
        let sender: String
        let content: String
        let timestamp: String
    }
}
