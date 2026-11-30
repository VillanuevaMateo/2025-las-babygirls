"
Card square.
○ Gives a random card from the deck to the ship that lands on it.
"
Class {
	#name : 'CardSquare',
	#superclass : 'Square',
	#category : 'IngSoft2-Model-Squares',
	#package : 'IngSoft2-Model',
	#tag : 'Squares'
}

{ #category : 'behavior' }
CardSquare >> applyEffectTo: aPlayer in: aGame [
	aGame giveCardTo: aPlayer
]

{ #category : 'testing' }
CardSquare >> hasEffect [
	^ true
]
