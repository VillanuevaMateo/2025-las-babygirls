"
El casillero aplica su efecto invertido (carta Reversal).
"
Class {
	#name : 'ReversedSquareState',
	#superclass : 'SquareState',
	#category : 'IngSoft2-Model-Squares',
	#package : 'IngSoft2-Model',
	#tag : 'Squares'
}

{ #category : 'behavior' }
ReversedSquareState >> apply: aSquare to: aPlayer in: aGame [

	aSquare applyReversedEffectTo: aPlayer in: aGame
]

{ #category : 'states' }
ReversedSquareState >> reversed [

	^ NormalSquareState new
]
