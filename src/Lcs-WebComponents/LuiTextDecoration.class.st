Class {
	#name : 'LuiTextDecoration',
	#superclass : 'LuiComponentDecoration',
	#category : 'Lcs-WebComponents-Decorations',
	#package : 'Lcs-WebComponents',
	#tag : 'Decorations'
}

{ #category : 'constants' }
LuiTextDecoration class >> decorationName [
	^ 'text'
]

{ #category : 'decoration' }
LuiTextDecoration >> text [
	^ self isCacheDisabled
		ifTrue: [ self _decorationValue ]
		ifFalse: [ self cachedValue ]
]

{ #category : 'decoration' }
LuiTextDecoration >> text: aStringOrBlock [
	(aStringOrBlock isString) 
		ifTrue: [ 
			self beCacheEnabled.
			self valueBlock: [ aStringOrBlock ] ]
		ifFalse: [ 
			self beCacheDisabled.
			self valueBlock: aStringOrBlock ]
]
