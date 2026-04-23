# Graph Report - c:/projects/ecoquest  (2026-04-22)

## Corpus Check
- Corpus is ~20,412 words - fits in a single context window. You may not need a graph.

## Summary
- 232 nodes · 241 edges · 40 communities detected
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 16 edges (avg confidence: 0.81)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- [[_COMMUNITY_Action Logging Screen|Action Logging Screen]]
- [[_COMMUNITY_Dashboard & Navigation Hub|Dashboard & Navigation Hub]]
- [[_COMMUNITY_Windows Win32 Window|Windows Win32 Window]]
- [[_COMMUNITY_AI Insights Screen|AI Insights Screen]]
- [[_COMMUNITY_EcoBot Chat Screen|EcoBot Chat Screen]]
- [[_COMMUNITY_Login & Auth Screen|Login & Auth Screen]]
- [[_COMMUNITY_Linux Runner & Entry|Linux Runner & Entry]]
- [[_COMMUNITY_App Entry Point|App Entry Point]]
- [[_COMMUNITY_macOS App Delegate|macOS App Delegate]]
- [[_COMMUNITY_Windows Runner Utils|Windows Runner Utils]]
- [[_COMMUNITY_macOS Plugin Registrant|macOS Plugin Registrant]]
- [[_COMMUNITY_AndroidiOS Plugin Registrant|Android/iOS Plugin Registrant]]
- [[_COMMUNITY_Platform Unit Tests|Platform Unit Tests]]
- [[_COMMUNITY_Windows Flutter Window|Windows Flutter Window]]
- [[_COMMUNITY_iOS LLDB Debug Helper|iOS LLDB Debug Helper]]
- [[_COMMUNITY_Node.js Backend Server|Node.js Backend Server]]
- [[_COMMUNITY_User Auth & JWT|User Auth & JWT]]
- [[_COMMUNITY_AI Route (GroqOpenAI)|AI Route (Groq/OpenAI)]]
- [[_COMMUNITY_Eco Action Routes|Eco Action Routes]]
- [[_COMMUNITY_MongoDB Models|MongoDB Models]]
- [[_COMMUNITY_Signup Screen|Signup Screen]]
- [[_COMMUNITY_Flutter HTTP Client|Flutter HTTP Client]]
- [[_COMMUNITY_Cross-Platform Branding|Cross-Platform Branding]]
- [[_COMMUNITY_Web PWA Shell|Web PWA Shell]]
- [[_COMMUNITY_Shared Preferences|Shared Preferences]]
- [[_COMMUNITY_Flutter Material Theme|Flutter Material Theme]]
- [[_COMMUNITY_iOS Runner Setup|iOS Runner Setup]]
- [[_COMMUNITY_Android Gradle Build|Android Gradle Build]]
- [[_COMMUNITY_Dart Test Suite|Dart Test Suite]]
- [[_COMMUNITY_CMake Linux Build|CMake Linux Build]]
- [[_COMMUNITY_CMake Windows Build|CMake Windows Build]]
- [[_COMMUNITY_macOS Swift Runner|macOS Swift Runner]]
- [[_COMMUNITY_App Constants|App Constants]]
- [[_COMMUNITY_Chat Typing Indicator|Chat Typing Indicator]]
- [[_COMMUNITY_Dot Indicator Animation|Dot Indicator Animation]]
- [[_COMMUNITY_Dashboard Nudge Card|Dashboard Nudge Card]]
- [[_COMMUNITY_Score & Level System|Score & Level System]]
- [[_COMMUNITY_Badge Unlock Flow|Badge Unlock Flow]]
- [[_COMMUNITY_API Error Handling|API Error Handling]]
- [[_COMMUNITY_Mongoose Middleware|Mongoose Middleware]]

## God Nodes (most connected - your core abstractions)
1. `AppDelegate` - 8 edges
2. `package:flutter/material.dart` - 8 edges
3. `Create()` - 7 edges
4. `dart:convert` - 6 edges
5. `package:http/http.dart` - 6 edges
6. `package:shared_preferences/shared_preferences.dart` - 6 edges
7. `../constants.dart` - 6 edges
8. `Destroy()` - 6 edges
9. `OnCreate()` - 5 edges
10. `wWinMain()` - 5 edges

## Surprising Connections (you probably didn't know these)
- `Android App Icon (Branding)` --semantically_similar_to--> `iOS App Icon Set (Branding)`  [INFERRED] [semantically similar]
  android/app/src/main/res/mipmap-hdpi/ic_launcher.png → ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png
- `iOS App Icon Set (Branding)` --semantically_similar_to--> `macOS App Icon Set (Branding)`  [INFERRED] [semantically similar]
  ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png → macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_1024.png
- `OnCreate()` --calls--> `RegisterPlugins()`  [INFERRED]
  windows\runner\flutter_window.cpp → windows\flutter\generated_plugin_registrant.cc
- `OnCreate()` --calls--> `Show()`  [INFERRED]
  windows\runner\flutter_window.cpp → windows\runner\win32_window.cpp
- `wWinMain()` --calls--> `CreateAndAttachConsole()`  [INFERRED]
  windows\runner\main.cpp → windows\runner\utils.cpp

## Hyperedges (group relationships)
- **Cross-Platform App Branding Assets** — android_icon_branding, ios_icon_branding, macos_icon_branding, web_favicon, web_pwa_icons [INFERRED 0.90]

## Communities

### Community 0 - "Action Logging Screen"
Cohesion: 0.08
Nodes (25): ../constants.dart, dart:convert, AddActionScreen, _AddActionScreenState, build, Color, GestureDetector, Padding (+17 more)

### Community 1 - "Dashboard & Navigation Hub"
Cohesion: 0.08
Nodes (24): add_action_screen.dart, chat_screen.dart, insights_screen.dart, _aiFeatureCard, build, _buildContent, _buildError, _buildNudgeCard (+16 more)

### Community 2 - "Windows Win32 Window"
Cohesion: 0.15
Nodes (19): OnCreate(), RegisterPlugins(), Create(), Destroy(), EnableFullDpiSupportIfAvailable(), GetClientArea(), GetThisFromHandle(), GetWindowClass() (+11 more)

### Community 3 - "AI Insights Screen"
Cohesion: 0.11
Nodes (17): build, _buildError, _buildInsights, _buildLoading, Center, Color, Container, initState (+9 more)

### Community 4 - "EcoBot Chat Screen"
Cohesion: 0.12
Nodes (16): build, _buildMessageBubble, _buildTypingIndicator, ChatMessage, ChatScreen, _ChatScreenState, Column, dispose (+8 more)

### Community 5 - "Login & Auth Screen"
Cohesion: 0.12
Nodes (15): dashboard_screen.dart, Align, build, _buildInput, _buildLabel, dispose, LoginScreen, _LoginScreenState (+7 more)

### Community 6 - "Linux Runner & Entry"
Cohesion: 0.13
Nodes (6): fl_register_plugins(), dispose, main(), my_application_activate(), my_application_dispose(), my_application_new()

### Community 7 - "App Entry Point"
Cohesion: 0.15
Nodes (11): build, EcoQuestApp, main, MaterialApp, SystemUiOverlayStyle, package:ecoquest/main.dart, package:flutter/material.dart, package:flutter/services.dart (+3 more)

### Community 8 - "macOS App Delegate"
Cohesion: 0.22
Nodes (3): AppDelegate, FlutterAppDelegate, FlutterImplicitEngineDelegate

### Community 9 - "Windows Runner Utils"
Cohesion: 0.38
Nodes (5): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16(), SetQuitOnClose()

### Community 10 - "macOS Plugin Registrant"
Cohesion: 0.33
Nodes (3): RegisterGeneratedPlugins(), MainFlutterWindow, NSWindow

### Community 11 - "Android/iOS Plugin Registrant"
Cohesion: 0.4
Nodes (2): GeneratedPluginRegistrant, -registerWithRegistry

### Community 12 - "Platform Unit Tests"
Cohesion: 0.4
Nodes (2): RunnerTests, XCTestCase

### Community 13 - "Windows Flutter Window"
Cohesion: 0.4
Nodes (1): FlutterWindow()

### Community 14 - "iOS LLDB Debug Helper"
Cohesion: 0.5
Nodes (2): handle_new_rx_page(), Intercept NOTIFY_DEBUGGER_ABOUT_RX_PAGES and touch the pages.

### Community 15 - "Node.js Backend Server"
Cohesion: 0.67
Nodes (0): 

### Community 16 - "User Auth & JWT"
Cohesion: 0.67
Nodes (2): FlutterSceneDelegate, SceneDelegate

### Community 17 - "AI Route (Groq/OpenAI)"
Cohesion: 0.67
Nodes (3): Linux CMake Build Config, EcoQuest Flutter Project, Windows CMake Build Config

### Community 18 - "Eco Action Routes"
Cohesion: 0.67
Nodes (3): Android App Icon (Branding), iOS App Icon Set (Branding), macOS App Icon Set (Branding)

### Community 19 - "MongoDB Models"
Cohesion: 0.67
Nodes (3): Web Favicon, PWA Web Shell, PWA Maskable Icons

### Community 20 - "Signup Screen"
Cohesion: 1.0
Nodes (1): MainActivity

### Community 21 - "Flutter HTTP Client"
Cohesion: 1.0
Nodes (0): 

### Community 22 - "Cross-Platform Branding"
Cohesion: 1.0
Nodes (0): 

### Community 23 - "Web PWA Shell"
Cohesion: 1.0
Nodes (0): 

### Community 24 - "Shared Preferences"
Cohesion: 1.0
Nodes (0): 

### Community 25 - "Flutter Material Theme"
Cohesion: 1.0
Nodes (0): 

### Community 26 - "iOS Runner Setup"
Cohesion: 1.0
Nodes (0): 

### Community 27 - "Android Gradle Build"
Cohesion: 1.0
Nodes (0): 

### Community 28 - "Dart Test Suite"
Cohesion: 1.0
Nodes (0): 

### Community 29 - "CMake Linux Build"
Cohesion: 1.0
Nodes (0): 

### Community 30 - "CMake Windows Build"
Cohesion: 1.0
Nodes (0): 

### Community 31 - "macOS Swift Runner"
Cohesion: 1.0
Nodes (0): 

### Community 32 - "App Constants"
Cohesion: 1.0
Nodes (0): 

### Community 33 - "Chat Typing Indicator"
Cohesion: 1.0
Nodes (0): 

### Community 34 - "Dot Indicator Animation"
Cohesion: 1.0
Nodes (0): 

### Community 35 - "Dashboard Nudge Card"
Cohesion: 1.0
Nodes (0): 

### Community 36 - "Score & Level System"
Cohesion: 1.0
Nodes (0): 

### Community 37 - "Badge Unlock Flow"
Cohesion: 1.0
Nodes (0): 

### Community 38 - "API Error Handling"
Cohesion: 1.0
Nodes (0): 

### Community 39 - "Mongoose Middleware"
Cohesion: 1.0
Nodes (1): iOS Launch/Splash Image

## Knowledge Gaps
- **112 isolated node(s):** `MainActivity`, `Intercept NOTIFY_DEBUGGER_ABOUT_RX_PAGES and touch the pages.`, `-registerWithRegistry`, `EcoQuestApp`, `main` (+107 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **Thin community `Signup Screen`** (2 nodes): `MainActivity.kt`, `MainActivity`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Flutter HTTP Client`** (2 nodes): `askAI()`, `ai.js`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Cross-Platform Branding`** (1 nodes): `build.gradle.kts`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Web PWA Shell`** (1 nodes): `settings.gradle.kts`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Shared Preferences`** (1 nodes): `build.gradle.kts`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Flutter Material Theme`** (1 nodes): `server.js`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `iOS Runner Setup`** (1 nodes): `auth.js`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Android Gradle Build`** (1 nodes): `Action.js`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Dart Test Suite`** (1 nodes): `User.js`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `CMake Linux Build`** (1 nodes): `auth.js`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `CMake Windows Build`** (1 nodes): `GeneratedPluginRegistrant.h`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `macOS Swift Runner`** (1 nodes): `Runner-Bridging-Header.h`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `App Constants`** (1 nodes): `constants.dart`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Chat Typing Indicator`** (1 nodes): `generated_plugin_registrant.h`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Dot Indicator Animation`** (1 nodes): `my_application.h`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Dashboard Nudge Card`** (1 nodes): `generated_plugin_registrant.h`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Score & Level System`** (1 nodes): `resource.h`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Badge Unlock Flow`** (1 nodes): `utils.h`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `API Error Handling`** (1 nodes): `win32_window.h`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Mongoose Middleware`** (1 nodes): `iOS Launch/Splash Image`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `package:flutter/material.dart` connect `App Entry Point` to `Action Logging Screen`, `Dashboard & Navigation Hub`, `AI Insights Screen`, `EcoBot Chat Screen`, `Login & Auth Screen`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Why does `dispose` connect `Linux Runner & Entry` to `Action Logging Screen`?**
  _High betweenness centrality (0.061) - this node is a cross-community bridge._
- **What connects `MainActivity`, `Intercept NOTIFY_DEBUGGER_ABOUT_RX_PAGES and touch the pages.`, `-registerWithRegistry` to the rest of the system?**
  _112 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Action Logging Screen` be split into smaller, more focused modules?**
  _Cohesion score 0.08 - nodes in this community are weakly interconnected._
- **Should `Dashboard & Navigation Hub` be split into smaller, more focused modules?**
  _Cohesion score 0.08 - nodes in this community are weakly interconnected._
- **Should `AI Insights Screen` be split into smaller, more focused modules?**
  _Cohesion score 0.11 - nodes in this community are weakly interconnected._
- **Should `EcoBot Chat Screen` be split into smaller, more focused modules?**
  _Cohesion score 0.12 - nodes in this community are weakly interconnected._