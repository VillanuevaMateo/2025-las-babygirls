Class {
	#name : 'CardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests-Cards-Tests',
	#package : 'IngSoft2-Tests',
	#tag : 'Cards-Tests'
}

{ #category : 'asserting' }
CardTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
			self assert: (error messageText) equals:
				errorMessage ]
]

{ #category : 'tests - acceleration' }
CardTest >> testAccelerationCardIncreasesTheRollOfAllPlayers [

	| game board player1 player2 turnOrder die card |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	card := AccelerationCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { card. InstantCard new. InstantCard new. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 2.

	game player: player1 playsCard: card.

	game playTurn.
	game playTurn.

	self assert: (board indexOfPlayer: player1) equals: 4.
	self assert: (board indexOfPlayer: player2) equals: 5.
	self assert: (game activeCards includes: card).
]

{ #category : 'tests - cancellation' }
CardTest >> testCancellationCannotBePlayedWithoutActivePermanentCards [

	| game board player1 player2 turnOrder die cancellation |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	cancellation := CancellationCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { InstantCard new. InstantCard new. cancellation. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 1.

	self
		should: [ game player: player2 playsCard: cancellation ]
		raise: Error
		withMessageText: 'Card cannot be played now'.
	self assert: (player2 cards includes: cancellation).
]

{ #category : 'tests - cancellation' }
CardTest >> testCancellationRemovesTheChosenPermanentCard [

	| game board player1 player2 turnOrder die speed acceleration cancellation |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	speed := SpeedCard new.
	acceleration := AccelerationCard new.
	cancellation := CancellationCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { speed. acceleration. cancellation. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 1.

	game player: player1 playsCard: speed.
	game player: player1 playsCard: acceleration.

	game player: player2 playsCard: cancellation on: speed.

	self deny: (game activeCards includes: speed).
	self assert: (game activeCards includes: acceleration).
	self deny: (player2 cards includes: cancellation).
]

{ #category : 'tests - deck' }
CardTest >> testDeckDrawsCardsUniformlyAmongItsCardTypes [

	| aDeck cards instantCards |

	aDeck := Deck withCardTypes: { InstantCard. PermanentCard }.

	cards := (1 to: 1000) collect: [ :each | aDeck draw ].
	instantCards := cards count: [ :each | each isKindOf: InstantCard ].

	self assert: (cards allSatisfy: [ :each |
		(each isKindOf: InstantCard) or: [ each isKindOf: PermanentCard ] ]).
	self assert: (instantCards between: 400 and: 600).
]

{ #category : 'tests - deck' }
CardTest >> testDeckMustHaveCardTypes [

	self
		should: [ Deck withCardTypes: {  } ]
		raise: Error
		withMessageText: 'The deck must have at least one card type'.
]

{ #category : 'tests - mercenary' }
CardTest >> testMercenariesCanBeAccumulated [

	| game board player1 player2 player3 player4 turnOrder die mercenary otherMercenary |

	die := MockedSequencedDie withSequence: #(3 9 2 4 4).
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	player3 := Player named: 'Player3'.
	player4 := Player named: 'Player4'.
	mercenary := MercenaryCard new.
	otherMercenary := MercenaryCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2. player3. player4 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { mercenary. otherMercenary })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 4.
	board place: player3 at: 7.
	board place: player4 at: 9.

	game player: player1 playsCard: mercenary on: player3.
	game player: player1 playsCard: otherMercenary on: player4.

	game playTurn. "player1 cae con player2: 2 + 4 + 4 contra 9"

	self assert: (board indexOfPlayer: player2) equals: 1.
	self assert: player2 shields equals: 2.
	self assert: player1 shields equals: 3.
]

{ #category : 'tests - mercenary' }
CardTest >> testMercenaryDoesNotReceiveHelpFromTheShipThatHiredIt [

	| game board player1 player2 player3 turnOrder die mercenary |

	die := MockedSequencedDie withSequence: #(1 2 4 3 2 1).
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	player3 := Player named: 'Player3'.
	mercenary := MercenaryCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2. player3 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { mercenary. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 9.
	board place: player2 at: 3.
	board place: player3 at: 1.

	game player: player1 playsCard: mercenary on: player3.

	game playTurn. "player1 avanza 1"
	game playTurn. "player2 avanza 2"
	game playTurn. "player3 cae con player2: 2 contra 3, sin ayuda de player1"

	self assert: (board indexOfPlayer: player3) equals: 1.
	self assert: player3 shields equals: 2.
	self assert: player1 shields equals: 3.
	self assert: player2 shields equals: 3.
]

{ #category : 'tests - mercenary' }
CardTest >> testMercenaryHelpsTheShipThatHiredItInABattle [

	| game board player1 player2 player3 turnOrder die mercenary |

	die := MockedSequencedDie withSequence: #(3 5 2 4).
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	player3 := Player named: 'Player3'.
	mercenary := MercenaryCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2. player3 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { mercenary. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 4.
	board place: player3 at: 8.

	game player: player1 playsCard: mercenary on: player3.

	game playTurn. "player1 cae con player2: 2 + 4 de su mercenaria contra 5"

	self assert: (board indexOfPlayer: player1) equals: 4.
	self assert: player1 shields equals: 3.
	self assert: (board indexOfPlayer: player2) equals: 1.
	self assert: player2 shields equals: 2.
]

{ #category : 'tests' }
CardTest >> testPlayedInstantCardIsDiscarded [

	| game board player turnOrder die card |

	player := Player named: 'Player1'.
	card := InstantCard new.

	die := MockedDie withSides: 5.
	board := Board withAmountOfSquares: 5.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { card. InstantCard new })
		requiredLaps: 1.

	game player: player playsCard: card.

	self deny: (player cards includes: card).
	self deny: (game activeCards includes: card).
]

{ #category : 'tests' }
CardTest >> testPlayedPermanentCardStaysInGame [

	| game board player turnOrder die card |

	player := Player named: 'Player1'.
	card := PermanentCard new.

	die := MockedDie withSides: 5.
	board := Board withAmountOfSquares: 5.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { card. InstantCard new })
		requiredLaps: 1.

	game player: player playsCard: card.

	self deny: (player cards includes: card).
	self assert: (game activeCards includes: card).
]

{ #category : 'tests' }
CardTest >> testPlayerCanPlayACard [

	| game board player turnOrder die card |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 5.

	player := Player named: 'Player1'.
	card := PermanentCard new.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { card. InstantCard new })
		requiredLaps: 5.

	game player: player playsCard: card.

	self assert: player cards size equals: 1.
	self deny: (player cards includes: card).
]

{ #category : 'tests' }
CardTest >> testPlayerCanPlayInstantCardOutsideItsTurn [

	| game board player1 player2 turnOrder die card |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 5.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.

	card := InstantCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { InstantCard new. InstantCard new. card. PermanentCard new })
		requiredLaps: 5.

	game player: player2 playsCard: card.

	self assert: player2 cards size equals: 1.
	self deny: (player2 cards includes: card).
]

{ #category : 'tests' }
CardTest >> testPlayerCanPlayPermanentCardInItsTurn [

	| game board player1 player2 turnOrder die card |

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	card := PermanentCard new.

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 5.

	board place: player1 at: 1.
	board place: player2 at: 1.
	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { InstantCard new. InstantCard new. card. InstantCard new })
		requiredLaps: 1.

	game playTurn. "juega player1, ahora es el turno de player2"

	game player: player2 playsCard: card.

	self deny: (player2 cards includes: card).
	self assert: (game activeCards includes: card).
]

{ #category : 'tests' }
CardTest >> testPlayerCannotPlayACardThatIsNotInItsHand [

	| game board player turnOrder die card |

	player := Player named: 'Player1'.
	card := InstantCard new.

	die := MockedDie withSides: 5.
	board := Board withAmountOfSquares: 5.

	turnOrder := TurnOrder withPlayers: { player }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { InstantCard new })
		requiredLaps: 1.

	self
		should: [ game player: player playsCard: card ]
		raise: Error
		withMessageText: 'Player does not own this card'.
]

{ #category : 'tests' }
CardTest >> testPlayerCannotPlayInstantCardWhenGameFinished [

	| game board player turnOrder die card |

	player := Player named: 'Player1'.
	card := InstantCard new.

	die := MockedDie withSides: 5.
	board := Board withAmountOfSquares: 5.

	board place: player at: 1.
	turnOrder := TurnOrder withPlayers: { player }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { card. InstantCard new })
		requiredLaps: 1.

	game playTurn.
	self assert: game hasWinner.

	self
		should: [ game player: player playsCard: card ]
		raise: Error
		withMessageText: 'Card cannot be played now'.
	self assert: (player cards includes: card).
]

{ #category : 'tests' }
CardTest >> testPlayerCannotPlayPermanentCardOutsideItsTurn [

	| game board player1 player2 turnOrder die card |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 5.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.

	card := PermanentCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { InstantCard new. InstantCard new. card. InstantCard new })
		requiredLaps: 5.

	self
		should: [ game player: player2 playsCard: card ]
		raise: Error
		withMessageText: 'Card cannot be played now'.

	self assert: player2 cards size equals: 2.
	self assert: (player2 cards includes: card).
]

{ #category : 'tests' }
CardTest >> testPlayerCannotPlayPermanentCardWhenGameFinished [

	| game board player turnOrder die card |

	player := Player named: 'Player1'.
	card := PermanentCard new.

	die := MockedDie withSides: 5.
	board := Board withAmountOfSquares: 5.

	board place: player at: 1.
	turnOrder := TurnOrder withPlayers: { player }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { card. InstantCard new })
		requiredLaps: 1.

	game playTurn.
	self assert: game hasWinner.

	self
		should: [ game player: player playsCard: card ]
		raise: Error
		withMessageText: 'Card cannot be played now'.
	self assert: (player cards includes: card).
]

{ #category : 'tests - redo' }
CardTest >> testRedoCannotBePlayedIfNoCardWasPlayed [

	| game board player1 player2 turnOrder die redo |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	redo := RedoCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { redo. InstantCard new. InstantCard new. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 1.

	self
		should: [ game player: player1 playsCard: redo ]
		raise: Error
		withMessageText: 'Card cannot be played now'.
]

{ #category : 'tests - redo' }
CardTest >> testRedoHasTheEffectOfTheLastPlayedCardOnAnotherTarget [

	| game board player1 player2 turnOrder die speed redo |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	speed := SpeedCard new.
	redo := RedoCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { speed. InstantCard new. redo. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 2.

	game player: player1 playsCard: speed on: player1.
	game playTurn. "player1 avanza 3"
	game player: player2 playsCard: redo on: player2. "ahora es el turno de player2"
	game playTurn. "player2 avanza 3"

	self assert: (board indexOfPlayer: player1) equals: 4.
	self assert: (board indexOfPlayer: player2) equals: 5.
	self assert: game activeCards size equals: 2.
]

{ #category : 'tests - mercenary' }
CardTest >> testRedoOfAMercenaryCannotHireAShipThatIsAlreadyAMercenary [

	| game board player1 player2 player3 turnOrder die mercenary redo |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	player3 := Player named: 'Player3'.
	mercenary := MercenaryCard new.
	redo := RedoCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2. player3 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { mercenary. redo })
		requiredLaps: 5.

	game player: player1 playsCard: mercenary on: player3.

	self
		should: [ game player: player1 playsCard: redo on: player3 ]
		raise: Error
		withMessageText: 'The ship is already a mercenary'.
	self assert: (player1 cards includes: redo).
]

{ #category : 'tests - redo' }
CardTest >> testRedoOfARedoUsesTheCardThatTheFirstRedoApplied [

	| game board player1 player2 turnOrder die speed acceleration otherSpeed cancellation redo otherRedo |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	speed := SpeedCard new.
	acceleration := AccelerationCard new.
	otherSpeed := SpeedCard new.
	cancellation := CancellationCard new.
	redo := RedoCard new.
	otherRedo := RedoCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { speed. acceleration. cancellation. redo })
		requiredLaps: 5.

	player1 receiveCard: otherSpeed.
	player2 receiveCard: otherRedo.

	game player: player1 playsCard: speed.
	game player: player1 playsCard: acceleration.
	game player: player1 playsCard: otherSpeed.

	game player: player2 playsCard: cancellation on: speed.
	game player: player2 playsCard: redo on: acceleration. "redo de cancellation"
	game player: player2 playsCard: otherRedo on: otherSpeed. "redo de redo: vuelve a ser cancellation"

	self assert: game activeCards isEmpty.
]

{ #category : 'tests - redo' }
CardTest >> testRedoTakesTheNatureOfTheLastPlayedCard [

	| game board player1 player2 turnOrder die speed redo |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	speed := SpeedCard new.
	redo := RedoCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { speed. InstantCard new. redo. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 1.

	game player: player1 playsCard: speed.

	"la ultima carta es permanente y no es el turno de player2"
	self
		should: [ game player: player2 playsCard: redo ]
		raise: Error
		withMessageText: 'Card cannot be played now'.
]

{ #category : 'tests - repeat' }
CardTest >> testRepeatAppliesTheLastEffectToTheChosenPlayer [

	| game board player1 player2 turnOrder die repeat |

	die := MockedDie withSides: 2.
	board := Board withSquares: {
		Square new.
		Square new.
		HyperSpaceJumpSquare new.
		Square new.
		Square new.
		Square new.
		Square new.
		Square new.
		Square new.
		Square new }.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	repeat := RepeatCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { InstantCard new. InstantCard new. repeat. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 1.

	game playTurn. "player1 cae en el HyperSpaceJump y avanza a 7"

	game player: player2 playsCard: repeat on: player2.

	self assert: (board indexOfPlayer: player1) equals: 7.
	self assert: (board indexOfPlayer: player2) equals: 5.
	self assert: player2 shields equals: 2.
]

{ #category : 'tests - repeat' }
CardTest >> testRepeatHasNoEffectIfNobodyRolledTheDice [

	| game board player1 player2 turnOrder die repeat |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	repeat := RepeatCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { InstantCard new. InstantCard new. repeat. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 1.

	game player: player2 playsCard: repeat on: player2.

	self assert: (board indexOfPlayer: player2) equals: 1.
	self assert: player2 shields equals: 3.
]

{ #category : 'tests - repeat' }
CardTest >> testRepeatHasNoEffectIfTheLastSquareHadNoEffect [

	| game board player1 player2 turnOrder die repeat |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	repeat := RepeatCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { InstantCard new. InstantCard new. repeat. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 1.

	game playTurn.

	game player: player2 playsCard: repeat on: player2.

	self assert: (board indexOfPlayer: player2) equals: 1.
	self assert: player2 shields equals: 3.
	self deny: (player2 cards includes: repeat).
]

{ #category : 'tests - mercenary' }
CardTest >> testShipAndItsMercenaryDoNotBattle [

	| game board player1 player2 turnOrder die mercenary |

	die := MockedSequencedDie withSequence: #(3 1).
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	mercenary := MercenaryCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { mercenary. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 4.

	game player: player1 playsCard: mercenary on: player2.

	game playTurn. "player1 cae con su mercenaria"

	self assert: (board indexOfPlayer: player1) equals: 4.
	self assert: (board indexOfPlayer: player2) equals: 4.
	self assert: player1 shields equals: 3.
	self assert: player2 shields equals: 3.
]

{ #category : 'tests - mercenary' }
CardTest >> testShipAndItsMercenaryLoseAShieldWhenLosingABattle [

	| game board player1 player2 player3 turnOrder die mercenary |

	die := MockedSequencedDie withSequence: #(3 5 1 1).
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	player3 := Player named: 'Player3'.
	mercenary := MercenaryCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2. player3 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { mercenary. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 4.
	board place: player3 at: 8.

	game player: player1 playsCard: mercenary on: player3.

	game playTurn. "player1 cae con player2: 1 + 1 de su mercenaria contra 5"

	self assert: (board indexOfPlayer: player1) equals: 1.
	self assert: player1 shields equals: 2.
	self assert: player3 shields equals: 2.
	self assert: (board indexOfPlayer: player3) equals: 8.
	self assert: player2 shields equals: 3.
]

{ #category : 'tests - speed' }
CardTest >> testSpeedCardAlsoIncreasesTheRollInABattle [

	| game board player1 player2 turnOrder die card |

	die := MockedSequencedDie withSequence: #(2 2 2). "sin la carta empatarian"
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	card := SpeedCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { card. InstantCard new. InstantCard new. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 4.

	game player: player1 playsCard: card on: player1.

	game playTurn. "player1 avanza 3 y batalla con player2"

	self assert: (board indexOfPlayer: player1) equals: 4.
	self assert: player1 shields equals: 3.
	self assert: (board indexOfPlayer: player2) equals: 1.
	self assert: player2 shields equals: 2.
]

{ #category : 'tests - speed' }
CardTest >> testSpeedCardIncreasesTheRollOfTheChosenPlayer [

	| game board player1 player2 turnOrder die card |

	die := MockedDie withSides: 2.
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	card := SpeedCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { card. InstantCard new. InstantCard new. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 1.

	game player: player1 playsCard: card on: player2.

	game playTurn.
	game playTurn.

	self assert: (board indexOfPlayer: player1) equals: 3.
	self assert: (board indexOfPlayer: player2) equals: 4.
	self assert: (game activeCards includes: card).
]

{ #category : 'tests - deck' }
CardTest >> testStandardDeckHasAllTheCards [

	| aDeck cards |

	aDeck := Deck standard.

	cards := (1 to: 500) collect: [ :each | aDeck draw ].

	{ SpeedCard. MercenaryCard. AccelerationCard. CancellationCard. RedoCard. RepeatCard } do: [ :aCardType |
		self assert: (cards anySatisfy: [ :each | each isKindOf: aCardType ]) ].
]

{ #category : 'tests - mercenary' }
CardTest >> testTwoShipsCannotHaveTheSameMercenary [

	| game board player1 player2 player3 turnOrder die mercenary otherMercenary |

	die := MockedSequencedDie withSequence: #(1).
	board := Board withAmountOfSquares: 10.

	player1 := Player named: 'Player1'.
	player2 := Player named: 'Player2'.
	player3 := Player named: 'Player3'.
	mercenary := MercenaryCard new.
	otherMercenary := MercenaryCard new.

	turnOrder := TurnOrder withPlayers: { player1. player2. player3 }.

	game := Game
		withBoard: board
		turnOrder: turnOrder
		dice: die
		deck: (MockedDeck withSequence: { mercenary. InstantCard new. otherMercenary. InstantCard new. InstantCard new. InstantCard new })
		requiredLaps: 5.

	board place: player1 at: 1.
	board place: player2 at: 3.
	board place: player3 at: 8.

	game player: player1 playsCard: mercenary on: player3.
	game playTurn. "ahora es el turno de player2"

	self
		should: [ game player: player2 playsCard: otherMercenary on: player3 ]
		raise: Error
		withMessageText: 'The ship is already a mercenary'.
	self assert: (player2 cards includes: otherMercenary).
]
