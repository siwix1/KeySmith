import Foundation

enum JavaScriptCommands {
    static let all: [Shortcut] = consoleBasics + domSelection + domManipulation + debugging + network + storage + utilities + performance

    // MARK: - Console Basics

    static let consoleBasics: [Shortcut] = [
        Shortcut(command: "console.log('msg')", description: "Log to console", group: "Console"),
        Shortcut(command: "console.error('msg')", description: "Log error (red)", group: "Console"),
        Shortcut(command: "console.warn('msg')", description: "Log warning (yellow)", group: "Console"),
        Shortcut(command: "console.table(arr)", description: "Display data as table", group: "Console"),
        Shortcut(command: "console.dir(obj)", description: "Interactive object listing", group: "Console"),
        Shortcut(command: "console.group('name')", description: "Start grouped output", group: "Console"),
        Shortcut(command: "console.groupEnd()", description: "End grouped output", group: "Console"),
        Shortcut(command: "console.time('label')", description: "Start timer", group: "Console"),
        Shortcut(command: "console.timeEnd('label')", description: "End timer and print", group: "Console"),
        Shortcut(command: "console.clear()", description: "Clear console", group: "Console"),
        Shortcut(command: "console.count('label')", description: "Count invocations", group: "Console"),
        Shortcut(command: "console.trace()", description: "Print stack trace", group: "Console"),
    ]

    // MARK: - DOM Selection

    static let domSelection: [Shortcut] = [
        Shortcut(command: "$('selector')", description: "querySelector shorthand", group: "DOM Selection"),
        Shortcut(command: "$$('selector')", description: "querySelectorAll shorthand", group: "DOM Selection"),
        Shortcut(command: "$0", description: "Last inspected element", group: "DOM Selection"),
        Shortcut(command: "$1, $2, $3, $4", description: "Previous inspected elements", group: "DOM Selection"),
        Shortcut(command: "$x('//xpath')", description: "XPath query", group: "DOM Selection"),
        Shortcut(command: "document.getElementById('id')", description: "Get element by ID", group: "DOM Selection"),
        Shortcut(command: "document.querySelectorAll('.cls')", description: "Get all matching elements", group: "DOM Selection"),
        Shortcut(command: "getEventListeners($0)", description: "Get element's event listeners", group: "DOM Selection"),
    ]

    // MARK: - DOM Manipulation

    static let domManipulation: [Shortcut] = [
        Shortcut(command: "$0.style.border='2px solid red'", description: "Highlight element", group: "DOM Manipulation"),
        Shortcut(command: "$0.remove()", description: "Remove selected element", group: "DOM Manipulation"),
        Shortcut(command: "$0.textContent = 'new'", description: "Change element text", group: "DOM Manipulation"),
        Shortcut(command: "$0.classList.toggle('cls')", description: "Toggle CSS class", group: "DOM Manipulation"),
        Shortcut(command: "$0.setAttribute('k','v')", description: "Set attribute", group: "DOM Manipulation"),
        Shortcut(command: "document.designMode = 'on'", description: "Make page editable", group: "DOM Manipulation"),
        Shortcut(command: "document.body.contentEditable=true", description: "Make body editable", group: "DOM Manipulation"),
    ]

    // MARK: - Debugging

    static let debugging: [Shortcut] = [
        Shortcut(command: "debugger", description: "Set breakpoint in code", group: "Debugging"),
        Shortcut(command: "debug(fn)", description: "Break when function called", group: "Debugging"),
        Shortcut(command: "undebug(fn)", description: "Remove function breakpoint", group: "Debugging"),
        Shortcut(command: "monitor(fn)", description: "Log when function called", group: "Debugging"),
        Shortcut(command: "unmonitor(fn)", description: "Stop monitoring function", group: "Debugging"),
        Shortcut(command: "monitorEvents($0, 'click')", description: "Log events on element", group: "Debugging"),
        Shortcut(command: "unmonitorEvents($0)", description: "Stop monitoring events", group: "Debugging"),
        Shortcut(command: "copy(obj)", description: "Copy object to clipboard", group: "Debugging"),
        Shortcut(command: "keys(obj) / values(obj)", description: "Object keys / values", group: "Debugging"),
    ]

    // MARK: - Network & Fetch

    static let network: [Shortcut] = [
        Shortcut(command: "await fetch('/api').then(r=>r.json())", description: "Fetch JSON from API", group: "Network"),
        Shortcut(command: "await fetch(url,{method:'POST',body:JSON.stringify(d),headers:{'Content-Type':'application/json'}})", description: "POST JSON request", group: "Network"),
        Shortcut(command: "navigator.onLine", description: "Check if online", group: "Network"),
        Shortcut(command: "performance.getEntriesByType('resource')", description: "List loaded resources", group: "Network"),
    ]

    // MARK: - Storage

    static let storage: [Shortcut] = [
        Shortcut(command: "localStorage.getItem('key')", description: "Read from localStorage", group: "Storage"),
        Shortcut(command: "localStorage.setItem('k','v')", description: "Write to localStorage", group: "Storage"),
        Shortcut(command: "localStorage.clear()", description: "Clear localStorage", group: "Storage"),
        Shortcut(command: "JSON.parse(localStorage.getItem('k'))", description: "Read JSON from storage", group: "Storage"),
        Shortcut(command: "sessionStorage.getItem('key')", description: "Read from sessionStorage", group: "Storage"),
        Shortcut(command: "document.cookie", description: "Read all cookies", group: "Storage"),
        Shortcut(command: "document.cookie='k=v; path=/'", description: "Set a cookie", group: "Storage"),
    ]

    // MARK: - Utilities

    static let utilities: [Shortcut] = [
        Shortcut(command: "JSON.stringify(obj, null, 2)", description: "Pretty-print JSON", group: "Utilities"),
        Shortcut(command: "JSON.parse(str)", description: "Parse JSON string", group: "Utilities"),
        Shortcut(command: "structuredClone(obj)", description: "Deep clone object", group: "Utilities"),
        Shortcut(command: "btoa('text') / atob('base64')", description: "Base64 encode / decode", group: "Utilities"),
        Shortcut(command: "encodeURIComponent(str)", description: "URL-encode string", group: "Utilities"),
        Shortcut(command: "crypto.randomUUID()", description: "Generate UUID", group: "Utilities"),
        Shortcut(command: "new Date().toISOString()", description: "Current timestamp (ISO)", group: "Utilities"),
        Shortcut(command: "navigator.clipboard.readText()", description: "Read clipboard text", group: "Utilities"),
        Shortcut(command: "window.location", description: "Current URL info", group: "Utilities"),
        Shortcut(command: "window.history.back()", description: "Go back in history", group: "Utilities"),
    ]

    // MARK: - Performance

    static let performance: [Shortcut] = [
        Shortcut(command: "performance.now()", description: "High-res timestamp (ms)", group: "Performance"),
        Shortcut(command: "performance.mark('start')", description: "Create performance mark", group: "Performance"),
        Shortcut(command: "performance.measure('m','start','end')", description: "Measure between marks", group: "Performance"),
        Shortcut(command: "window.requestAnimationFrame(fn)", description: "Run before next paint", group: "Performance"),
        Shortcut(command: "new PerformanceObserver(cb).observe({type:'paint'})", description: "Observe paint events", group: "Performance"),
    ]
}
