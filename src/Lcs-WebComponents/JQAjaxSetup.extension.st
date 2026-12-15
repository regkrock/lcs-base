Extension { #name : 'JQAjaxSetup' }

{ #category : '*Lcs-WebComponents' }
JQAjaxSetup >> lcsCondition: anObject [
	anObject isNil ifTrue: [ ^ self ].
	self condition: anObject
]

{ #category : '*Lcs-WebComponents' }
JQAjaxSetup >> lcsOnError: anObject [
	anObject isNil ifTrue: [ ^ self ].
	self onError: anObject
]

{ #category : '*Lcs-WebComponents' }
JQAjaxSetup >> lcsOnSuccess: anObject [
	anObject isNil ifTrue: [ ^ self ].
	self onSuccess: anObject
]
