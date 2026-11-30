"
Protector. Permanent card.
○ Designates a ship as protector of the ship that plays the card.
○ When the protected ship loses a battle, the protector loses the shield instead (the protected ship still goes back to the start).
○ If the protector runs out of shields, it goes back to the start and loses two turns. While it is penalized it does not protect.
"
Class {
	#name : 'ProtectorCard',
	#superclass : 'PermanentCard',
	#instVars : [
		'owner',
		'protector'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'behavior' }
ProtectorCard >> applyTo: aGame playedBy: aPlayer on: aTarget [

	owner := aPlayer.
	protector := aTarget.
	super applyTo: aGame playedBy: aPlayer on: aTarget.
]

{ #category : 'accessing' }
ProtectorCard >> protectorsOf: aPlayer [

	owner = aPlayer ifTrue: [ ^ { protector } ].
	^ #()
]
