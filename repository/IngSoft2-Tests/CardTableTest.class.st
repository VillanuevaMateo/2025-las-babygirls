Class {
	#name : 'CardTableTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests-Cards-Tests',
	#package : 'IngSoft2-Tests',
	#tag : 'Cards-Tests'
}

{ #category : 'asserting' }
CardTableTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
			self assert: (error messageText) equals:
				errorMessage ]
]

{ #category : 'tests' }
CardTableTest >> testActivatedCardIsInPlay [

	| aCardTable aCard |

	aCardTable := CardTable new.
	aCard := AccelerationCard new.

	aCardTable activate: aCard.

	self assert: (aCardTable activeCards includes: aCard).
	self assert: aCardTable hasActiveCards.
]

{ #category : 'tests' }
CardTableTest >> testCannotDeactivateACardThatIsNotInPlay [

	| aCardTable |

	aCardTable := CardTable new.

	self
		should: [ aCardTable deactivate: AccelerationCard new ]
		raise: Error
		withMessageText: 'The card is not active'.
]

{ #category : 'tests' }
CardTableTest >> testDeactivatedCardIsNoLongerInPlay [

	| aCardTable aCard |

	aCardTable := CardTable new.
	aCard := AccelerationCard new.

	aCardTable activate: aCard.
	aCardTable deactivate: aCard.

	self deny: (aCardTable activeCards includes: aCard).
	self deny: aCardTable hasActiveCards.
]

{ #category : 'tests' }
CardTableTest >> testNewCardTableHasNoActiveCardsAndNoLastPlayedCard [

	| aCardTable |

	aCardTable := CardTable new.

	self assert: aCardTable activeCards isEmpty.
	self assert: aCardTable lastPlayedCard isNil.
]

{ #category : 'tests' }
CardTableTest >> testRemembersTheLastPlayedCard [

	| aCardTable aCard anotherCard |

	aCardTable := CardTable new.
	aCard := AccelerationCard new.
	anotherCard := CancellationCard new.

	aCardTable rememberPlayed: aCard.
	aCardTable rememberPlayed: anotherCard.

	self assert: aCardTable lastPlayedCard equals: anotherCard.
]

{ #category : 'tests' }
CardTableTest >> testRollBonusIsTheSumOfTheActiveCardsBonuses [

	| aCardTable aPlayer |

	aCardTable := CardTable new.
	aPlayer := Player named: 'Player 1'.

	aCardTable activate: AccelerationCard new.
	aCardTable activate: AccelerationCard new.

	self assert: (aCardTable rollBonusFor: aPlayer) equals: 2.
]
