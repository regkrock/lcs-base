Class {
	#name : 'LuiClosedRangeInputAttributes',
	#superclass : 'LuiSteppedInputAttributes',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'rendering' }
LuiClosedRangeInputAttributes >> attributesWithNonNilCachedValue [
	^ self attributes select: [ :each | each cachedValue notNil ]
]

{ #category : 'testing' }
LuiClosedRangeInputAttributes >> isReadOnly [
	self hasReadOnlyAttribute ifFalse: [ ^ false ].
	^ self readOnlyAttribute readOnly
]

{ #category : 'testing' }
LuiClosedRangeInputAttributes >> isRequired [
	self hasRequiredAttribute ifFalse: [ ^ false ].
	^ self requiredAttribute isRequired
]
