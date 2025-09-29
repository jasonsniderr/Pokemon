//
//  quiz.swift
//  pokemon.project
//
//  Created by Jason Snider on 9/29/25.
//
import Playgrounds
// Model Layer
// Generate a random pokemon
// List of the pokemon
// Validate answer
// Score / Total

// Properties:
// - List of pokemon
// - Score
// -

// Methods:
// - Generate a random pokemon from a list
// - Validate answers

struct Quiz {
    
    private(set) var question: String
    private(set) var score = 0
    private(set) var total = 0
    
    private let pokemon = ["Bulbasaur", "Charmander", "Squirtle", "Eevee", "Pikachu"]
    
    init() {
        question = pokemon.randomElement()!
    }
    
   mutating func next() {
        question = pokemon.randomElement()!
        // How to prevent repeats?
        
    }
    mutating func isValid(_ input: String) -> Bool {
       total += 1
        let isCorrect = question.lowercased() == input.lowercased()
        
        if isCorrect { score += 1}
            total += 1
        return isCorrect
    }
}

#Playground {
    var myQuiz = Quiz()
    
    let myGuess = "Charmander"
    
    let myResult = myQuiz.isValid(myGuess)
    
    print("You")
    
    myQuiz.next()
}
