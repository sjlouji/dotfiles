// Sets the default app for file extensions using Apple's current API.
// usage: swift setdef.swift /Applications/X.app ext1 ext2 ...
import AppKit
import UniformTypeIdentifiers
let app = URL(fileURLWithPath: CommandLine.arguments[1])
let sem = DispatchSemaphore(value: 0)
for ext in CommandLine.arguments.dropFirst(2) {
    guard let t = UTType(filenameExtension: ext) else { print(ext, "no type"); continue }
    NSWorkspace.shared.setDefaultApplication(at: app, toOpen: t) { err in
        print(ext, t.identifier, err.map { "FAILED: \($0.localizedDescription)" } ?? "ok"); sem.signal()
    }
    sem.wait()
}
