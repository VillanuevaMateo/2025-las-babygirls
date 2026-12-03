"
Estado de la partida: en curso o terminada (State). Decide si se puede jugar un turno y quien gano.
"
Class {
	#name : 'GameState',
	#superclass : 'Object',
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'testing' }
GameState >> hasWinner [

	self subclassResponsibility
]

{ #category : 'play turn' }
GameState >> playTurnWith: anAction in: aGame [

	self subclassResponsibility
]

{ #category : 'accessing' }
GameState >> winner [

	self subclassResponsibility
]
