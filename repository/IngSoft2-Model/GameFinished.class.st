"
La partida termino: conoce a la nave ganadora y ya no se juegan turnos.
"
Class {
	#name : 'GameFinished',
	#superclass : 'GameState',
	#instVars : [
		'winner'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'instance creation' }
GameFinished class >> withWinner: aPlayer [

	^ self new initializeWithWinner: aPlayer
]

{ #category : 'testing' }
GameFinished >> hasWinner [

	^ true
]

{ #category : 'initialization' }
GameFinished >> initializeWithWinner: aPlayer [

	winner := aPlayer.
]

{ #category : 'play turn' }
GameFinished >> playTurnWith: anAction in: aGame [

	^ self
]

{ #category : 'accessing' }
GameFinished >> winner [

	^ winner
]
