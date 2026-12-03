Class {
	#name : 'GameTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests-Game-Tests',
	#package : 'IngSoft2-Tests',
	#tag : 'Game-Tests'
}

{ #category : 'asserting' }
GameTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
			self assert: (error messageText) equals:
				errorMessage ]
]

{ #category : 'tests - cards' }
GameTest >> testEachPlayerStartsTheGameWithTwoCards [

	| board player1 player2 game turnOrder die card1 card2 card3 card4 |
	
	board := Board withAmountOfSquares: 5.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	
	card1 := InstantCard new.
	card2 := PermanentCard new.
	card3 := PermanentCard new.
	card4 := InstantCard new.
	
	turnOrder := TurnOrder withPlayers: { player1 . player2 }.
	die := MockedDie withSides: 2.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		deck: (MockedDeck withSequence: { card1. card2. card3. card4 })
		requiredLaps: 1.
	
	self assert: player1 cards asArray equals: { card1. card2 }.
	self assert: player2 cards asArray equals: { card3. card4 }.
]

{ #category : 'tests - cards' }
GameTest >> testEachPlayerStartsTheGameWithTwoRandomCards [

	| board player1 player2 game turnOrder die |
	
	board := Board withAmountOfSquares: 5.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	
	turnOrder := TurnOrder withPlayers: { player1 . player2 }.
	die := MockedDie withSides: 2.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 1.
	
	self assert: player1 cards size equals: 2.
	self assert: player2 cards size equals: 2.
]

{ #category : 'tests - laps' }
GameTest >> testGameCannotKnowTheLapOfAPlayerOutsideTheGame [

	| board player outsider game turnOrder die |
	
	board := Board withAmountOfSquares: 5.
	player := Player named: 'Player 1'.
	outsider := Player named: 'Player 2'.
	
	board place: player at: 1.
	
	turnOrder := TurnOrder withPlayers: { player }.
	die := MockedDie withSides: 2.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 1.
	
	self
		should: [ game lapsOf: outsider ]
		raise: Error
		withMessageText: 'The player is not in the game'.
]

{ #category : 'tests - positions' }
GameTest >> testGameCannotKnowThePositionOfAPlayerOutsideTheGame [

	| board player outsider game turnOrder die |
	
	board := Board withAmountOfSquares: 5.
	player := Player named: 'Player 1'.
	outsider := Player named: 'Player 2'.
	
	board place: player at: 1.
	
	turnOrder := TurnOrder withPlayers: { player }.
	die := MockedDie withSides: 2.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 1.
	
	self
		should: [ game positionOf: outsider ]
		raise: Error
		withMessageText: 'The player is not in the game'.
]

{ #category : 'tests - game ending' }
GameTest >> testGameDoesNotPlayTurnWhenFinished [

	| board player game turnOrder die |
	
	board := Board withAmountOfSquares: 5.
	player := Player named: 'Player 1'.
	
	board place: player at: 3.
	
	turnOrder := TurnOrder withPlayers: { player }.
	die := MockedDie withSides: 3.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 1.
	
	"Primer turno: gana"
	game playTurn.
	
	self assert: game hasWinner.
	
	"Intento jugar de nuevo"
	game playTurn.
	
	self assert: player currentSquare equals: (board squareAt: 1).
]

{ #category : 'tests - game ending' }
GameTest >> testGameHasWinnerWhenPlayerReachesLastSquare [

	| board player game turnOrder die |
	
	board := Board withAmountOfSquares: 5.
	player := Player named: 'Player 1'.
	
	board place: player at: 1.
	
	turnOrder := TurnOrder withPlayers: { player }.
	die := MockedDie withSides: 5. 
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 1.
	
	game playTurn.
	
	self assert: game hasWinner.
	self assert: game winner equals: player.
]

{ #category : 'tests - game states' }
GameTest >> testGameInProgressHasNoWinner [
	| board player game turnOrder die |
	
	board := Board withAmountOfSquares: 5.
	player := Player named: 'Player 1'.
	
	board place: player at: 1.
	
	turnOrder := TurnOrder withPlayers: { player }.
	die := MockedDie withSides: 2.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 1.

	self
		should: [ game winner ]
		raise: Error
		withMessageText: 'The game has no winner yet'.
]

{ #category : 'tests - game states' }
GameTest >> testGameIsFinishedWhenAPlayerWins [
	| board player game turnOrder die |
	
	board := Board withAmountOfSquares: 5.
	player := Player named: 'Player 1'.
	
	board place: player at: 1.
	
	turnOrder := TurnOrder withPlayers: { player }.
	die := MockedDie withSides: 5.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 1.

	game playTurn.

	self assert: game state class equals: GameFinished.
	self assert: game hasWinner.
	self assert: game winner equals: player.
]

{ #category : 'tests - laps' }
GameTest >> testGameKnowsTheLapOfEachPlayer [

	| board player1 player2 game turnOrder aDie |
	
	board := Board withAmountOfSquares: 5.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	
	board place: player1 at: 4.
	board place: player2 at: 1.
	
	turnOrder := TurnOrder withPlayers: { player1 . player2 }.
	aDie := MockedSequencedDie withSequence: #(3 1).
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: aDie
		requiredLaps: 3.
	
	game playTurn.
	game playTurn.
	
	self assert: (game lapsOf: player1) equals: 1.
	self assert: (game lapsOf: player2) equals: 0.
]

{ #category : 'tests - positions' }
GameTest >> testGameKnowsTheSquareWhereEachPlayerEndedWhenFinished [

	| board player1 player2 game turnOrder aDie |
	
	board := Board withAmountOfSquares: 5.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	
	board place: player1 at: 3.
	board place: player2 at: 1.
	
	turnOrder := TurnOrder withPlayers: { player1 . player2 }.
	aDie := MockedSequencedDie withSequence: #(3 2).
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: aDie
		requiredLaps: 1.
	
	game playTurn.
	game playTurn.
	
	self assert: game winner equals: player1.
	self assert: (game positionOf: player1) equals: 1.
	self assert: (game positionOf: player2) equals: 1.
]

{ #category : 'tests - positions' }
GameTest >> testGameKnowsTheSquareWhereEachPlayerIs [

	| aBoard player1 player2 turnOrder aDie aGame |
	
	aBoard := Board withAmountOfSquares: 10.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	
	aBoard place: player1 at: 1.
	aBoard place: player2 at: 1.
	
	turnOrder := TurnOrder withPlayers: { player1 . player2 }.
	aDie := MockedSequencedDie withSequence: #(3 5).
	
	aGame := Game 
		withBoard: aBoard 
		turnOrder: turnOrder 
		dice: aDie
		requiredLaps: 1.
	
	aGame playTurn.
	aGame playTurn.
	
	self assert: (aGame positionOf: player1) equals: 4.
	self assert: (aGame positionOf: player2) equals: 6.
]

{ #category : 'tests - moving players' }
GameTest >> testGameMovesPlayerByTheSumOfAllDice [

	| board player game turnOrder diceCup |
	
	board := Board withAmountOfSquares: 10.
	player := Player named: 'Player 1'.
	
	board place: player at: 1.
	
	turnOrder := TurnOrder withPlayers: { player }.
	diceCup := DiceCup withDice: {
		MockedDie withSides: 2.
		MockedDie withSides: 4 }.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: diceCup
		requiredLaps: 1.
	
	game playTurn.
	
	self assert: player currentSquare equals: (board squareAt: 7).
]

{ #category : 'tests - moving players' }
GameTest >> testGamePlayTurnMovesNextPlayer [

	| aBoard player1 player2 turnOrder aDie aGame |
	
	aBoard := Board withSquares: {
		Square new.
		Square new.
		Square new.
		Square new.
		Square new.
		Square new.
		Square new.
		Square new.
		Square new.
		Square new
	}.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	
	aBoard place: player1 at: 1.
	aBoard place: player2 at: 1.
	
	turnOrder := TurnOrder withPlayers: { player1 . player2 }.
	aDie := MockedSequencedDie withSequence: #(3 5).
	
	aGame := Game 
		withBoard: aBoard 
		turnOrder: turnOrder 
		dice: aDie
		requiredLaps: 1.
	
	aGame playTurn.
	
	self assert: player1 currentSquare equals: (aBoard squareAt: 4).
	
	aGame playTurn.
	
	self assert: player2 currentSquare equals: (aBoard squareAt: 6).
	
]

{ #category : 'tests - game states' }
GameTest >> testGameStartsInProgress [
	| board player game turnOrder die |
	
	board := Board withAmountOfSquares: 5.
	player := Player named: 'Player 1'.
	
	board place: player at: 1.
	
	turnOrder := TurnOrder withPlayers: { player }.
	die := MockedDie withSides: 2.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 1.

	self assert: game state class equals: GameInProgress.
	self deny: game hasWinner.
]

{ #category : 'tests - moving players' }
GameTest >> testPlayerCompletesALapWhenPassingLastSquare [

	| board player |
	
	board := Board withAmountOfSquares: 5.
	player := Player named: 'Player 1'.
	
	board place: player at: 4.
	board movePlayer: player by: 3.
	
	self assert: player currentSquare equals: (board squareAt: 2).
	self assert: player laps equals: 1.
]

{ #category : 'tests - game ending' }
GameTest >> testPlayerWinsAfterCompletingRequiredLaps [

	| board player game turnOrder die |
	
	board := Board withAmountOfSquares: 5.
	player := Player named: 'Player 1'.
	
	board place: player at: 1.
	
	turnOrder := TurnOrder withPlayers: { player }.
	die := MockedDie withSides: 15. 
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 2.
	
	game playTurn.
	
	self assert: game hasWinner.
	self assert: game winner equals: player.
]

{ #category : 'tests - ranking' }
GameTest >> testRankingBreaksTiesByTurnOrder [

	| board player1 player2 player3 game turnOrder die |
	
	board := Board withAmountOfSquares: 10.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	player3 := Player named: 'Player 3'.
	
	board place: player1 at: 4.
	board place: player2 at: 4.
	board place: player3 at: 4.
	
	turnOrder := TurnOrder withPlayers: { player2 . player3 . player1 }.
	die := MockedDie withSides: 2.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 5.
	
	self assert: game ranking equals: { player2 . player3 . player1 }.
	self assert: (game rankOf: player1) equals: 3.
]

{ #category : 'tests - ranking' }
GameTest >> testRankingChangesWhenAPlayerOvertakesAnother [

	| board player1 player2 game turnOrder aDie |
	
	board := Board withAmountOfSquares: 10.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	
	board place: player1 at: 1.
	board place: player2 at: 3.
	
	turnOrder := TurnOrder withPlayers: { player1 . player2 }.
	aDie := MockedSequencedDie withSequence: #(5).
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: aDie
		requiredLaps: 2.
	
	self assert: (game rankOf: player1) equals: 2.
	
	game playTurn.
	
	self assert: (game rankOf: player1) equals: 1.
	self assert: (game rankOf: player2) equals: 2.
]

{ #category : 'tests - ranking' }
GameTest >> testRankingOrdersPlayersByLapsAndThenBySquare [

	| board player1 player2 player3 game turnOrder die |
	
	board := Board withAmountOfSquares: 10.
	player1 := Player named: 'Player 1'.
	player2 := Player named: 'Player 2'.
	player3 := Player named: 'Player 3'.
	
	board place: player1 at: 2.
	board place: player2 at: 8.
	board place: player3 at: 5.
	player1 completeLap.
	
	turnOrder := TurnOrder withPlayers: { player3 . player2 . player1 }.
	die := MockedDie withSides: 2.
	
	game := Game 
		withBoard: board 
		turnOrder: turnOrder 
		dice: die
		requiredLaps: 5.
	
	self assert: game ranking equals: { player1 . player2 . player3 }.
	self assert: (game rankOf: player1) equals: 1.
	self assert: (game rankOf: player2) equals: 2.
	self assert: (game rankOf: player3) equals: 3.
]
