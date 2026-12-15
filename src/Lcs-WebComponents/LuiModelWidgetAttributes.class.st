Class {
	#name : 'LuiModelWidgetAttributes',
	#superclass : 'LuiComponentAttributes',
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'commands' }
LuiModelWidgetAttributes >> beReadOnly [
	self readOnly: true
]

{ #category : 'testing' }
LuiModelWidgetAttributes >> hasNameAttribute [
	^ self hasAttribute: LuiRequiredAttribute attributeName
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> hasReadOnlyAttribute [
	^ self hasAttribute: LuiReadOnlyAttribute attributeName
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> readOnly [
	self hasReadOnlyAttribute ifFalse: [ ^ nil ].
	^ self readOnlyAttribute attributeValue
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> readOnly: anObject [
	self readOnlyAttribute readOnly: anObject
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> readOnlyAttribute [
	^ self lazyInitializedAttribute: LuiReadOnlyAttribute
]

{ #category : 'attributes - accessing' }
LuiModelWidgetAttributes >> required [
	^ self requiredAttribute required
]

{ #category : 'attributes - accessing' }
LuiModelWidgetAttributes >> required: anObject [
	self requiredAttribute required: anObject
]
