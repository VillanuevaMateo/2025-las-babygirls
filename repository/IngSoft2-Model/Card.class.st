"
Cards that can be played by a player
"
Class {
	#name : 'Card',
	#superclass : 'Object',
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'behavior' }
Card >> applyTo: aGame playedBy: aPlayer [ 
	^ self
]

{ #category : 'behavior' }
Card >> applyTo: aGame playedBy: aPlayer on: aTarget [

	self applyTo: aGame playedBy: aPlayer
]

{ #category : 'validation' }
Card >> canBePlayedBy: aPlayer in: aGame [

	self subclassResponsibility.
]

{ #category : 'accessing' }
Card >> mercenariesOf: aPlayer [

	^ #()
]

{ #category : 'accessing' }
Card >> playedCard [

	^ self
]

{ #category : 'accessing' }
Card >> protectorsOf: aPlayer [

	^ #()
]

{ #category : 'testing' }
Card >> reverses: aSquare [

	^ false
]

{ #category : 'behavior' }
Card >> rollBonusFor: aPlayer [

	^ 0
]

{ #category : 'validation' }
Card >> validateTarget: aTarget playedBy: aPlayer in: aGame [

	^ self
]
