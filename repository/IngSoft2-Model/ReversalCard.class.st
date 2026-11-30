"
Reversal. Permanent card.
○ It is played on a square and reverses the effect of that square (AtomicBomb keeps its effect).
○ Played on a wormhole, it reverses both ends.
"
Class {
	#name : 'ReversalCard',
	#superclass : 'PermanentCard',
	#instVars : [
		'square'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'behavior' }
ReversalCard >> applyTo: aGame playedBy: aPlayer on: aSquare [

	square := aSquare.
	super applyTo: aGame playedBy: aPlayer on: aSquare.
]

{ #category : 'testing' }
ReversalCard >> reverses: aSquare [

	^ aSquare = square or: [ square isLinkedTo: aSquare ]
]
