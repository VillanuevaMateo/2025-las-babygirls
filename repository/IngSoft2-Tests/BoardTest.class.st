Class {
	#name : 'BoardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests-Board-Tests',
	#package : 'IngSoft2-Tests',
	#tag : 'Board-Tests'
}

{ #category : 'tests - properties' }
BoardTest >> testBoardKeepsSquaresOrder [

	| aBoard firstSquare secondSquare |
	
	aBoard := Board withAmountOfSquares: 2.
	
	firstSquare := aBoard squareAt: 1.
	secondSquare := aBoard squareAt: 2.
	
	self deny: firstSquare equals: secondSquare.
]

{ #category : 'tests - properties' }
BoardTest >> testBoardKnowsItsSize [

	| aBoard |
	
	aBoard := Board withAmountOfSquares: 7.
	
	self assert: (aBoard size) equals: 7.
]

{ #category : 'tests' }
BoardTest >> testBoardKnowsThePlayersThatShareASquareWithAPlayer [

	| aBoard player1 player2 player3 |

	aBoard := Board withAmountOfSquares: 5.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	player3 := Player named: 'Player 3'.

	aBoard place: player1 at: 3.
	aBoard place: player2 at: 3.
	aBoard place: player3 at: 4.

	self assert: (aBoard playersWith: player1) asArray equals: { player1. player2 }.
]

{ #category : 'tests - parsecs' }
BoardTest >> testBoardLengthCanBeExpressedInLightYears [

	| aBoard |

	aBoard := Board
		withSquares: { Square new. Square new. Square new. Square new. Square new }
		length: (Distance lightYears: 60).

	"60 años luz = 20 parsecs → 4 parsecs por casillero"
	self assert: (aBoard stepsForParsecs: 8) equals: 2.
]

{ #category : 'tests - parsecs' }
BoardTest >> testBoardLengthCanBeExpressedInParsecs [

	| aBoard |

	aBoard := Board
		withSquares: { Square new. Square new. Square new. Square new. Square new }
		length: (Distance parsecs: 15).

	self assert: (aBoard stepsForParsecs: 9) equals: 3.
]

{ #category : 'tests - parsecs' }
BoardTest >> testBoardWithAmountOfSquaresKnowsTheStepsForParsecs [

	| aBoard |

	aBoard := Board withAmountOfSquares: 5.

	self assert: (aBoard stepsForParsecs: 4) equals: 2.
]

{ #category : 'tests - initialization' }
BoardTest >> testCreateBoardWithSquares [

	| aBoard |
	
	aBoard := Board withAmountOfSquares: 5.
	
	self assert: (aBoard squareAt: 1) notNil.
	self assert: (aBoard squareAt: 5) notNil.
]

{ #category : 'tests - moving players' }
BoardTest >> testMovePlayerForward [

	| aBoard aPlayer |
	
	aBoard := Board withAmountOfSquares: 5 .
	aPlayer := Player named: 'Player 1'.
	
	aBoard place: aPlayer at: 1.
	aBoard movePlayer: aPlayer by: 3.
	
	self assert: aPlayer currentSquare equals: (aBoard squareAt: 4).
]

{ #category : 'tests - moving players' }
BoardTest >> testMovePlayerUsingDie [

	| aBoard aPlayer aDie |
	
	aBoard := Board withAmountOfSquares: 5 .
	aPlayer := Player named: 'Player 1'.
	aDie := MockedDie withSides: 3.
	
	aBoard place: aPlayer at: 1.
	aBoard movePlayer: aPlayer by: (aDie roll).
	
	self assert: aPlayer currentSquare equals: (aBoard squareAt: 4).
]

{ #category : 'tests - parsecs' }
BoardTest >> testOneParsecIsThreeLightYears [

	self assert: (Distance lightYears: 3) asParsecs equals: 1.
	self assert: (Distance parsecs: 2) asParsecs equals: 2.
]

{ #category : 'tests - player position' }
BoardTest >> testPlacingPlayerRemovesItFromPreviousSquare [

	| aBoard aPlayer firstSquare secondSquare |
	
	aBoard := Board withAmountOfSquares: 5.
	aPlayer := Player named: 'Player 1'.
	
	aBoard place: aPlayer at: 1.
	firstSquare := aBoard squareAt: 1.
	
	aBoard place: aPlayer at: 2.
	secondSquare := aBoard squareAt: 2.
	
	self deny: (firstSquare hasPlayer: aPlayer).
	self assert: (secondSquare hasPlayer: aPlayer).
	self assert: aPlayer currentSquare equals: secondSquare.
]

{ #category : 'tests - player position' }
BoardTest >> testPlacingPlayerUpdatesBothSides [

	| aBoard aPlayer aSquare |
	
	aBoard := Board withAmountOfSquares: 5.
	aPlayer := Player named: 'Player 1'.
	
	aBoard place: aPlayer at: 1.
	aSquare := aBoard squareAt: 1.
	
	self assert: aPlayer currentSquare equals: aSquare.
	self assert: (aSquare hasPlayer: aPlayer).
]

{ #category : 'tests - moving players' }
BoardTest >> testTurnOrderReturnsNextPlayer [

	| turnOrder player1 player2 |
	
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	
	turnOrder := TurnOrder withPlayers: { player1 . player2 }.
	
	self assert: turnOrder next equals: player1.
	self assert: turnOrder next equals: player2.
	self assert: turnOrder next equals: player1.
]
