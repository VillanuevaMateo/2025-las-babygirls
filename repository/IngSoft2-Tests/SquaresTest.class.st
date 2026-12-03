Class {
	#name : 'SquaresTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests-Board-Tests',
	#package : 'IngSoft2-Tests',
	#tag : 'Board-Tests'
}

{ #category : 'asserting' }
SquaresTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
			self assert: (error messageText) equals:
				errorMessage ]
]

{ #category : 'tests - Players' }
SquaresTest >> testAddPlayerToSquareList [

	| aSquare aPlayer |
	
	aSquare := Square new.
	aPlayer := Player named: 'Player 1'.
	
	self assert: aSquare amountOfPlayersInSquare equals: 0.
	self deny: (aSquare hasPlayer: aPlayer).
	
	aSquare addPlayer: aPlayer.
	
	self assert: aSquare amountOfPlayersInSquare equals: 1.
	self assert: (aSquare hasPlayer: aPlayer).
]

{ #category : 'tests - special squares - atomicBomb' }
SquaresTest >> testAtomicBombDoesNotAffectLaps [

	| game board player turnOrder die |

	die := MockedDie withSides: 2.

	board := Board withSquares: {
		Square new.
		AtomicBombSquare new.
		Square new
	}.

	player := Player named: 'P1'.
	player completeLap.
	player completeLap.
	player completeLap.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 2.

	game resolveLandingOf: player.

	self assert: player laps equals: 3.
]

{ #category : 'tests - special squares - atomicBomb' }
SquaresTest >> testAtomicBombSendsAllPlayersLoseShield [

	| game board player1 player2 player3 turnOrder die |

	die := MockedDie withSides: 2.

	board := Board withSquares: {
		Square new.
		AtomicBombSquare new.
		Square new.
		Square new.
		Square new
	}.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.
	player3 := Player named: 'P3'.

	turnOrder := TurnOrder withPlayers: { player1. player2. player3 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player1 at: 2. "cae en bomba"
	board place: player2 at: 3.
	board place: player3 at: 5.

	self assert: (player1 shields) equals: 3.
	self assert: (player2 shields) equals: 3.
	self assert: (player3 shields) equals: 3.
	game resolveLandingOf: player1.

	self assert: (player1 shields) equals: 2.
	self assert: (player2 shields) equals: 2.
	self assert: (player3 shields) equals: 2.
]

{ #category : 'tests - special squares - atomicBomb' }
SquaresTest >> testAtomicBombSendsAllPlayersToStart [

	| game board player1 player2 player3 turnOrder die |

	die := MockedDie withSides: 2.

	board := Board withSquares: {
		Square new.
		AtomicBombSquare new.
		Square new.
		Square new.
		Square new
	}.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.
	player3 := Player named: 'P3'.

	turnOrder := TurnOrder withPlayers: { player1. player2. player3 }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player1 at: 2. "cae en bomba"
	board place: player2 at: 3.
	board place: player3 at: 5.

	game resolveLandingOf: player1.

	self assert: (board indexOfPlayer: player1) equals: 1.
	self assert: (board indexOfPlayer: player2) equals: 1.
	self assert: (board indexOfPlayer: player3) equals: 1.
]

{ #category : 'tests - special squares - blackHole' }
SquaresTest >> testBlackHoleMovesPlayerBackwardsFourSquares [

	| game board player turnOrder die |
	
	die:= MockedDie withSides: 2.
	board := Board withSquares: {
		Square new.
		Square new.
		Square new.
		Square new.
		BlackHoleSquare new.
		Square new
	}.

	player := Player named: 'Player1'.
	turnOrder := TurnOrder withPlayers: { player }.

	game := Game withBoard: board turnOrder: turnOrder dice: die requiredLaps: 5.

	board place: player at: 5.

	game resolveLandingOf: player.

	self assert: (board indexOfPlayer: player) equals: 1.
]

{ #category : 'tests - special squares - blackHole' }
SquaresTest >> testBlackHoleWrapsAroundBoard [

	| game board player turnOrder die |

	die := MockedDie withSides: 2.

	board := Board withSquares: {
		BlackHoleSquare new.
		Square new.
		Square new.
		Square new
	}.

	player := Player named: 'Player1'.
	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 1.

	game resolveLandingOf: player.

	self assert: (board indexOfPlayer: player) equals: 1.
]

{ #category : 'tests - squares creation' }
SquaresTest >> testBoardGeneratesSquaresWithApproximateDistribution [

	| board squares total atomicBombCount ratio aDistribution |
	aDistribution := SquareDistribution new.
	total := 1000.

	board := Board withAmountOfSquares: total using: aDistribution.
	squares := board squares.

	atomicBombCount := squares count: [ :each |
		                   each isKindOf: AtomicBombSquare ].


	ratio := atomicBombCount / total.

	self assert: (ratio between: 0.005 and: 0.04)
]

{ #category : 'tests - squares creation' }
SquaresTest >> testBoardHasExactlyTwoWormHoles [

	| board wormHoles |

	board := Board withAmountOfSquares: 100 using: SquareDistribution new.

	wormHoles := board squares select: [ :each |
		each isKindOf: WormHoleSquare
	].

	self assert: wormHoles size equals: 2.


]

{ #category : 'tests - Players' }
SquaresTest >> testCannotRemovePlayerThatIsNotInSquare [

	| aSquare aPlayer |
	
	aSquare := Square new.
	aPlayer := Player named: 'Player 1'.
	
	self should: [ aSquare removePlayer: aPlayer ] raise: Error.
]

{ #category : 'tests - special squares - card' }
SquaresTest >> testCardSquareGivesACardFromTheDeckToThePlayer [

	| game board player turnOrder die card1 card2 card3 |

	die := MockedSequencedDie withSequence: #(1).

	card1 := InstantCard new.
	card2 := PermanentCard new.
	card3 := InstantCard new.

	board := Board withSquares: {
		Square new.
		CardSquare new.
		Square new
	}.

	player := Player named: 'P1'.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		deck: (MockedDeck withSequence: { card1. card2. card3 })
		requiredLaps: 5.

	board place: player at: 1.

	game performMoveFor: player.

	self assert: player cards size equals: 3.
	self assert: (player cards includes: card3).
	self assert: (board indexOfPlayer: player) equals: 2.
]

{ #category : 'tests - squares creation' }
SquaresTest >> testCardSquaresAndEmptySquaresAppearWithTheirProbabilities [

	| board squares total cardSquareRatio emptySquareRatio |

	total := 2000.
	board := Board withAmountOfSquares: total using: SquareDistribution new.
	squares := board squares.

	cardSquareRatio := (squares count: [ :each | each isKindOf: CardSquare ]) / total.
	emptySquareRatio := (squares count: [ :each | each class = Square ]) / total.

	self assert: (cardSquareRatio between: 0.07 and: 0.13).
	self assert: (emptySquareRatio between: 0.33 and: 0.43).
]

{ #category : 'tests - squares creation' }
SquaresTest >> testCreateSquare [

	| aSquare |
	aSquare := Square new.
	
	self assert: aSquare amountOfPlayersInSquare equals: 0.


]

{ #category : 'tests - squares creation' }
SquaresTest >> testDistributionCreatesMoonWalksAndHyperJumpsWithParameters [

	| board moonWalks hyperJumps |

	board := Board withAmountOfSquares: 200 using: SquareDistribution new.

	moonWalks := board squares select: [ :each |
		each isKindOf: MoonWalkSquare
	].
	hyperJumps := board squares select: [ :each |
		each isKindOf: HyperJumpSquare
	].

	self assert: (moonWalks allSatisfy: [ :each | each steps between: 1 and: 5 ]).
	self assert: (hyperJumps allSatisfy: [ :each | each parsecValues notEmpty ]).
]

{ #category : 'tests - special squares - hyperJump' }
SquaresTest >> testHyperJumpCanUseLightYears [

	| game board player turnOrder die hyperJump |

	die := MockedDie withSides: 2.

	hyperJump := HyperJumpSquare withDistances: { Distance lightYears: 12 }.

	board := Board 
		withSquares: { Square new. hyperJump. Square new. Square new. Square new. Square new }.

	player := Player named: 'P1'.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 2.
	game resolveLandingOf: player. "12 años luz = 4 parsecs → 2 casilleros"
	self assert: (board indexOfPlayer: player) equals: 4.
]

{ #category : 'tests - special squares - hyperJump' }
SquaresTest >> testHyperJumpConsumesValuesInOrder [

	| game board player turnOrder die hyperJump |

	die := MockedDie withSides: 2.

	hyperJump := HyperJumpSquare withParsecValues: #(6 4).

	board := Board 
		withSquares: { Square new. hyperJump. Square new. Square new }.

	player := Player named: 'P1'.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 2.

	game resolveLandingOf: player. "usa 6 → 3 casilleros"
	self assert: (board indexOfPlayer: player) equals: 1.

	board place: player at: 2.
	game resolveLandingOf: player. "usa 4 → 2 casilleros"
	self assert: (board indexOfPlayer: player) equals: 4.
]

{ #category : 'tests - special squares - hyperJump' }
SquaresTest >> testHyperJumpGivesParsecsFromHighestToLowest [

	| game board player turnOrder die hyperJump |

	die := MockedDie withSides: 2.

	hyperJump := HyperJumpSquare withParsecValues: #(2 6 4).

	board := Board 
		withSquares: { Square new. hyperJump. Square new. Square new. Square new. Square new }.

	player := Player named: 'P1'.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 2.
	game resolveLandingOf: player. "usa 6 → 3 casilleros"
	self assert: (board indexOfPlayer: player) equals: 5.

	board place: player at: 2.
	game resolveLandingOf: player. "usa 4 → 2 casilleros"
	self assert: (board indexOfPlayer: player) equals: 4.

	board place: player at: 2.
	game resolveLandingOf: player. "usa 2 → 1 casillero"
	self assert: (board indexOfPlayer: player) equals: 3.

	board place: player at: 2.
	game resolveLandingOf: player. "se resetea, usa 6 → 3 casilleros"
	self assert: (board indexOfPlayer: player) equals: 5.
]

{ #category : 'tests - special squares - hyperJump' }
SquaresTest >> testHyperJumpMixesParsecsAndLightYearsFromHighestToLowest [

	| game board player turnOrder die hyperJump |

	die := MockedDie withSides: 2.

	hyperJump := HyperJumpSquare withDistances: { Distance parsecs: 2. Distance lightYears: 18. Distance parsecs: 4 }.

	board := Board 
		withSquares: { Square new. hyperJump. Square new. Square new. Square new. Square new }.

	player := Player named: 'P1'.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 2.
	game resolveLandingOf: player. "18 años luz = 6 parsecs → 3 casilleros"
	self assert: (board indexOfPlayer: player) equals: 5.

	board place: player at: 2.
	game resolveLandingOf: player. "4 parsecs → 2 casilleros"
	self assert: (board indexOfPlayer: player) equals: 4.

	board place: player at: 2.
	game resolveLandingOf: player. "2 parsecs → 1 casillero"
	self assert: (board indexOfPlayer: player) equals: 3.
]

{ #category : 'tests - special squares - hyperJump' }
SquaresTest >> testHyperJumpMovesPlayerUsingParsecs [

	| game board player turnOrder die hyperJump |

	die := MockedDie withSides: 2.

	hyperJump := HyperJumpSquare withParsecValues: #(8 4 2).

	board := Board 
		withSquares: {
			Square new.
			hyperJump.
			Square new.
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

	board place: player at: 2.

	game resolveLandingOf: player.

	"8 parsecs = 4 casilleros"
	self assert: (board indexOfPlayer: player) equals: 1.
]

{ #category : 'tests - special squares - hyperJump' }
SquaresTest >> testHyperJumpMustHaveParsecValues [

	self
		should: [ HyperJumpSquare withParsecValues: #() ]
		raise: Error
		withMessageText: 'The hyper jump must have at least one parsec value'.
]

{ #category : 'tests -special squares - hyperSpaceJump' }
SquaresTest >> testHyperSpaceJumpMovesPlayerForwardFourSquares [

	| game board player turnOrder die |

	die := MockedDie withSides: 2.

	board := Board withSquares: {
		Square new.
		HyperSpaceJumpSquare new.
		Square new.
		Square new.
		Square new.
		Square new
	}.

	player := Player named: 'Player1'.
	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 2.

	game resolveLandingOf: player.

	self assert: (board indexOfPlayer: player) equals: 6.
]

{ #category : 'tests -special squares - hyperSpaceJump' }
SquaresTest >> testHyperSpaceJumpPlayerLosesShield [

	| game board player turnOrder die |

	die := MockedDie withSides: 2.

	board := Board withSquares: {
		Square new.
		HyperSpaceJumpSquare new.
		Square new.
		Square new.
		Square new.
		Square new
	}.

	player := Player named: 'Player1'.
	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 2.

	game resolveLandingOf: player.

	self assert: (player shields ) equals: 2.
]

{ #category : 'tests -special squares - hyperSpaceJump' }
SquaresTest >> testHyperSpaceJumpWrapsAroundBoard [

	| game board player turnOrder die |

	die := MockedDie withSides: 2.

	board := Board withSquares: {
		Square new.
		Square new.
		Square new.
		HyperSpaceJumpSquare new.
		Square new
	}.

	player := Player named: 'Player1'.
	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	board place: player at: 4.

	game resolveLandingOf: player.

	self assert: (board indexOfPlayer: player) equals: 3.
]

{ #category : 'tests -special squares - moonWalk' }
SquaresTest >> testMoonWalkMovesAllOtherPlayersBackwards [

	| game board player1 player2 player3 moonWalk turnOrder die|

	moonWalk := MoonWalkSquare withSteps: 3.
	die := MockedDie withSides: 2.
	board := Board withSquares: {
		Square new.
		Square new.
		moonWalk.
		Square new.
		Square new
	}.

	player1 := Player named: 'P1'.
	player2 := Player named: 'P2'.
	player3 := Player named: 'P3'.

	turnOrder := TurnOrder withPlayers: { player1. player2. player3 }.

	game := Game withBoard: board turnOrder: turnOrder dice: die requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 3.
	board place: player3 at: 4.

	game playTurn.

	self assert: (board indexOfPlayer: player1) equals: 3.
	self assert: (board indexOfPlayer: player2) equals: 5.
	self assert: (player2 laps) equals: -1.
	self assert: (board indexOfPlayer: player3) equals: 1.
]

{ #category : 'tests -special squares - moonWalk' }
SquaresTest >> testMoonWalkStepsMustBePositive [

	self
		should: [ MoonWalkSquare withSteps: 0 ]
		raise: Error
		withMessageText: 'The moon walk steps must be at least 1'.
]

{ #category : 'tests -special squares - wormHole' }
SquaresTest >> testPlayerEntersWormHoleAndExitsAtPairedSquare [

	| board player wormHoleEntry wormHoleExit |

	wormHoleEntry := WormHoleSquare new.
	wormHoleExit := WormHoleSquare new.
	
	wormHoleEntry pairWith: wormHoleExit.

	board := Board withSquares: { 
		Square new. 
		wormHoleEntry. 
		Square new. 
		wormHoleExit 
	}.

	player := Player named: 'Player1'.
	board place: player at: 1.

	board movePlayer: player by: 1.

	self assert: player currentSquare equals: wormHoleEntry.
]

{ #category : 'tests -special squares - wormHole' }
SquaresTest >> testPlayerThatLandsOnWormHoleTravelsToTheOtherEnd [

	| game board player turnOrder die wormHoleY wormHoleZ |

	die := MockedSequencedDie withSequence: #(1).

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

	player := Player named: 'P1'.
	board place: player at: 1.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	game playTurn.

	self assert: (board indexOfPlayer: player) equals: 5.
	self assert: (wormHoleZ hasPlayer: player).
	self deny: (wormHoleY hasPlayer: player).
]

{ #category : 'tests -special squares - wormHole' }
SquaresTest >> testPlayerThatLandsOnWormHoleZTravelsBackToY [

	| game board player turnOrder die wormHoleY wormHoleZ |

	die := MockedSequencedDie withSequence: #(1).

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

	player := Player named: 'P1'.
	board place: player at: 4.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die 
		requiredLaps: 5.

	game playTurn.

	self assert: (board indexOfPlayer: player) equals: 2.
	self assert: (wormHoleY hasPlayer: player).
	self deny: (wormHoleZ hasPlayer: player).
]

{ #category : 'tests - Players' }
SquaresTest >> testRemovePlayerFromSquare [

	| aSquare aPlayer |
	
	aSquare := Square new.
	aPlayer := Player named: 'Player 1'.
	
	self assert: aSquare amountOfPlayersInSquare equals: 0.
	self deny: (aSquare hasPlayer: aPlayer).
	
	aSquare addPlayer: aPlayer.
	
	self assert: aSquare amountOfPlayersInSquare equals: 1.
	self assert: (aSquare hasPlayer: aPlayer).
	
	aSquare removePlayer: aPlayer.
	
	self assert: aSquare amountOfPlayersInSquare equals: 0.
	self deny: (aSquare hasPlayer: aPlayer).
]

{ #category : 'tests - square states' }
SquaresTest >> testReversedSquareAppliesItsReversedEffect [

	| game board player turnOrder blackHole |

	blackHole := BlackHoleSquare new.
	board := Board withSquares: { Square new. Square new. Square new. Square new. blackHole. Square new. Square new. Square new. Square new. Square new }.

	player := Player named: 'P1'.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: (MockedDie withSides: 2) 
		requiredLaps: 5.

	blackHole reverse.

	board place: player at: 5.
	game resolveLandingOf: player.

	self assert: (board indexOfPlayer: player) equals: 9.
]

{ #category : 'tests - square states' }
SquaresTest >> testReversingASquareTwiceAppliesItsNormalEffectAgain [

	| game board player turnOrder blackHole |

	blackHole := BlackHoleSquare new.
	board := Board withSquares: { Square new. Square new. Square new. Square new. blackHole. Square new. Square new. Square new. Square new. Square new }.

	player := Player named: 'P1'.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: (MockedDie withSides: 2) 
		requiredLaps: 5.

	blackHole reverse.
	blackHole reverse.

	board place: player at: 5.
	game resolveLandingOf: player.

	self assert: (board indexOfPlayer: player) equals: 1.
]

{ #category : 'tests - square states' }
SquaresTest >> testReversingAWormHoleReversesBothEnds [

	| wormHoleY wormHoleZ |

	wormHoleY := WormHoleSquare new.
	wormHoleZ := WormHoleSquare new.
	wormHoleY pairWith: wormHoleZ.

	wormHoleY reverse.

	self assert: wormHoleY state class equals: ReversedSquareState.
	self assert: wormHoleZ state class equals: ReversedSquareState.

	wormHoleZ reverse.

	self assert: wormHoleY state class equals: NormalSquareState.
	self assert: wormHoleZ state class equals: NormalSquareState.
]

{ #category : 'tests - square states' }
SquaresTest >> testSquareStartsInNormalState [

	self assert: Square new state class equals: NormalSquareState.
]

{ #category : 'tests -special squares - wormHole' }
SquaresTest >> testWormHoleEndsCanBeConfigured [

	| board wormHoleY wormHoleZ |

	board := Board withAmountOfSquares: 10 using: (SquareDistribution withWormHoleAt: 2 and: 10).

	wormHoleY := board squareAt: 2.
	wormHoleZ := board squareAt: 10.

	self assert: (wormHoleY isKindOf: WormHoleSquare).
	self assert: (wormHoleZ isKindOf: WormHoleSquare).
	self assert: wormHoleY pairedSquare equals: wormHoleZ.
	self assert: wormHoleZ pairedSquare equals: wormHoleY.
]

{ #category : 'tests -special squares - wormHole' }
SquaresTest >> testWormHoleEndsMustBeDifferent [

	self
		should: [ SquareDistribution withWormHoleAt: 3 and: 3 ]
		raise: Error
		withMessageText: 'The ends of the wormhole must be different'.
]

{ #category : 'tests -special squares - wormHole' }
SquaresTest >> testWormHoleEndsMustBeInsideTheBoard [

	self
		should: [ Board withAmountOfSquares: 10 using: (SquareDistribution withWormHoleAt: 2 and: 11) ]
		raise: Error
		withMessageText: 'The ends of the wormhole must be inside the board'.
]

{ #category : 'tests - squares creation' }
SquaresTest >> testWormHolesArePaired [

	| board wormHoles a b |

	board := Board withAmountOfSquares: 100 using: SquareDistribution new.

	wormHoles := board squares select: [ :each |
		each isKindOf: WormHoleSquare
	].

	a := wormHoles first.
	b := wormHoles second.

	self assert: a pairedSquare equals: b.
	self assert: b pairedSquare equals: a.


]
