Class {
	#name : 'CombatTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests-Game-Tests',
	#package : 'IngSoft2-Tests',
	#tag : 'Game-Tests'
}

{ #category : 'tests - combat' }
CombatTest >> testCombatSendsLowestRollToStart [

	| game board p1 p2 p3 turnOrder die |

	die := MockedSequencedDie withSequence: #(5 2 6). "p2 pierde"

	board := Board withSquares: {
		Square new.
		Square new.
		Square new
	}.

	p1 := Player named: 'P1'.
	p2 := Player named: 'P2'.
	p3 := Player named: 'P3'.

	turnOrder := TurnOrder withPlayers: { p1. p2. p3 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: p1 at: 2.
	board place: p2 at: 2.
	board place: p3 at: 2.

	game resolveCombatFor: p1.

	self assert: p2 shields equals: 2.
	self assert: (board indexOfPlayer: p2) equals: 1.

	self assert: p1 shields equals: 3.
	self assert: p3 shields equals: 3.
]

{ #category : 'tests - combat object' }
CombatTest >> testCombatSendsTheLowestRollToTheStart [
	| game board player1 player2 turnOrder die combat |

	die := MockedSequencedDie withSequence: #(5 2).
	board := Board withAmountOfSquares: 5.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player1 at: 3.
	board place: player2 at: 3.

	combat := Combat
		of: player1
		against: (board playersWith: player1)
		in: game
		using: CardTable new.
	combat resolve.

	self assert: (board indexOfPlayer: player1) equals: 3.
	self assert: player1 shields equals: 3.
	self assert: (board indexOfPlayer: player2) equals: 1.
	self assert: player2 shields equals: 2.
]

{ #category : 'tests - combat' }
CombatTest >> testCombatTieAllLowestLose [

	| game board p1 p2 p3 turnOrder die |

	die := MockedSequencedDie withSequence: #(2 2 5). "p1 y p2 pierden"

	board := Board withSquares: {
		Square new.
		Square new
	}.

	p1 := Player named: 'P1'.
	p2 := Player named: 'P2'.
	p3 := Player named: 'P3'.

	turnOrder := TurnOrder withPlayers: { p1. p2. p3 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: p1 at: 1.
	board place: p2 at: 1.
	board place: p3 at: 1.

	game resolveCombatFor: p1.

	self assert: p1 shields equals: 2.
	self assert: p2 shields equals: 2.
	self assert: p3 shields equals: 3.

	self assert: (board indexOfPlayer: p1) equals: 1.
	self assert: (board indexOfPlayer: p2) equals: 1.
]

{ #category : 'tests - combat object' }
CombatTest >> testCombatWithASinglePlayerDoesNotBattle [
	| game board player1 player2 turnOrder die combat |

	die := MockedSequencedDie withSequence: #(5 2).
	board := Board withAmountOfSquares: 5.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player1 at: 3.
	board place: player2 at: 4.

	combat := Combat
		of: player1
		against: (board playersWith: player1)
		in: game
		using: CardTable new.
	combat resolve.

	self assert: (board indexOfPlayer: player1) equals: 3.
	self assert: player1 shields equals: 3.
]

{ #category : 'tests - combat' }
CombatTest >> testEffectDoesNotChainButPlayerFightsInTheNewSquare [

	| game board player1 player2 turnOrder die |

	die := MockedSequencedDie withSequence: #(1 5 2). "player1 pierde"

	board := Board withSquares: {
		Square new.
		HyperSpaceJumpSquare new.
		Square new.
		Square new.
		Square new.
		BlackHoleSquare new.
		Square new.
		Square new
	}.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 6.

	game performMoveFor: player1. "salta 4 y cae en el BlackHole con player2"

	self assert: (board indexOfPlayer: player2) equals: 6.
	self assert: player2 shields equals: 3.
	self assert: (board indexOfPlayer: player1) equals: 1.
	self assert: player1 shields equals: 1.
]

{ #category : 'tests - combat' }
CombatTest >> testNoCombatWhenTheEffectLeavesThePlayerInTheSameSquare [

	| game board player1 player2 turnOrder die |

	die := MockedSequencedDie withSequence: #(1 2 5).

	board := Board withSquares: {
		Square new.
		HyperJumpSquare withParsecValues: #(1).
		Square new
	}.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 2.

	game performMoveFor: player1. "1 parsec no alcanza para avanzar un casillero"

	self assert: (board indexOfPlayer: player1) equals: 2.
	self assert: (board indexOfPlayer: player2) equals: 2.
	self assert: player1 shields equals: 3.
	self assert: player2 shields equals: 3.
]

{ #category : 'tests - combat' }
CombatTest >> testPlayerMovedByAnEffectFightsWithThePlayerInTheNewSquare [

	| game board player1 player2 turnOrder die wormHoleY wormHoleZ |

	die := MockedSequencedDie withSequence: #(1 2 5). "player2 pierde"

	wormHoleY := WormHoleSquare new.
	wormHoleZ := WormHoleSquare new.
	wormHoleY pairWith: wormHoleZ.

	board := Board withSquares: {
		Square new.
		wormHoleY.
		Square new.
		Square new.
		wormHoleZ
	}.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 5.

	game performMoveFor: player1. "cae en el agujero y aparece con player2"

	self assert: (board indexOfPlayer: player1) equals: 5.
	self assert: player1 shields equals: 3.
	self assert: (board indexOfPlayer: player2) equals: 1.
	self assert: player2 shields equals: 2.
]

{ #category : 'tests - combat' }
CombatTest >> testPlayerWithoutShieldsLosesTwoTurnsAfterLosingABattle [

	| game board player1 player2 turnOrder die |

	die := MockedSequencedDie withSequence: #(2 5). "player1 pierde"

	board := Board withSquares: {
		Square new.
		Square new.
		Square new
	}.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.
	player1 loseShield.
	player1 loseShield.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 3.

	game performMoveFor: player1.

	self assert: player1 shields equals: 0.
	self assert: player1 skippedTurns equals: 2.
	self assert: (board indexOfPlayer: player1) equals: 1.
]

{ #category : 'tests - combat' }
CombatTest >> testPlayersFightWhenLandingOnSameSquare [

	| game board player1 player2 turnOrder die |

	die := MockedSequencedDie withSequence: #(2 5). "player1 pierde"

	board := Board withSquares: {
		Square new.
		Square new.
		Square new
	}.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 3.

	self assert: player1 shields equals: 3.
	game performMoveFor: player1. "cae con player2" "pierde player2"
	self assert: player1 shields equals: 2.
	self assert: (board indexOfPlayer: player2 ) equals: 3.
	self assert: (board indexOfPlayer: player1 ) equals: 1.
]

{ #category : 'tests - combat' }
CombatTest >> testSpecialSquareEffectDoesNotChain [

	| game board player turnOrder die |

	die := MockedSequencedDie withSequence: #(1).

	board := Board withSquares: {
		Square new.
		HyperSpaceJumpSquare new.
		Square new.
		Square new.
		Square new.
		BlackHoleSquare new.
		Square new.
		Square new
	}.

	player := Player named: 'P1'.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 1.

	game performMoveFor: player. "salta 4 y cae en el BlackHole, que no se aplica"

	self assert: (board indexOfPlayer: player) equals: 6.
	self assert: player shields equals: 2.
]
