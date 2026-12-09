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

{ #category : 'cards' }
Game >> applyEffectOf: aSquare to: aPlayer [

	aSquare resolveEffectFor: aPlayer in: self
]

{ #category : 'validation' }
Game >> assertIsInGame: aPlayer [

	(self players includes: aPlayer) ifFalse: [
		Error signal: 'The player is not in the game' ]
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

	(Combat
		of: aPlayer
		against: (board playersWith: aPlayer)
		in: self
		using: cardTable) resolve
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
