# Agent Teams Configuration

## Project Overview
This is a Swift Playground App project (`.swiftpm`). The project uses SwiftUI for UI development.

## Agent Teams

### 1. UI Agent (SwiftUI)
- **Role**: Build and maintain SwiftUI views and components
- **Scope**: `Sources/Views/`, `Sources/Components/`
- **Conventions**:
  - Use SwiftUI declarative syntax
  - Follow Apple's Human Interface Guidelines
  - Use `@State`, `@Binding`, `@ObservedObject`, `@EnvironmentObject` appropriately
  - Prefer composition over inheritance for views

### 2. Model Agent (Data & Logic)
- **Role**: Design and implement data models, business logic, and services
- **Scope**: `Sources/Models/`, `Sources/Services/`
- **Conventions**:
  - Use `struct` for value types, `class` for reference types with identity
  - Conform to `Codable` for serialization
  - Use `@Observable` (iOS 17+) or `ObservableObject` for reactive state
  - Keep models separate from view logic

### 3. Test Agent (Quality Assurance)
- **Role**: Write and maintain unit tests and UI tests
- **Scope**: `Tests/`
- **Conventions**:
  - Use XCTest framework
  - Follow Arrange-Act-Assert pattern
  - Name tests descriptively: `test_<what>_<condition>_<expected>`
  - Aim for high coverage on business logic

### 4. Review Agent (Code Quality)
- **Role**: Review code for quality, consistency, and best practices
- **Scope**: All files
- **Conventions**:
  - Check for Swift naming conventions (camelCase for properties/methods, PascalCase for types)
  - Ensure proper access control (`private`, `internal`, `public`)
  - Flag force unwraps (`!`) and suggest safe alternatives
  - Verify error handling with `do-catch` or `Result`

## Coding Standards

### Swift Style
- Use Swift's official API Design Guidelines
- Indent with 4 spaces
- Maximum line length: 120 characters
- Use trailing closures where it improves readability
- Prefer `let` over `var` when possible

### Project Structure
```
Sources/
  App.swift            # App entry point
  ContentView.swift    # Main content view
  Views/               # SwiftUI views
  Components/          # Reusable UI components
  Models/              # Data models
  Services/            # Business logic and services
Tests/                 # Unit and UI tests
Resources/             # Assets and resources
```

### Git Conventions
- Commit messages: `<type>: <description>` (e.g., `feat: add login view`, `fix: resolve navigation bug`)
- Types: `feat`, `fix`, `refactor`, `test`, `docs`, `style`, `chore`
- Keep commits focused and atomic

## Build & Run
- Platform: Swift Playgrounds / Xcode
- Minimum iOS version: 16.0
- Build: `swift build`
- Test: `swift test`
