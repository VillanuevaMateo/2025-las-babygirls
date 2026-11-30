"
Acceleration. Permanent card.
○ Increases by 1 the total roll of every ship.
"
Class {
	#name : 'AccelerationCard',
	#superclass : 'PermanentCard',
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'behavior' }
AccelerationCard >> rollBonusFor: aPlayer [

	^ 1
]
