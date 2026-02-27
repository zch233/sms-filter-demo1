import UIKit

/// 主视图控制器，展示从Message Filter Extension获取的短信内容
class ViewController: UIViewController {

    /// 发件人标签
    private let senderLabel: UILabel = {
        let label = UILabel()
        label.text = "发件人:"
        label.font = UIFont.boldSystemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    /// 发件人值标签
    private let senderValueLabel: UILabel = {
        let label = UILabel()
        label.text = "-"
        label.font = UIFont.systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    /// 短信内容标签
    private let contentLabel: UILabel = {
        let label = UILabel()
        label.text = "短信内容:"
        label.font = UIFont.boldSystemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    /// 短信内容值标签
    private let contentValueLabel: UILabel = {
        let label = UILabel()
        label.text = "-"
        label.font = UIFont.systemFont(ofSize: 16)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    /// 时间标签
    private let timeLabel: UILabel = {
        let label = UILabel()
        label.text = "接收时间:"
        label.font = UIFont.boldSystemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    /// 时间值标签
    private let timeValueLabel: UILabel = {
        let label = UILabel()
        label.text = "-"
        label.font = UIFont.systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    /// 短信列表
    private var messages: [Message] = []

    /// 表格视图，用于显示多条短信
    private let tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()

    /// App Group标识符
    private let appGroupIdentifier = "group.com.example.smsfilterdemo1"

    /// 通知名称，用于接收Extension发送的新短信通知
    private let newMessageNotificationName = Notification.Name("NewMessageReceived")

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        setupNotificationObserver()
        loadSavedMessages()
    }

    /// 设置用户界面
    private func setupUI() {
        view.backgroundColor = .white
        title = "短信过滤器"

        // 添加子视图
        view.addSubview(senderLabel)
        view.addSubview(senderValueLabel)
        view.addSubview(contentLabel)
        view.addSubview(contentValueLabel)
        view.addSubview(timeLabel)
        view.addSubview(timeValueLabel)
        view.addSubview(tableView)

        // 设置约束
        NSLayoutConstraint.activate([
            senderLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            senderLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            senderValueLabel.topAnchor.constraint(equalTo: senderLabel.topAnchor),
            senderValueLabel.leadingAnchor.constraint(equalTo: senderLabel.trailingAnchor, constant: 10),
            senderValueLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            contentLabel.topAnchor.constraint(equalTo: senderLabel.bottomAnchor, constant: 20),
            contentLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            contentValueLabel.topAnchor.constraint(equalTo: contentLabel.topAnchor),
            contentValueLabel.leadingAnchor.constraint(equalTo: contentLabel.trailingAnchor, constant: 10),
            contentValueLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            timeLabel.topAnchor.constraint(equalTo: contentLabel.bottomAnchor, constant: 20),
            timeLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            timeValueLabel.topAnchor.constraint(equalTo: timeLabel.topAnchor),
            timeValueLabel.leadingAnchor.constraint(equalTo: timeLabel.trailingAnchor, constant: 10),
            timeValueLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            tableView.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }

    /// 设置表格视图
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "MessageCell")
    }

    /// 设置通知观察者，监听新短信通知
    private func setupNotificationObserver() {
        NotificationCenter.default.addObserver(self, selector: #selector(handleNewMessage), name: newMessageNotificationName, object: nil)
    }

    /// 处理新短信通知
    @objc private func handleNewMessage() {
        loadSavedMessages()
        tableView.reloadData()
    }

    /// 从App Group的UserDefaults加载保存的短信
    private func loadSavedMessages() {
        if let userDefaults = UserDefaults(suiteName: appGroupIdentifier) {
            if let messagesData = userDefaults.data(forKey: "messages"),
               let decodedMessages = try? JSONDecoder().decode([Message].self, from: messagesData) {
                messages = decodedMessages
                // 更新最新一条短信的显示
                if let latestMessage = messages.last {
                    updateMessageDisplay(message: latestMessage)
                }
            }
        }
    }

    /// 更新短信显示
    /// - Parameter message: 要显示的短信
    private func updateMessageDisplay(message: Message) {
        senderValueLabel.text = message.sender
        contentValueLabel.text = message.content
        timeValueLabel.text = message.timestamp
    }

    /// 短信模型
    struct Message: Codable {
        let sender: String
        let content: String
        let timestamp: String
    }
}

// MARK: - UITableViewDelegate & UITableViewDataSource

extension ViewController: UITableViewDelegate, UITableViewDataSource {

    /// 返回表格视图的行数
    /// - Parameters:
    ///   - tableView: 表格视图
    ///   - section: 分区索引
    /// - Returns: 行数
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return messages.count
    }

    /// 返回单元格
    /// - Parameters:
    ///   - tableView: 表格视图
    ///   - indexPath: 索引路径
    /// - Returns: 单元格
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MessageCell", for: indexPath)
        let message = messages[indexPath.row]
        cell.textLabel?.text = "\(message.sender): \(message.content)"
        cell.detailTextLabel?.text = message.timestamp
        return cell
    }

    /// 单元格被选中时调用
    /// - Parameters:
    ///   - tableView: 表格视图
    ///   - indexPath: 索引路径
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let message = messages[indexPath.row]
        updateMessageDisplay(message: message)
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
