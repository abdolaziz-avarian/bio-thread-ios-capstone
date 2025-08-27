# BioThread – iOS Health Tracking Capstone Project

BioThread is an iOS health monitoring app that I built as my final-year **capstone project**. Developed with Swift and SwiftUI, it connects to a custom smart wearable device (smart shirt) to display real-time biometric data and health metrics in a user-friendly interface. The app integrates with Firebase for live data synchronization and uses Face ID authentication for secure access.

A key feature of BioThread is its dual chat system. The app includes an **AI Health Assistant** chat (powered by a cloud-based AI model) that provides wellness insights, and a **Doctor Chat** module that simulates consultations with a healthcare professional. The app also supports multiple languages, making it accessible to more users.

## Features
- **Real-Time Health Monitoring** – live display of biometric data (heart rate, SpO₂, blood pressure, etc.) streamed from a wearable device and stored in Firebase.
- **AI Health Assistant** – an integrated AI chatbot that interprets health data and provides personalized feedback or general wellness tips.
- **Doctor Chat Module** – chat interface that simulates a conversation with a doctor, offering structured medical-style responses.
- **Face ID Security** – biometric login to keep sensitive data private.
- **Firebase Integration** – real-time sync of wearable sensor data and user information.
- **Localization** – support for multiple languages with `.lproj` files.
- **Modern UI** – built with SwiftUI, responsive design, and full Dark/Light mode support.

## Tech Stack
- **Swift / SwiftUI** – app development and UI
- **Xcode 15+**, targeting **iOS 16+**
- **Firebase** – realtime database, authentication, cloud sync
- **AWS (Bedrock + Lambda)** – backend AI chat service
- **LocalAuthentication** – Face ID / Touch ID
- **HealthKit** – optional integration for Apple Health data
- **Swift Package Manager** – dependency management

## How to Run
1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/bio-thread.git
   ```
2. Open the project in **Xcode** (`Bio Thread.xcodeproj`).
3. Install Swift package dependencies if prompted.
4. Add your own `GoogleService-Info.plist` file (Firebase config). This file is not included for security reasons.
5. Build and run on an iOS device or simulator.

## Notes
- The `GoogleService-Info.plist` file is **not included** in this repository. You must add your own from the Firebase Console.
- This project was developed as part of my **senior capstone**, combining mobile development, IoT hardware integration, and AI services.

## Lessons Learned
Through this project, I improved my skills in:
- Building scalable iOS apps with **SwiftUI and Combine**
- Integrating **Firebase** for real-time cloud data
- Using **biometric authentication** for user security
- Connecting **IoT wearable devices** to mobile apps
- Implementing **AI-driven features** with AWS Bedrock
- Supporting **multilingual apps** for accessibility

---
*This project demonstrates my ability to combine modern iOS development with cloud services, AI, and IoT devices in a real-world healthcare context.*
