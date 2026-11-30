"
Repeat. Instant card.
○ Applies again the last effect applied in the game to a chosen ship.
○ If the last square had no effect, or nobody rolled the dice, it has no effect.
"
Class {
	#name : 'RepeatCard',
	#superclass : 'InstantCard',
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'behavior' }
RepeatCard >> applyTo: aGame playedBy: aPlayer on: aTarget [

	aGame repeatLastEffectOn: aTarget.
]
