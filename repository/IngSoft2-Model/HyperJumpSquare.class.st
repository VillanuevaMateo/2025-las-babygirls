"
HyperJump.
○ Move the ship M parsecs forward.
○ Each time a ship lands here it uses the next value of the list, always from highest to lowest. When all values are used, the list resets.
"
Class {
	#name : 'HyperJumpSquare',
	#superclass : 'Square',
	#instVars : [
		'parsecValues',
		'currentIndex'
	],
	#category : 'IngSoft2-Model-Squares',
	#package : 'IngSoft2-Model',
	#tag : 'Squares'
}

{ #category : 'initialization' }
HyperJumpSquare class >> withDistances: aCollection [

	^ self withParsecValues: (aCollection collect: [ :each | each asParsecs ])
]

{ #category : 'initialization' }
HyperJumpSquare class >> withParsecValues: aCollection [

	aCollection isEmpty ifTrue: [
		Error signal: 'The hyper jump must have at least one parsec value' ].
	^ self new initializeWithParsecValues: aCollection
]

{ #category : 'behavior' }
HyperJumpSquare >> applyEffectTo: aPlayer in: aGame [

	| parsecs steps |

	parsecs := self nextParsecValue.

	steps := aGame stepsForParsecs: parsecs.

	aGame movePlayer: aPlayer by: steps
]

{ #category : 'behavior' }
HyperJumpSquare >> applyReversedEffectTo: aPlayer in: aGame [

	| parsecs steps |

	parsecs := self nextParsecValue.

	steps := aGame stepsForParsecs: parsecs.

	aGame movePlayer: aPlayer by: steps negated
]

{ #category : 'testing' }
HyperJumpSquare >> hasEffect [
	^ true
]

{ #category : 'initialization' }
HyperJumpSquare >> initializeWithParsecValues: aCollection [
	parsecValues := aCollection asSortedCollection: [ :a :b | a >= b ].
	currentIndex := 1.
]

{ #category : 'accessing' }
HyperJumpSquare >> nextParsecValue [

	| value |

	value := parsecValues at: currentIndex.

	currentIndex := currentIndex + 1.
	currentIndex > parsecValues size ifTrue: [
		currentIndex := 1
	].

	^ value
]

{ #category : 'accessing' }
HyperJumpSquare >> parsecValues [
	^ parsecValues
]
