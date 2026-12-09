"
Batalla en un casillero: la nave que llega batalla contra las que estan ahi (menos sus aliadas).
Tira cada nave (con la ayuda de sus mercenarias) y las que sacan el minimo pierden.
"
Class {
	#name : 'Combat',
	#superclass : 'Object',
	#instVars : [
		'player',
		'playersHere',
		'game',
		'cardTable'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'instance creation' }
Combat class >> of: aPlayer against: players in: aGame using: aCardTable [

	^ self new initializeOf: aPlayer against: players in: aGame using: aCardTable
]

{ #category : 'combats' }
Combat >> applyLossTo: aPlayer [

	| protector |

	"pierde el escudo la primera protectora que no este penalizada"
	protector := (cardTable protectorsOf: aPlayer)
		detect: [ :each | each shields > 0 ]
		ifNone: [ nil ].

	protector
		ifNil: [ aPlayer loseShield ]
		ifNotNil: [
			protector loseShield.
			protector shields = 0 ifTrue: [ game sendToStart: protector ] ].

	game sendToStart: aPlayer.

	(cardTable mercenariesOf: aPlayer) do: [ :each |
		each loseShield
	].
]

{ #category : 'combats' }
Combat >> areAllies: aPlayer and: anotherPlayer [

	^ ((cardTable mercenariesOf: aPlayer) includes: anotherPlayer)
		or: [ (cardTable mercenariesOf: anotherPlayer) includes: aPlayer ]
]

{ #category : 'combats' }
Combat >> battleRollFor: aPlayer [

	^ (game rollFor: aPlayer) + ((cardTable mercenariesOf: aPlayer)
		inject: 0
		into: [ :total :each | total + (game rollFor: each) ])
]

{ #category : 'initialization' }
Combat >> initializeOf: aPlayer against: players in: aGame using: aCardTable [

	player := aPlayer.
	playersHere := players.
	game := aGame.
	cardTable := aCardTable.
]

{ #category : 'combats' }
Combat >> resolve [

	| fighters rolls minRoll losers |

	"una nave no batalla con sus aliadas (sus mercenarias o de quien es mercenaria)"
	fighters := playersHere reject: [ :each |
		each ~= player and: [ self areAllies: player and: each ]
	].

	fighters size <= 1 ifTrue: [ ^ self ].

	rolls := fighters collect: [ :each |
		each -> (self battleRollFor: each)
	].

	minRoll := (rolls collect: [ :assoc | assoc value ]) min.

	losers := rolls select: [ :assoc |
		assoc value = minRoll
	].

	losers do: [ :assoc |
		self applyLossTo: assoc key
	].
]
