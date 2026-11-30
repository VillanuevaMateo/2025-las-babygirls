"
Distancia en el tablero. Se puede expresar en parsecs o en años luz (1 parsec = 3 años luz).
"
Class {
	#name : 'Distance',
	#superclass : 'Object',
	#instVars : [
		'parsecs'
	],
	#category : 'IngSoft2-Model-Board',
	#package : 'IngSoft2-Model',
	#tag : 'Board'
}

{ #category : 'instance creation' }
Distance class >> lightYears: aNumber [

	^ self new initializeWithParsecs: aNumber / 3
]

{ #category : 'instance creation' }
Distance class >> parsecs: aNumber [

	^ self new initializeWithParsecs: aNumber
]

{ #category : 'converting' }
Distance >> asParsecs [

	^ parsecs
]

{ #category : 'initialization' }
Distance >> initializeWithParsecs: aNumber [

	parsecs := aNumber.
]
