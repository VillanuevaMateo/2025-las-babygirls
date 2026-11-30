"
Mercenary. Permanent card.
○ The ship that plays it hires another ship as a mercenary ally. The mercenary helps it in every battle (not the other way around).
○ A ship and its mercenary do not battle each other.
○ If the ship loses a battle, the ship and its mercenary lose a shield.
○ It can be accumulated, but two ships cannot have the same mercenary.
"
Class {
	#name : 'MercenaryCard',
	#superclass : 'PermanentCard',
	#instVars : [
		'owner',
		'mercenary'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'behavior' }
MercenaryCard >> applyTo: aGame playedBy: aPlayer on: aTarget [

	owner := aPlayer.
	mercenary := aTarget.
	super applyTo: aGame playedBy: aPlayer on: aTarget.
]

{ #category : 'accessing' }
MercenaryCard >> mercenariesOf: aPlayer [

	owner = aPlayer ifTrue: [ ^ { mercenary } ].
	^ #()
]

{ #category : 'validation' }
MercenaryCard >> validateTarget: aTarget playedBy: aPlayer in: aGame [

	(aGame isMercenary: aTarget) ifTrue: [
		Error signal: 'The ship is already a mercenary' ].
]
