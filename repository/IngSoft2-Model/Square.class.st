"
He knows which players are in this box
"
Class {
	#name : 'Square',
	#superclass : 'Object',
	#instVars : [
		'players',
		'state'
	],
	#category : 'IngSoft2-Model-Board',
	#package : 'IngSoft2-Model',
	#tag : 'Board'
}

{ #category : 'adding' }
Square >> addPlayer: aPlayer [

	players add: aPlayer.
]

{ #category : 'getter' }
Square >> amountOfPlayersInSquare [

	^ players size
]

{ #category : 'behavior' }
Square >> applyEffectTo: aPlayer in: aBoard [
	^nil.
]

{ #category : 'behavior' }
Square >> applyReversedEffectTo: aPlayer in: aGame [
	^ self applyEffectTo: aPlayer in: aGame
]

{ #category : 'states' }
Square >> changeStateTo: aState [
	state := aState
]

{ #category : 'testing' }
Square >> hasEffect [
	^ false
]

{ #category : 'getter' }
Square >> hasPlayer: aPlayer [

	^ players includes: aPlayer
]

{ #category : 'initialization' }
Square >> initialize [

	super initialize.
	
	players := OrderedCollection new.
	state := NormalSquareState new.
]

{ #category : 'getter' }
Square >> players [
	^ players copy
]

{ #category : 'removing' }
Square >> removePlayer: aPlayer [

	(players includes: aPlayer)
		ifFalse: [ self error: 'Player not in square' ].
		

	players remove: aPlayer.
]

{ #category : 'behavior' }
Square >> resolveEffectFor: aPlayer in: aGame [
	state apply: self to: aPlayer in: aGame
]

{ #category : 'states' }
Square >> restore [
	self changeStateTo: NormalSquareState new
]

{ #category : 'states' }
Square >> reverse [
	self changeStateTo: ReversedSquareState new
]

{ #category : 'accessing' }
Square >> state [
	^ state
]
