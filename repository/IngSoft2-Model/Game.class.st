"
Responsible for managing the game at a level of abstraction
"
Class {
	#name : 'Game',
	#superclass : 'Object',
	#instVars : [
		'board',
		'turnOrder',
		'dice',
		'deck',
		'cardTable',
		'lastLandedSquare',
		'state',
		'requiredLaps'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'initialization' }
Game class >> withBoard: aBoard turnOrder: aTurnOrder dice: aDice deck: aDeck requiredLaps: aNumber [

	^self new initializeWithBoard: aBoard turnOrder: aTurnOrder dice: aDice deck: aDeck requiredLaps: aNumber.
]

{ #category : 'initialization' }
Game class >> withBoard: aBoard turnOrder: aTurnOrder dice: aDice requiredLaps: aNumber [

	^self withBoard: aBoard turnOrder: aTurnOrder dice: aDice deck: Deck standard requiredLaps: aNumber.
]

{ #category : 'cards' }
Game >> activate: aCard [

	cardTable activate: aCard.
]

{ #category : 'cards' }
Game >> activeCards [

	^ cardTable activeCards
]

{ #category : 'combats' }
Game >> applyCombatLossTo: aPlayer [

	| protector |

	"pierde el escudo la primera protectora que no este penalizada"
	protector := (cardTable protectorsOf: aPlayer)
		detect: [ :each | each shields > 0 ]
		ifNone: [ nil ].

	protector
		ifNil: [ aPlayer loseShield ]
		ifNotNil: [
			protector loseShield.
			protector shields = 0 ifTrue: [ self sendToStart: protector ] ].

	board place: aPlayer at: 1.

	(cardTable mercenariesOf: aPlayer) do: [ :each |
		each loseShield
	].
]

{ #category : 'cards' }
Game >> applyEffectOf: aSquare to: aPlayer [

	aSquare resolveEffectFor: aPlayer in: self
]

{ #category : 'combats' }
Game >> areAllies: aPlayer and: anotherPlayer [

	^ ((cardTable mercenariesOf: aPlayer) includes: anotherPlayer)
		or: [ (cardTable mercenariesOf: anotherPlayer) includes: aPlayer ]
]

{ #category : 'validation' }
Game >> assertIsInGame: aPlayer [

	(self players includes: aPlayer) ifFalse: [
		Error signal: 'The player is not in the game' ]
]

{ #category : 'combats' }
Game >> battleRollFor: aPlayer [

	^ (self rollFor: aPlayer) + ((cardTable mercenariesOf: aPlayer)
		inject: 0
		into: [ :total :each | total + (self rollFor: each) ])
]

{ #category : 'accessing' }
Game >> checkWinner: aPlayer [

	aPlayer laps >= requiredLaps ifTrue: [
		state := GameFinished withWinner: aPlayer
	]
]

{ #category : 'accessing' }
Game >> currentPlayer [

	^ turnOrder currentPlayer
]

{ #category : 'cards' }
Game >> deactivate: aCard [

	cardTable deactivate: aCard.
]

{ #category : 'cards' }
Game >> dealInitialCards [

	self players do: [ :each |
		2 timesRepeat: [ self giveCardTo: each ]
	].
]

{ #category : 'cards' }
Game >> discardRandomCardOf: aPlayer [

	aPlayer discardRandomCard.
]

{ #category : 'cards' }
Game >> giveCardTo: aPlayer [

	aPlayer receiveCard: deck draw.
]

{ #category : 'accessing' }
Game >> hasWinner [

	^ state hasWinner
]

{ #category : 'initialization' }
Game >> initializeWithBoard: aBoard turnOrder: aTurnOrder dice: aDice deck: aDeck requiredLaps: laps [

	board := aBoard.
	turnOrder := aTurnOrder.
	dice := aDice.
	deck := aDeck.
	requiredLaps := laps.
	cardTable := CardTable new.
	state := GameInProgress new.
	
	self dealInitialCards.
]

{ #category : 'cards' }
Game >> isMercenary: aPlayer [

	^ cardTable isMercenary: aPlayer among: self players
]

{ #category : 'accessing' }
Game >> lapsOf: aPlayer [

	self assertIsInGame: aPlayer.
	^ aPlayer laps
]

{ #category : 'cards' }
Game >> lastPlayedCard [

	^ cardTable lastPlayedCard
]

{ #category : 'moving players' }
Game >> movePlayer: aPlayer by: steps [
	board movePlayer: aPlayer by: steps.
]

{ #category : 'moving players' }
Game >> movePlayer: aPlayer throughReversedWormHoleFrom: aWormHole to: anotherWormHole [

	| from to |

	from := board indexOf: aWormHole.
	to := board indexOf: anotherWormHole.

	"del extremo de abajo se va al de arriba de la vuelta anterior"
	to > from ifTrue: [
		aPlayer laps = 0 ifTrue: [ ^ self sendToStart: aPlayer ].
		^ self movePlayer: aPlayer by: to - from - board size ].

	"del extremo de arriba se va al de abajo de la vuelta siguiente"
	self movePlayer: aPlayer by: to - from + board size
]

{ #category : 'moving players' }
Game >> performMoveFor: aPlayer [

	| steps landingSquare |

	steps := self rollFor: aPlayer.

	board movePlayer: aPlayer by: steps.

	landingSquare := aPlayer currentSquare.
	self resolveLandingOf: aPlayer.

	"si el efecto deja a la nave en el mismo casillero, no se batalla"
	(landingSquare hasEffect and: [ aPlayer currentSquare = landingSquare ])
		ifTrue: [ ^ self ].

	self resolveCombatFor: aPlayer.
]

{ #category : 'moving players' }
Game >> place: aPlayer atSquare: aSquare [
	board place: aPlayer atSquare: aSquare
]

{ #category : 'play turn' }
Game >> playNextTurnWith: anAction [

	| currentPlayer |

	currentPlayer := turnOrder next.

	currentPlayer hasTurnsToSkip ifTrue: [
		currentPlayer skipTurn.
		^ self
	].

	anAction executeFor: currentPlayer in: self.

	self checkWinner: currentPlayer.
]

{ #category : 'play turn' }
Game >> playTurn [

	self playTurnWith: MoveAction new.
]

{ #category : 'play turn' }
Game >> playTurnWith: anAction [

	state playTurnWith: anAction in: self.
]

{ #category : 'ranking' }
Game >> player: aPlayer isAheadOf: anotherPlayer [

	aPlayer laps ~= anotherPlayer laps ifTrue: [
		^ aPlayer laps > anotherPlayer laps ].

	(self positionOf: aPlayer) ~= (self positionOf: anotherPlayer) ifTrue: [
		^ (self positionOf: aPlayer) > (self positionOf: anotherPlayer) ].

	"empate: va primero el que juega antes"
	^ (self players indexOf: aPlayer) < (self players indexOf: anotherPlayer)
]

{ #category : 'cards' }
Game >> player: aPlayer playsCard: aCard [

	self player: aPlayer playsCard: aCard on: aPlayer.
]

{ #category : 'cards' }
Game >> player: aPlayer playsCard: aCard on: aTarget [

	(aCard canBePlayedBy: aPlayer in: self)
		ifFalse: [ self error: 'Card cannot be played now' ].
	aCard validateTarget: aTarget playedBy: aPlayer in: self.

	aPlayer playCard: aCard.
	aCard applyTo: self playedBy: aPlayer on: aTarget.
	cardTable rememberPlayed: aCard playedCard.
]

{ #category : 'accessing' }
Game >> players [
	^ turnOrder players
]

{ #category : 'accessing' }
Game >> positionOf: aPlayer [

	self assertIsInGame: aPlayer.
	^ board indexOfPlayer: aPlayer
]

{ #category : 'ranking' }
Game >> rankOf: aPlayer [

	self assertIsInGame: aPlayer.
	^ self ranking indexOf: aPlayer
]

{ #category : 'ranking' }
Game >> ranking [

	^ (self players asSortedCollection: [ :aPlayer :anotherPlayer |
		self player: aPlayer isAheadOf: anotherPlayer ]) asArray
]

{ #category : 'cards' }
Game >> repeatLastEffectOn: aPlayer [

	lastLandedSquare ifNil: [ ^ self ].
	self applyEffectOf: lastLandedSquare to: aPlayer.
]

{ #category : 'combats' }
Game >> resolveCombatFor: aPlayer [

	| playersHere rolls minRoll losers |

	"una nave no batalla con sus aliadas (sus mercenarias o de quien es mercenaria)"
	playersHere := aPlayer currentSquare players reject: [ :each |
		each ~= aPlayer and: [ self areAllies: aPlayer and: each ]
	].

	playersHere size <= 1 ifTrue: [ ^ self ].

	rolls := playersHere collect: [ :each |
		each -> (self battleRollFor: each)
	].

	minRoll := (rolls collect: [ :assoc | assoc value ]) min.

	losers := rolls select: [ :assoc |
		assoc value = minRoll
	].

	losers do: [ :assoc |
		self applyCombatLossTo: assoc key
	].
]

{ #category : 'moving players' }
Game >> resolveLandingOf: aPlayer [
	lastLandedSquare := aPlayer currentSquare.
	self applyEffectOf: lastLandedSquare to: aPlayer
]

{ #category : 'rolling' }
Game >> rollFor: aPlayer [

	^ dice roll + (cardTable rollBonusFor: aPlayer)
]

{ #category : 'moving players' }
Game >> sendToStart: aPlayer [
	board place: aPlayer at: 1
]

{ #category : 'accessing' }
Game >> state [

	^ state
]

{ #category : 'calculate parsecs' }
Game >> stepsForParsecs: parsecs [
	^ board stepsForParsecs: parsecs
]

{ #category : 'accessing' }
Game >> winner [

	^ state winner
]
