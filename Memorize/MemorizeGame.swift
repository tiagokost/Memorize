//
//  MemorizeGame.swift
//  Memorize
//
//  Created by Tiago da Costa Silva on 30/06/25.
//

import Foundation

struct MemoryGame<CardContent> {
    var cards: Array<Card>
    
    func choose(card: Card){
        
    }
    
    struct Card{
        var isFaceUp: Bool
        var isMatched: Bool
        var content: CardContent
    }
    
}
