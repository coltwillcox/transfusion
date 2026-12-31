// Transfusion.app's launcher. macOS gives a magnet link or a .torrent file
// to an app, as an Apple Event rather than an argument, and an app has no
// terminal. This takes what macOS gives and runs the transfusion beside it:
// handed to the Transfusion already running if there is one (its Add dialog
// opens), else in a new terminal window. Run with --make-default, it asks
// macOS to make Transfusion.app what opens both (`transfusion register`).

import AppKit
import UniformTypeIdentifiers

/// The real program, beside this launcher in Contents/MacOS.
let bundled = Bundle.main.executableURL!.deletingLastPathComponent().appendingPathComponent("transfusion").path

/// `s` in single quotes, for sh.
func shQuote(_ s: String) -> String {
    return "'" + s.replacingOccurrences(of: "'", with: "'\\''") + "'"
}

/// Run the bundled transfusion with `args` and wait: its exit status.
func runBundled(_ args: [String]) -> Int32 {
    let p = Process()
    p.executableURL = URL(fileURLWithPath: bundled)
    p.arguments = args
    p.standardOutput = FileHandle.nullDevice
    p.standardError = FileHandle.nullDevice
    do { try p.run() } catch { return -1 }
    p.waitUntilExit()
    return p.terminationStatus
}

/// Transfusion in a new terminal window, with `args`. A .command file is
/// what macOS opens in Terminal (or the terminal chosen for them) without
/// asking for permission to control it; it removes itself first.
func inTerminal(_ args: [String]) {
    let file = FileManager.default.temporaryDirectory
        .appendingPathComponent("transfusion-\(UUID().uuidString).command")
    let line = ([bundled] + args).map(shQuote).joined(separator: " ")
    let script = "#!/bin/sh\nrm -f \"$0\"\nclear\nexec \(line)\n"
    do {
        try script.write(to: file, atomically: true, encoding: .utf8)
        try FileManager.default.setAttributes([.posixPermissions: 0o755], ofItemAtPath: file.path)
    } catch {
        return
    }
    NSWorkspace.shared.open(file)
}

final class Launcher: NSObject, NSApplicationDelegate {
    /// Whether macOS gave something to open.
    var opened = false
    /// For --make-default: the answers still to come, and what failed.
    var left = 2
    var failed: [String] = []

    /// Magnet links (the scheme Info.plist claims) and .torrent files both
    /// come here.
    func application(_ application: NSApplication, open urls: [URL]) {
        opened = true
        for u in urls {
            let link = u.isFileURL ? u.path : u.absoluteString
            if runBundled(["--hand-off", link]) != 0 { inTerminal([link]) }
        }
        finish()
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        if CommandLine.arguments.contains("--make-default") {
            makeDefault()
            return
        }
        // Opened by itself (from Finder, Launchpad or the Dock): Transfusion
        // alone. What macOS gives arrives before this, or just after.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            if !self.opened {
                inTerminal([])
                self.finish()
            }
        }
    }

    /// Quit in a moment, once the terminal has been asked to open.
    func finish() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { NSApp.terminate(nil) }
    }

    /// Ask macOS to make this app what opens magnet links and .torrent
    /// files; it may ask the user to confirm. Prints "ok" and exits 0, or
    /// says what failed and exits 1.
    func makeDefault() {
        let app = Bundle.main.bundleURL
        let ws = NSWorkspace.shared
        ws.setDefaultApplication(at: app, toOpenURLsWithScheme: "magnet") { err in
            DispatchQueue.main.async { self.answered("magnet links", err) }
        }
        if let t = UTType(filenameExtension: "torrent") {
            ws.setDefaultApplication(at: app, toOpen: t) { err in
                DispatchQueue.main.async { self.answered(".torrent files", err) }
            }
        } else {
            answered(".torrent files", nil)
        }
    }

    func answered(_ what: String, _ err: Error?) {
        if let e = err { failed.append("\(what): \(e.localizedDescription)") }
        left -= 1
        if left > 0 { return }
        if failed.isEmpty {
            print("ok")
            exit(0)
        }
        FileHandle.standardError.write((failed.joined(separator: "\n") + "\n").data(using: .utf8)!)
        exit(1)
    }
}

let app = NSApplication.shared
let launcher = Launcher()
app.delegate = launcher
app.setActivationPolicy(.accessory)
app.run()
