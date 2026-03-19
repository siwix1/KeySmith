import Foundation

enum TerminalCommands {
    static let all: [Shortcut] = navigation + files + textProcessing + processManagement + networking + git + permissions

    // MARK: - Navigation

    static let navigation: [Shortcut] = [
        Shortcut(command: "cd <dir>", description: "Change directory", group: "Navigation"),
        Shortcut(command: "cd ~", description: "Go to home directory", group: "Navigation"),
        Shortcut(command: "cd -", description: "Go to previous directory", group: "Navigation"),
        Shortcut(command: "pwd", description: "Print working directory", group: "Navigation"),
        Shortcut(command: "ls -la", description: "List all files with details", group: "Navigation"),
        Shortcut(command: "tree -L 2", description: "Show directory tree (2 levels)", group: "Navigation"),
        Shortcut(command: "find . -name '*.txt'", description: "Find files by name", group: "Navigation"),
        Shortcut(command: "which <cmd>", description: "Show path of a command", group: "Navigation"),
    ]

    // MARK: - File Operations

    static let files: [Shortcut] = [
        Shortcut(command: "cp -r src dst", description: "Copy files/directories", group: "Files"),
        Shortcut(command: "mv src dst", description: "Move or rename", group: "Files"),
        Shortcut(command: "rm -rf <dir>", description: "Remove directory recursively", group: "Files"),
        Shortcut(command: "mkdir -p a/b/c", description: "Create nested directories", group: "Files"),
        Shortcut(command: "touch file.txt", description: "Create empty file", group: "Files"),
        Shortcut(command: "ln -s target link", description: "Create symbolic link", group: "Files"),
        Shortcut(command: "cat file.txt", description: "Print file contents", group: "Files"),
        Shortcut(command: "head -n 20 file", description: "Show first 20 lines", group: "Files"),
        Shortcut(command: "tail -f logfile", description: "Follow log file", group: "Files"),
        Shortcut(command: "wc -l file", description: "Count lines in file", group: "Files"),
        Shortcut(command: "diff a.txt b.txt", description: "Compare two files", group: "Files"),
        Shortcut(command: "tar -czf a.tar.gz dir", description: "Compress directory", group: "Files"),
        Shortcut(command: "tar -xzf a.tar.gz", description: "Extract tar.gz archive", group: "Files"),
    ]

    // MARK: - Text Processing

    static let textProcessing: [Shortcut] = [
        Shortcut(command: "grep -r 'pattern' .", description: "Search text recursively", group: "Text Processing"),
        Shortcut(command: "grep -rn 'pat' --include='*.swift'", description: "Search in specific file types", group: "Text Processing"),
        Shortcut(command: "sed 's/old/new/g' file", description: "Find and replace in file", group: "Text Processing"),
        Shortcut(command: "awk '{print $1}' file", description: "Print first column", group: "Text Processing"),
        Shortcut(command: "sort file | uniq", description: "Sort and deduplicate", group: "Text Processing"),
        Shortcut(command: "cut -d',' -f1 file.csv", description: "Extract CSV column", group: "Text Processing"),
        Shortcut(command: "tr 'A-Z' 'a-z'", description: "Convert to lowercase", group: "Text Processing"),
        Shortcut(command: "xargs", description: "Build commands from stdin", group: "Text Processing"),
        Shortcut(command: "| pbcopy", description: "Copy output to clipboard", group: "Text Processing"),
        Shortcut(command: "pbpaste", description: "Paste from clipboard", group: "Text Processing"),
    ]

    // MARK: - Process Management

    static let processManagement: [Shortcut] = [
        Shortcut(command: "ps aux", description: "List all processes", group: "Processes"),
        Shortcut(command: "top", description: "Live process monitor", group: "Processes"),
        Shortcut(command: "kill -9 <pid>", description: "Force kill process", group: "Processes"),
        Shortcut(command: "killall <name>", description: "Kill by process name", group: "Processes"),
        Shortcut(command: "bg / fg", description: "Background/foreground job", group: "Processes"),
        Shortcut(command: "Ctrl+C", description: "Interrupt current process", group: "Processes"),
        Shortcut(command: "Ctrl+Z", description: "Suspend current process", group: "Processes"),
        Shortcut(command: "Ctrl+D", description: "End of input / exit shell", group: "Processes"),
        Shortcut(command: "nohup cmd &", description: "Run detached from terminal", group: "Processes"),
    ]

    // MARK: - Networking

    static let networking: [Shortcut] = [
        Shortcut(command: "curl -X GET <url>", description: "HTTP GET request", group: "Networking"),
        Shortcut(command: "curl -X POST -d '{}'", description: "HTTP POST with data", group: "Networking"),
        Shortcut(command: "ping <host>", description: "Check host connectivity", group: "Networking"),
        Shortcut(command: "ssh user@host", description: "SSH into remote server", group: "Networking"),
        Shortcut(command: "scp file user@host:path", description: "Copy file to remote", group: "Networking"),
        Shortcut(command: "lsof -i :8080", description: "Find process on port", group: "Networking"),
        Shortcut(command: "netstat -an | grep LISTEN", description: "Show listening ports", group: "Networking"),
        Shortcut(command: "ifconfig", description: "Show network interfaces", group: "Networking"),
    ]

    // MARK: - Git

    static let git: [Shortcut] = [
        Shortcut(command: "git status", description: "Show working tree status", group: "Git"),
        Shortcut(command: "git log --oneline -20", description: "Recent commits (compact)", group: "Git"),
        Shortcut(command: "git diff", description: "Show unstaged changes", group: "Git"),
        Shortcut(command: "git add -p", description: "Stage changes interactively", group: "Git"),
        Shortcut(command: "git commit -m 'msg'", description: "Commit with message", group: "Git"),
        Shortcut(command: "git push origin main", description: "Push to remote", group: "Git"),
        Shortcut(command: "git pull --rebase", description: "Pull with rebase", group: "Git"),
        Shortcut(command: "git checkout -b branch", description: "Create and switch branch", group: "Git"),
        Shortcut(command: "git stash / git stash pop", description: "Stash / restore changes", group: "Git"),
        Shortcut(command: "git reset --soft HEAD~1", description: "Undo last commit (keep changes)", group: "Git"),
        Shortcut(command: "git cherry-pick <sha>", description: "Apply specific commit", group: "Git"),
        Shortcut(command: "git blame file", description: "Show who changed each line", group: "Git"),
    ]

    // MARK: - Permissions

    static let permissions: [Shortcut] = [
        Shortcut(command: "chmod +x script.sh", description: "Make file executable", group: "Permissions"),
        Shortcut(command: "chmod 644 file", description: "Set read/write owner, read others", group: "Permissions"),
        Shortcut(command: "chown user:group file", description: "Change file ownership", group: "Permissions"),
        Shortcut(command: "sudo <cmd>", description: "Run as superuser", group: "Permissions"),
    ]
}
