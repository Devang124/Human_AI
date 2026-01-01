//
//  ContentView.swift
//  Human_AI
//
//  Created by Devang on 01/01/26.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = ChatViewModel()

    var body: some View {
        VStack {
            List(viewModel.messages) { message in
                HStack {
                    if message.isUser {
                        Spacer()
                        Text(message.text)
                            .padding()
                            .background(Color.blue.opacity(0.2))
                            .cornerRadius(8)
                    } else {
                        Text(message.text)
                            .padding()
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(8)
                        Spacer()
                    }
                }
            }

            HStack {
                TextField("Ask for help...", text: $viewModel.inputText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                Button("Send") {
                    viewModel.sendMessage()
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
