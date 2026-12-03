"
El casillero aplica su efecto de siempre.
"
Class {
	#name : 'NormalSquareState',
	#superclass : 'SquareState',
	#category : 'IngSoft2-Model-Squares',
	#package : 'IngSoft2-Model',
	#tag : 'Squares'
}

{ #category : 'behavior' }
NormalSquareState >> apply: aSquare to: aPlayer in: aGame [

	aSquare applyEffectTo: aPlayer in: aGame
]

{ #category : 'states' }
NormalSquareState >> reversed [

	^ ReversedSquareState new
]
