//
//  ChatMessage.swift
//  Human_AI
//
//  Created by Devang on 01/01/26.
//

import Foundation

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}
