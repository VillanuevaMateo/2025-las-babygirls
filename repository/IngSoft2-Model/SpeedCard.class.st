"
Speed. Permanent card.
○ Increases by 1 the total roll of a chosen ship.
"
Class {
	#name : 'SpeedCard',
	#superclass : 'PermanentCard',
	#instVars : [
		'target'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'behavior' }
SpeedCard >> applyTo: aGame playedBy: aPlayer on: aTarget [

	target := aTarget.
	super applyTo: aGame playedBy: aPlayer on: aTarget.
]

{ #category : 'behavior' }
SpeedCard >> rollBonusFor: aPlayer [

	aPlayer = target ifTrue: [ ^ 1 ].
	^ 0
]
