"
Mesa de cartas: las cartas permanentes que estan en juego y la ultima carta jugada.
Sabe lo que las cartas en juego aportan (bonus de tirada, mercenarias y protectoras).
"
Class {
	#name : 'CardTable',
	#superclass : 'Object',
	#instVars : [
		'activeCards',
		'lastPlayedCard'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'cards' }
CardTable >> activate: aCard [

	activeCards add: aCard.
]

{ #category : 'accessing' }
CardTable >> activeCards [

	^ activeCards copy
]

{ #category : 'cards' }
CardTable >> deactivate: aCard [

	(activeCards includes: aCard) ifFalse: [
		Error signal: 'The card is not active' ].
	activeCards remove: aCard.
	aCard cancel.
]

{ #category : 'testing' }
CardTable >> hasActiveCards [

	^ activeCards notEmpty
]

{ #category : 'initialization' }
CardTable >> initialize [

	super initialize.
	activeCards := OrderedCollection new.
]

{ #category : 'testing' }
CardTable >> isMercenary: aPlayer among: players [

	^ players anySatisfy: [ :each |
		(self mercenariesOf: each) includes: aPlayer
	]
]

{ #category : 'accessing' }
CardTable >> lastPlayedCard [

	^ lastPlayedCard
]

{ #category : 'accessing' }
CardTable >> mercenariesOf: aPlayer [

	^ activeCards inject: OrderedCollection new into: [ :mercenaries :aCard |
		mercenaries addAll: (aCard mercenariesOf: aPlayer); yourself
	]
]

{ #category : 'accessing' }
CardTable >> protectorsOf: aPlayer [

	^ activeCards inject: OrderedCollection new into: [ :protectors :aCard |
		protectors addAll: (aCard protectorsOf: aPlayer); yourself
	]
]

{ #category : 'cards' }
CardTable >> rememberPlayed: aCard [

	lastPlayedCard := aCard.
]

{ #category : 'accessing' }
CardTable >> rollBonusFor: aPlayer [

	^ activeCards
		inject: 0
		into: [ :total :aCard | total + (aCard rollBonusFor: aPlayer) ]
]
