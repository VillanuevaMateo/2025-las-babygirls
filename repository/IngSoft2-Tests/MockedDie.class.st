"
This die is mocked. Test purposes.
"
Class {
	#name : 'MockedDie',
	#superclass : 'Die',
	#category : 'IngSoft2-Tests-Mocks',
	#package : 'IngSoft2-Tests',
	#tag : 'Mocks'
}

{ #category : 'behavior' }
MockedDie >> roll [

	^ sides.
]
