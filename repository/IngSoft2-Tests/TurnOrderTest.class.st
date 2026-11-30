Class {
	#name : 'TurnOrderTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests-Board-Tests',
	#package : 'IngSoft2-Tests',
	#tag : 'Board-Tests'
}

{ #category : 'tests' }
TurnOrderTest >> testCurrentPlayerGoesBackToTheFirstAfterTheLastPlays [

	| player1 player2 turnOrder |

	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	turnOrder next.
	turnOrder next.

	self assert: turnOrder currentPlayer equals: player1.
]

{ #category : 'tests' }
TurnOrderTest >> testCurrentPlayerIsTheFirstBeforeAnyTurn [

	| player1 player2 turnOrder |

	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	self assert: turnOrder currentPlayer equals: player1.
]

{ #category : 'tests' }
TurnOrderTest >> testCurrentPlayerIsTheNextOneAfterAPlayerPlays [

	| player1 player2 turnOrder |

	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	turnOrder next.

	self assert: turnOrder currentPlayer equals: player2.
]
