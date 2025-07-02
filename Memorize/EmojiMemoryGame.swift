//
//  EmojiMemoryGame.swift
//  Memorize
//
//  Created by Tiago da Costa Silva on 30/06/25.
//

import SwiftUI

class EmojiMemoryGame: ObservableObject{
    private static let emojis = ["👻","🎃","🕷️","😈", "💀","🕸️","🧙","🙀","🦁", "😱","☠️","🍭"]
    private static func createMemoryGame() -> MemoryGame<String> {
        return MemoryGame(numberOfPairsOrCards: 16) { index in
            if emojis.indices.contains(index){
                return emojis[index]
            }else{
                return "⁉️"
            }
            
        }
    }
    @Published private var model = createMemoryGame()
        
    var cards: Array<MemoryGame<String>.Card> {
        return model.cards
    }
    
    // MARK: - Intents
    func shuffle(){
        model.shuffle()
    }
    
    func choose(_ card: MemoryGame<String>.Card){
        model.choose(card: card)
    }
}
