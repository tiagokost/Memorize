//
//  MemorizeApp.swift
//  Memorize
//
//  Created by Tiago da Costa Silva on 24/06/25.
//

import SwiftUI

@main
struct MemorizeApp: App {
    @StateObject var game = EmojiMemoryGame()
    var body: some Scene {
        WindowGroup {
            EmojiMemoryGameView(viewModel: game)
        }
    }
}
