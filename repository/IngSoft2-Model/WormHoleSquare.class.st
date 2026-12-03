"
este es un casillero en el cual si cae la 
nave se trasladará al otro extremo
"
Class {
	#name : 'WormHoleSquare',
	#superclass : 'Square',
	#instVars : [
		'pairedSquare'
	],
	#category : 'IngSoft2-Model-Squares',
	#package : 'IngSoft2-Model',
	#tag : 'Squares'
}

{ #category : 'behavior' }
WormHoleSquare >> applyEffectTo: aPlayer in: aGame [
	aGame place: aPlayer atSquare: pairedSquare.
]

{ #category : 'behavior' }
WormHoleSquare >> applyReversedEffectTo: aPlayer in: aGame [
	aGame movePlayer: aPlayer throughReversedWormHoleFrom: self to: pairedSquare
]

{ #category : 'states' }
WormHoleSquare >> changeStateTo: aState [
	"los dos extremos del agujero cambian juntos"
	state := aState.
	pairedSquare ifNotNil: [ pairedSquare setState: aState ]
]

{ #category : 'testing' }
WormHoleSquare >> hasEffect [
	^ true
]

{ #category : 'setting holes' }
WormHoleSquare >> pairWith: anotherWormHole [
	pairedSquare := anotherWormHole.
	anotherWormHole setPair: self.
]

{ #category : 'accessing' }
WormHoleSquare >> pairedSquare [
	^ pairedSquare
]

{ #category : 'setting holes' }
WormHoleSquare >> setPair: aWormHole [
	pairedSquare := aWormHole.
]

{ #category : 'states' }
WormHoleSquare >> setState: aState [
	state := aState
]
