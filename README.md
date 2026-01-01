---

# 📱 On-Device AI Customer Support Chat (iOS)

An **on-device AI-powered customer support chatbot** built using **SwiftUI**, **Core ML**, and **MVVM architecture**.
The app works **fully offline**, prioritizes **user privacy**, and provides instant support using **intent-based natural language understanding**.

---

## ✨ Features

* 🤖 **On-device AI (No Internet Required)**
* 🧠 **Intent-based Natural Language Understanding**
* 🧩 **MVVM Architecture**
* ⚡ Fast and privacy-first responses
* 📱 Built entirely with **SwiftUI**
* 🔐 No user data leaves the device

---

## 📸 Screenshot

### Chat Screen
<img width="965" height="774" alt="Screenshot 2026-01-01 at 11 36 46 PM" src="https://github.com/user-attachments/assets/3140a826-31f4-4876-af04-78499b9228cd" />




## 🧠 How the AI Works (Beginner Friendly)

This app does **NOT** use ChatGPT or any cloud AI.

Instead, it uses:

* **Create ML** (macOS) → to train the model
* **Core ML** (iOS) → to run the model on device

### AI Flow

```
User Input (Text)
      ↓
Core ML Text Classifier
      ↓
Predicted Intent
      ↓
Mapped Support Response
```

### Example

| User Input             | Predicted Intent | Response                                  |
| ---------------------- | ---------------- | ----------------------------------------- |
| "I forgot my password" | `reset_password` | Go to Settings → Account → Reset Password |

---

## 🧠 Supported Intents

* `reset_password`
* `order_status`
* `refund_policy`
* `app_crash`
* `contact_support`

Each intent is trained using multiple real-world example sentences.

---

## 🏗 Architecture (MVVM)

```
├── Models
│   └── ChatMessage.swift
│
├── ViewModels
│   └── ChatViewModel.swift
│
├── Views
│   └── ContentView.swift
│
└── ML
    └── SupportIntentClassifier.mlmodel
```

### Why MVVM?

* Separation of concerns
* Testable business logic
* Clean SwiftUI views
* Scalable architecture

---

## 🛠 Technologies Used

* **Swift**
* **SwiftUI**
* **Combine**
* **Core ML**
* **Create ML**
* **Xcode**

---

## 🚀 Model Training (macOS Only)

The AI model is trained using **Create ML** on macOS.

### Training Steps

1. Prepare CSV dataset (`SupportData.csv`)
2. Train model using `MLTextClassifier`
3. Export `.mlmodel`
4. Add model to iOS project

Training is done **once** and the model is reused in the app.

---

## 🔐 Privacy & Performance

* ✅ All AI inference happens **on-device**
* ✅ No API keys
* ✅ No network calls
* ✅ Extremely fast responses
* ✅ Ideal for offline use cases

---

## ⚠️ Limitations

* Intent-based (not open-ended conversation)
* Requires retraining to add new intents
* No learning happens on user device

These are **intentional design choices** to ensure speed, privacy, and reliability.

---

## 🔮 Future Improvements

* Confidence-based fallback responses
* Chat history persistence
* FAQ semantic similarity matching
* Hybrid AI (offline + online)
* Multi-language support
* Human support escalation

---

## 🧪 How to Run the Project

1. Clone the repository
2. Open in Xcode
3. Ensure `.mlmodel` is added to target
4. Run on iOS Simulator or device

---

## 🧑‍💻 Author

**Devang Parmar**
iOS Developer | Swift | SwiftUI | Core ML

---

## 🏁 Why This Project Matters

This project demonstrates:

* Practical use of **on-device AI**
* Clean **MVVM architecture**
* Real-world **customer support use case**
* Strong understanding of **Core ML lifecycle**

---

### ⭐ If you like this project, feel free to star the repository!

---
