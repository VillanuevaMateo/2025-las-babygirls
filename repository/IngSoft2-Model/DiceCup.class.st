"
Cubilete con los M dados de la partida. Cada dado puede tener distinta cantidad de caras.
"
Class {
	#name : 'DiceCup',
	#superclass : 'Object',
	#instVars : [
		'dice'
	],
	#category : 'IngSoft2-Model-Die',
	#package : 'IngSoft2-Model',
	#tag : 'Die'
}

{ #category : 'initialization' }
DiceCup class >> withDice: aCollection [

	aCollection isEmpty ifTrue: [
		Error signal: 'The dice cup must have at least one die' ].
	^ self new initializeWithDice: aCollection.
]

{ #category : 'initialize' }
DiceCup >> initializeWithDice: aCollection [

	dice := aCollection.
]

{ #category : 'behavior' }
DiceCup >> roll [

	^ dice sum: [ :aDie | aDie roll ]
]
