"
Mazo infinito de cartas. Genera cartas al azar con distribucion uniforme entre sus tipos de carta.
"
Class {
	#name : 'Deck',
	#superclass : 'Object',
	#instVars : [
		'cardTypes'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'instance creation' }
Deck class >> standard [

	^ self withCardTypes: {
		SpeedCard.
		MercenaryCard.
		AccelerationCard.
		CancellationCard.
		RedoCard.
		RepeatCard.
		ReversalCard.
		ProtectorCard
	}
]

{ #category : 'instance creation' }
Deck class >> withCardTypes: aCollection [

	aCollection isEmpty ifTrue: [
		Error signal: 'The deck must have at least one card type' ].
	^ self new initializeWithCardTypes: aCollection.
]

{ #category : 'behavior' }
Deck >> draw [

	^ cardTypes atRandom new
]

{ #category : 'initialization' }
Deck >> initializeWithCardTypes: aCollection [

	cardTypes := aCollection.
]
