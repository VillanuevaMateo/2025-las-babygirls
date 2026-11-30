"
knows the distribution assigned for each type of square
"
Class {
	#name : 'SquareDistribution',
	#superclass : 'Object',
	#instVars : [
		'wormHolePositions'
	],
	#category : 'IngSoft2-Model-Squares',
	#package : 'IngSoft2-Model',
	#tag : 'Squares'
}

{ #category : 'initialization' }
SquareDistribution class >> withWormHoleAt: aPosition and: anotherPosition [

	aPosition = anotherPosition ifTrue: [
		Error signal: 'The ends of the wormhole must be different' ].
	^ self new initializeWithWormHoleAt: aPosition and: anotherPosition.
]

{ #category : 'behavior' }
SquareDistribution >> generateSquares: amount [

	| squares wormHoleA wormHoleB positions |

	squares := OrderedCollection new.

	amount timesRepeat: [
		squares add: self randomSquare
	].

	"crear wormholes"
	wormHoleA := WormHoleSquare new.
	wormHoleB := WormHoleSquare new.
	wormHoleA pairWith: wormHoleB.

	"elegir dos posiciones distintas"
	positions := self wormHolePositionsIn: amount.

	squares at: positions first put: wormHoleA.
	squares at: positions second put: wormHoleB.

	^ squares
]

{ #category : 'initialization' }
SquareDistribution >> initializeWithWormHoleAt: aPosition and: anotherPosition [

	wormHolePositions := { aPosition. anotherPosition }.
]

{ #category : 'behavior' }
SquareDistribution >> randomSquare [

	| roll |

	roll := Random new next. "0 to 1"

	roll < 0.02 ifTrue: [ ^ AtomicBombSquare new ].
	roll < 0.10 ifTrue: [ ^ HyperJumpSquare withParsecValues: #(8 4 2) ].
	roll < 0.20 ifTrue: [ ^ MoonWalkSquare withSteps: (1 to: 5) atRandom ].
	roll < 0.36 ifTrue: [ ^ HyperSpaceJumpSquare new ].
	roll < 0.52 ifTrue: [ ^ BlackHoleSquare new ].
	roll < 0.62 ifTrue: [ ^ CardSquare new ].

	^ Square new
]

{ #category : 'behavior' }
SquareDistribution >> randomTwoDistinctPositionsIn: amount [

	| first second random |

	random := Random new.

	first := random nextInteger: amount.

	second := first.
	[ second = first ] whileTrue: [
		second := random nextInteger: amount
	].

	^ { first. second }
]

{ #category : 'behavior' }
SquareDistribution >> wormHolePositionsIn: amount [

	wormHolePositions ifNil: [
		^ self randomTwoDistinctPositionsIn: amount ].

	(wormHolePositions allSatisfy: [ :each | each between: 1 and: amount ])
		ifFalse: [
			Error signal: 'The ends of the wormhole must be inside the board' ].

	^ wormHolePositions
]
