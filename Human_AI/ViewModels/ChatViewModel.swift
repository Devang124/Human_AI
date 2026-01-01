//
//  ChatViewModel.swift
//  Human_AI
//
//  Created by Devang on 01/01/26.
//

import Foundation
import Combine

final class ChatViewModel: ObservableObject {

    // MARK: - Published UI State
    @Published var messages: [ChatMessage] = []
    @Published var inputText: String = ""

    // MARK: - AI Model
    private let model = SupportIntentClassifier()

    // MARK: - Public Actions
    func sendMessage() {
        let userText = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !userText.isEmpty else { return }

        // User message
        messages.append(ChatMessage(text: userText, isUser: true))
        inputText = ""

        // AI prediction
        if let prediction = try? model.prediction(text: userText) {
            let reply = response(for: prediction.label)
            messages.append(ChatMessage(text: reply, isUser: false))
        } else {
            messages.append(
                ChatMessage(
                    text: "Sorry, I couldn’t understand your question.",
                    isUser: false
                )
            )
        }
    }

    // MARK: - Intent Mapping
    private func response(for intent: String) -> String {
        switch intent {
        case "reset_password":
            return "Go to Settings → Account → Reset Password"
        case "order_status":
            return "Check your order status in the Orders section"
        case "refund_policy":
            return "Refunds are processed within 5–7 business days"
        case "app_crash":
            return "Please restart the app or reinstall it"
        case "contact_support":
            return "You can email us at support@example.com"
        default:
            return "Sorry, I couldn’t understand your question."
        }
    }
}
