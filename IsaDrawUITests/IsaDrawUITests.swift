import XCTest

@MainActor final class IsaDrawUITests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() async throws {
        continueAfterFailure = false
        XCUIDevice.shared.orientation = .portrait
        app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"]
        if !name.contains("testLanguageAndPaperLibrary") { app.launchArguments += ["-language", "en"] }
        app.launch()
    }

    private func tap(_ name: String) {
        let element = app.buttons[name].firstMatch
        XCTAssertTrue(element.exists || element.waitForExistence(timeout: 5), "Missing \(name)")
        element.tap()
    }

    private func picture(_ name: String) {
        let shot = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        shot.name = name
        shot.lifetime = .keepAlways
        add(shot)
    }

    private func stroke() {
        let surface = app.descendants(matching: .any)["drawingSurface"].firstMatch
        XCTAssertTrue(surface.waitForExistence(timeout: 4))
        let start = surface.coordinate(withNormalizedOffset: CGVector(dx: 0.26, dy: 0.3))
        let end = surface.coordinate(withNormalizedOffset: CGVector(dx: 0.65, dy: 0.6))
        start.press(forDuration: 0.15, thenDragTo: end)
        XCTAssertTrue(app.buttons["Undo"].wait(for: \.isEnabled, toEqual: true, timeout: 4))
    }

    func testLessonControlsAndResume() {
        picture("Home")
        tap("featured")
        tap("Replay step")
        stroke()
        tap("Next step")
        tap("Hide guide")
        picture("Guide hidden")
        tap("Show guide")
        tap("Previous step")
        tap("Next step")
        tap("On paper")
        XCTAssertFalse(app.buttons["Pencil"].exists)
        XCTAssertTrue(app.buttons["Jump to step 4"].exists)
        picture("Paper mode")
        tap("Draw here")
        tap("Undo")
        tap("Redo")
        tap("Save and go back")
        app.terminate()
        app.launch()
        tap("My art")
        let saved = app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'art-'")).firstMatch
        XCTAssertTrue(saved.waitForExistence(timeout: 5))
        saved.tap()
        XCTAssertTrue(app.staticTexts["Step 2 of 6"].waitForExistence(timeout: 5))
        for _ in 2..<6 { tap("Next step") }
        XCTAssertTrue(app.buttons["Finish"].waitForExistence(timeout: 3))
        picture("Lesson")
        tap("Finish")
        tap("Save to My art")
        XCTAssertTrue(saved.waitForExistence(timeout: 5))
    }

    // UIKit can report the new orientation while the step strip is still moving.
    // Wait for that control in its final column/row before synthesizing a tap.
    private func rotatePaper(landscape: Bool) async throws {
        XCUIDevice.shared.orientation = landscape ? .landscapeLeft : .portrait
        let step = app.buttons["Jump to step 3"].firstMatch
        var previous: CGRect?
        for _ in 0..<24 {
            try await Task.sleep(for: .milliseconds(250))
            guard step.exists, step.isHittable else { previous = nil; continue }
            let screen = app.frame, frame = step.frame
            let moved = landscape ? frame.minX > screen.midX : frame.minY > screen.midY
            if (screen.width > screen.height) == landscape, moved, frame == previous { return }
            previous = frame
        }
        XCTFail("The paper lesson did not settle after rotation")
    }

    func testCompleteOnPaperAndReopenFromGallery() async throws {
        tap("featured")
        tap("On paper")
        tap("Jump to step 6")
        XCTAssertTrue(app.buttons["Finish"].waitForExistence(timeout: 4))
        picture("Paper lesson")
        tap("Finish")
        tap("Save to My art")
        let saved = app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'art-'")).firstMatch
        XCTAssertTrue(saved.waitForExistence(timeout: 5))
        saved.tap()
        XCTAssertTrue(app.staticTexts["Step 6 of 6"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["On paper"].isSelected)
        let guide = app.descendants(matching: .any)["paperGuide"].firstMatch
        XCTAssertTrue(guide.waitForExistence(timeout: 3))
        guide.pinch(withScale: 2, velocity: 2)
        XCTAssertTrue(app.buttons["Zoom out"].wait(for: \.isEnabled, toEqual: true, timeout: 4))
        let scale = app.buttons["Fit drawing"].value as? String
        guide.swipeRight()
        try await rotatePaper(landscape: true)
        tap("Jump to step 3")
        XCTAssertTrue(app.staticTexts["Step 3 of 6"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.frame.width > app.frame.height)
        XCTAssertEqual(app.buttons["Fit drawing"].value as? String, scale)
        picture("Landscape")
        try await rotatePaper(landscape: false)
        tap("Save and go back")
    }

    func testColorAndUndo() {
        tap("Color in")
        picture("Coloring book")
        tap("Animals")
        tap("tile-dino")
        let page = app.descendants(matching: .any)["fillSurface"].firstMatch
        XCTAssertTrue(page.waitForExistence(timeout: 4))
        page.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.35)).tap()
        tap("Undo")
        tap("Redo")
        picture("Coloring")
        tap("Color example")
        tap("Back to coloring")
        tap("Crayon")
        stroke()
        tap("Eraser")
        tap("Save and go back")
        tap("My art")
        picture("Sketchbook")
    }

    func testNewIllustrationAndPalette() {
        tap("Color in")
        tap("tile-wave")
        let page = app.descendants(matching: .any)["fillSurface"].firstMatch
        XCTAssertTrue(page.waitForExistence(timeout: 5))
        func fill(_ color: Int, x: Double, y: Double) {
            tap("swatch-\(color)")
            page.coordinate(withNormalizedOffset: CGVector(dx: x / 320, dy: y / 320)).tap()
        }
        fill(0xFFAB54, x: 180, y: 58)
        fill(0xFF5837, x: 115, y: 100)
        fill(0x36DACF, x: 210, y: 196)
        fill(0x2744A2, x: 177, y: 265)
        fill(0x168AB9, x: 115, y: 245)
        XCTAssertTrue(app.buttons["Undo"].isEnabled)
        picture("Sunset Wave")
        tap("Save and go back")
    }

    func testNotebookPagesAndHistory() {
        tap("notebook")
        let page = app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH 'Page '")).firstMatch
        XCTAssertTrue(page.waitForExistence(timeout: 4))
        let first = page.label
        tap("Paper style")
        tap("Lined")
        tap("Pen")
        stroke()
        picture("Notebook")
        tap("New page")
        XCTAssertNotEqual(page.label, first)
        let second = page.label
        XCTAssertTrue(app.buttons["Pen"].isSelected)
        XCTAssertFalse(app.buttons["Undo"].isEnabled)
        tap("Paper style")
        tap("Squared")
        stroke()
        tap("Previous page")
        XCTAssertTrue(app.staticTexts[first].waitForExistence(timeout: 4))
        XCTAssertFalse(app.buttons["Undo"].isEnabled)
        tap("Next page")
        tap("Save and go back")
        app.terminate()
        app.launch()
        tap("notebook")
        XCTAssertTrue(app.staticTexts[second].waitForExistence(timeout: 4))
        picture("Notebook reopened")
        tap("Save and go back")
    }

    func testLanguageAndPaperLibrary() {
        tap("language")
        tap("Italiano")
        XCTAssertTrue(app.buttons["Disegno libero"].waitForExistence(timeout: 5))
        picture("Italian home")
        app.terminate()
        app.launch()
        XCTAssertTrue(app.buttons["Disegno libero"].waitForExistence(timeout: 5))
        tap("paperLibrary")
        XCTAssertTrue(app.buttons["Su carta"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["Su carta"].isSelected)
        picture("Italian library")
        let search = app.textFields["designSearch"]
        search.tap()
        search.typeText("van gogh notte\n")
        tap("tile-masters-starry-night")
        XCTAssertTrue(app.staticTexts["Passo 1 di 5"].waitForExistence(timeout: 4))
        XCTAssertTrue(app.staticTexts["Disegna uno spicchio di luna in un cerchio e spargi le stelle."].exists)
        tap("Ingrandisci")
        let fit = app.buttons["Mostra tutto il disegno"]
        let zoom = fit.value as? String
        XCTAssertTrue(zoom?.contains("200") == true, "Zoom: \(String(describing: zoom))")
        tap("Passo successivo")
        XCTAssertTrue(app.staticTexts["Avvolgi un lungo nastro di vento a spirale."].exists)
        XCTAssertEqual(fit.value as? String, zoom)
        tap("Vai al passo 5")
        XCTAssertEqual(fit.value as? String, zoom)
        picture("Italian zoom")
        fit.tap()
        XCTAssertFalse(app.buttons["Riduci"].isEnabled)
        picture("Italian lesson")
        tap("Passo precedente")
        tap("Salva e torna indietro")
        tap("Home")
        tap("language")
        tap("English")
        XCTAssertTrue(app.buttons["Free draw"].waitForExistence(timeout: 5))
        tap("My art")
        let saved = app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'art-'")).firstMatch
        XCTAssertTrue(saved.waitForExistence(timeout: 5))
        saved.tap()
        XCTAssertTrue(app.staticTexts["Step 4 of 5"].waitForExistence(timeout: 5))
        tap("Save and go back")
        tap("Home")
        tap("language")
        tap("System")
        app.terminate()
        app.launchArguments = ["-AppleLanguages", "(it-IT,en)", "-AppleLocale", "it_IT"]
        app.launch()
        XCTAssertTrue(app.buttons["Disegno libero"].waitForExistence(timeout: 5))
        tap("language")
        picture("Italian menu")
        tap("English")
        XCTAssertTrue(app.buttons["Free draw"].waitForExistence(timeout: 5))
        tap("language")
        tap("System")
        XCTAssertTrue(app.buttons["Disegno libero"].waitForExistence(timeout: 5))
    }

    func testFreeDraw() {
        tap("Free draw")
        tap("Pen")
        stroke()
        tap("Marker")
        picture("Free draw")
        tap("Undo")
        tap("Redo")
        tap("Save and go back")
    }
}
