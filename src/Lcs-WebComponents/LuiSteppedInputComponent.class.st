Class {
	#name : 'LuiSteppedInputComponent',
	#superclass : 'LuiAbstractTextAreaComponent',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'testing' }
LuiSteppedInputComponent class >> isAbstract [ 
	^ self == LuiSteppedInputComponent
]

{ #category : 'initialize' }
LuiSteppedInputComponent >> componentAttributesClass [
	^ LuiSteppedInputAttributes
]

{ #category : 'callbacks' }
LuiSteppedInputComponent >> decode: value [
	^ self codec decode: value
]

{ #category : 'error messages' }
LuiSteppedInputComponent >> greaterThanMaximumErrorMessage [
	^ self componentDecorations greaterThanMaximumErrorMessage
]

{ #category : 'error messages' }
LuiSteppedInputComponent >> greaterThanMaximumErrorMessage: aString [
	^ self componentDecorations greaterThanMaximumErrorMessage: aString
]

{ #category : 'error messages' }
LuiSteppedInputComponent >> inputErrorMessage [
	(self min isNil and: [ self max isNil ]) ifTrue: [ ^ '' ].
	self max isNil
		ifTrue: [ ^ self greaterThanMaximumErrorMessage expandMacrosWith: self minString ].
	self min isNil
		ifTrue: [ ^ self lessThanMinimumErrorMessage expandMacrosWith: self maxString ].
	^ self outsideOfRangeErrorMessage
		expandMacrosWith: self minString
		with: self maxString
]

{ #category : 'error messages' }
LuiSteppedInputComponent >> lessThanMinimumErrorMessage [
	^ self componentDecorations lessThanMinimumErrorMessage
]

{ #category : 'error messages' }
LuiSteppedInputComponent >> lessThanMinimumErrorMessage: aString [
	^ self componentDecorations lessThanMinimumErrorMessage: aString
]

{ #category : 'attributes - accessing' }
LuiSteppedInputComponent >> max [
	^ self attributes max
]

{ #category : 'attributes - accessing' }
LuiSteppedInputComponent >> max: anInteger [
	self attributes max: anInteger
]

{ #category : 'rendering' }
LuiSteppedInputComponent >> maxString [
	^ (self max ifNil: [ ^ 'maxIsNil']) asString
]

{ #category : 'attributes - accessing' }
LuiSteppedInputComponent >> min [
	^ self attributes min
]

{ #category : 'attributes - accessing' }
LuiSteppedInputComponent >> min: anInteger [
	self attributes min: anInteger
]

{ #category : 'rendering' }
LuiSteppedInputComponent >> minString [
	^ (self min ifNil: [ ^ 'minIsNil']) asString
]

{ #category : 'error messages' }
LuiSteppedInputComponent >> outsideOfRangeErrorMessage [
	^ self componentDecorations outsideOfRangeErrorMessage
]

{ #category : 'error messages' }
LuiSteppedInputComponent >> outsideOfRangeErrorMessage: aString [
	^ self componentDecorations outsideOfRangeErrorMessage: aString
]

{ #category : 'attributes   - accessing' }
LuiSteppedInputComponent >> step [
	^ self attributes step
]

{ #category : 'attributes   - accessing' }
LuiSteppedInputComponent >> step: anInteger [
	self attributes step: anInteger
]
