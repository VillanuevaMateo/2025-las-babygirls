"
This deck is mocked, it gives the cards in a certain sequence. Test purposes.
"
Class {
	#name : 'MockedDeck',
	#superclass : 'Deck',
	#instVars : [
		'sequence',
		'nextCard'
	],
	#category : 'IngSoft2-Tests-Mocks',
	#package : 'IngSoft2-Tests',
	#tag : 'Mocks'
}

{ #category : 'initialize' }
MockedDeck class >> withSequence: aSequence [
	^ self new initializeWithSequence: aSequence
]

{ #category : 'behavior' }
MockedDeck >> draw [

	| card |

	card := sequence at: nextCard + 1.

	nextCard := nextCard + 1.
	nextCard = sequence size ifTrue: [
		nextCard := 0
	].

	^ card
]

{ #category : 'initialization' }
MockedDeck >> initializeWithSequence: aSequence [

sequence := aSequence.
nextCard := 0.
]
