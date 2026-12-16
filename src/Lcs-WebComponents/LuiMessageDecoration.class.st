Class {
	#name : 'LuiMessageDecoration',
	#superclass : 'LuiComponentDecoration',
	#category : 'Lcs-WebComponents-Decorations',
	#package : 'Lcs-WebComponents',
	#tag : 'Decorations'
}

{ #category : 'defaults' }
LuiMessageDecoration class >> decorationName [
	^ 'message'
]

{ #category : 'error messages' }
LuiMessageDecoration class >> newNamed: aString [ 
	^ self new
		initializeNamed: aString;
		yourself
]

{ #category : 'error messages' }
LuiMessageDecoration >> initializeNamed: aString [ 
	self decorationName: aString
]

{ #category : 'decoration' }
LuiMessageDecoration >> text [
	^ self isCacheDisabled
		ifTrue: [ self _decorationValue ]
		ifFalse: [ self cachedValue ]
]

{ #category : 'decoration' }
LuiMessageDecoration >> text: aStringOrBlock [
	(aStringOrBlock isString) 
		ifTrue: [ 
			self beCacheEnabled.
			self valueBlock: [ aStringOrBlock ] ]
		ifFalse: [ 
			self beCacheDisabled.
			self valueBlock: aStringOrBlock ]
]
