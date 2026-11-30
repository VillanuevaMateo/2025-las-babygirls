"
Cancellation. Instant card.
○ Removes a chosen active permanent card from the game.
○ It cannot be played if there are no permanent cards in effect.
"
Class {
	#name : 'CancellationCard',
	#superclass : 'InstantCard',
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'behavior' }
CancellationCard >> applyTo: aGame playedBy: aPlayer on: aCard [

	aGame deactivate: aCard.
]

{ #category : 'validation' }
CancellationCard >> canBePlayedBy: aPlayer in: aGame [

	^ (super canBePlayedBy: aPlayer in: aGame)
		and: [ aGame activeCards notEmpty ]
]
