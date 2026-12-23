Class {
	#name : 'LuiTooltipDecoration',
	#superclass : 'LuiComponentDecoration',
	#category : 'Lcs-WebComponents',
	#package : 'Lcs-WebComponents'
}

{ #category : 'generated method' }
LuiTooltipDecoration class >> decorationName [
	^ #tooltip
]

{ #category : 'generated method' }
LuiTooltipDecoration >> tooltip [
	^ self cachedValue
]

{ #category : 'generated method' }
LuiTooltipDecoration >> tooltip: anObject [
	^ self valueBlock: [ anObject ]
]
