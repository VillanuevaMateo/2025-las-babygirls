"
Estado de un casillero: decide si al caer se aplica su efecto normal o el invertido (State).
"
Class {
	#name : 'SquareState',
	#superclass : 'Object',
	#category : 'IngSoft2-Model-Squares',
	#package : 'IngSoft2-Model',
	#tag : 'Squares'
}

{ #category : 'behavior' }
SquareState >> apply: aSquare to: aPlayer in: aGame [

	self subclassResponsibility
]

{ #category : 'states' }
SquareState >> reversed [

	self subclassResponsibility
]
