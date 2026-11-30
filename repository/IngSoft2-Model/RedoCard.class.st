"
Redo. It is neither instant nor permanent, its nature depends on the last played card.
○ Has the same effect as the last played card. The chosen ship or card can be another one.
○ If the last played card is a Redo, it uses the card that applied effect because of that Redo.
"
Class {
	#name : 'RedoCard',
	#superclass : 'Card',
	#instVars : [
		'redoneCard'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'behavior' }
RedoCard >> applyTo: aGame playedBy: aPlayer on: aTarget [

	redoneCard := aGame lastPlayedCard class new.
	redoneCard applyTo: aGame playedBy: aPlayer on: aTarget.
]

{ #category : 'validation' }
RedoCard >> canBePlayedBy: aPlayer in: aGame [

	aGame lastPlayedCard ifNil: [ ^ false ].
	^ aGame lastPlayedCard canBePlayedBy: aPlayer in: aGame
]

{ #category : 'accessing' }
RedoCard >> playedCard [

	^ redoneCard
]

{ #category : 'validation' }
RedoCard >> validateTarget: aTarget playedBy: aPlayer in: aGame [

	aGame lastPlayedCard validateTarget: aTarget playedBy: aPlayer in: aGame
]
