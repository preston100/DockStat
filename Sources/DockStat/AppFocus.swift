import AppKit

/// Brings DockStat forward for its windows and details, and hands focus back afterwards.
/// Without this DockStat stays the active app with only its panels left, and window managers
/// (Rectangle, Magnet…) act on those instead of the window the user is looking at.
enum AppFocus {
    private static var previous: NSRunningApplication?

    static func take() {
        if let front = NSWorkspace.shared.frontmostApplication, front != .current { previous = front }
        NSApp.activate(ignoringOtherApps: true)
    }

    /// Call when a window or the details close. Waits a moment: a click in another app, or
    /// another DockStat window opening, already settles where focus goes.
    static func giveBack() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            let stillInUse = NSApp.windows.contains { $0.isVisible && $0.styleMask.contains(.titled) }
            guard NSApp.isActive, !stillInUse else { return }
            if let app = previous, !app.isTerminated {
                NSApp.yieldActivation(to: app)
                app.activate(from: .current, options: [])
            } else {
                // Hiding makes macOS pick the next app; the panels come straight back.
                NSApp.hide(nil)
                NSApp.unhideWithoutActivation()
            }
        }
    }
}

/// The panels' window. Only DockStat itself may move or resize it: window managers can see it
/// through Accessibility (VoiceOver needs that), but it belongs beside the Dock.
final class PanelWindow: NSPanel {
    private var isMovingItself = false
    private var glide: (timer: Timer, target: NSRect)?

    override var canBecomeKey: Bool { false }
    override var canBecomeMain: Bool { false }

    /// The only way to move the panel. Glides for a quarter second when `animated`.
    /// (AppKit's `animator()` can't be used: it bypasses the overrides below.)
    func move(to target: NSRect, animated: Bool) {
        if animated, let glide, glide.target == target { return }   // already on its way
        glide?.timer.invalidate()
        glide = nil
        let start = frame
        guard start != target else { return }
        guard animated else { apply(target); return }

        let began = ProcessInfo.processInfo.systemUptime
        let timer = Timer(timeInterval: 1.0 / 60, repeats: true) { [weak self] timer in
            guard let self else { timer.invalidate(); return }
            let t = min(1, (ProcessInfo.processInfo.systemUptime - began) / 0.25)
            let k = t * t * (3 - 2 * t)
            func mix(_ a: CGFloat, _ b: CGFloat) -> CGFloat { a + (b - a) * k }
            if t < 1 {
                self.apply(NSRect(x: mix(start.minX, target.minX), y: mix(start.minY, target.minY),
                                  width: mix(start.width, target.width), height: mix(start.height, target.height)))
            } else {
                timer.invalidate()
                self.glide = nil
                self.apply(target)
            }
        }
        RunLoop.main.add(timer, forMode: .common)
        glide = (timer, target)
    }

    private func apply(_ rect: NSRect) {
        isMovingItself = true
        super.setFrame(rect, display: true)
        isMovingItself = false
    }

    override func setFrame(_ rect: NSRect, display flag: Bool) {
        if isMovingItself { super.setFrame(rect, display: flag) }
    }

    override func setFrameOrigin(_ point: NSPoint) {
        if isMovingItself { super.setFrameOrigin(point) }
    }

    override func setFrameTopLeftPoint(_ point: NSPoint) {
        if isMovingItself { super.setFrameTopLeftPoint(point) }
    }
}
