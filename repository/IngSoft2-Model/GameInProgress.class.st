"
La partida se esta jugando: se pueden jugar turnos y todavia no hay ganador.
"
Class {
	#name : 'GameInProgress',
	#superclass : 'GameState',
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'testing' }
GameInProgress >> hasWinner [

	^ false
]

{ #category : 'play turn' }
GameInProgress >> playTurnWith: anAction in: aGame [

	aGame playNextTurnWith: anAction
]

{ #category : 'accessing' }
GameInProgress >> winner [

	Error signal: 'The game has no winner yet'
]
