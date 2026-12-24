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
LuiModelWidgetAttributes >> hasOnChangeAttribute [
	^ self hasAttribute: LuiOnChangeAttribute attributeName
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> hasOnInvalidAttribute [
	^ self hasAttribute: LuiOnInvalidAttribute attributeName
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> hasReadOnlyAttribute [
	^ self hasAttribute: LuiReadOnlyAttribute attributeName
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> onChange [
	self hasOnChangeAttribute ifFalse: [ ^ nil ].
	^ self onChangeAttribute attributeValue
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> onChange: anObject [
	self onChangeAttribute onChange: anObject
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> onChangeAttribute [
	^ self lazyInitializedAttribute: LuiOnChangeAttribute
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> onInvalid [
	self hasOnInvalidAttribute ifFalse: [ ^ nil ].
	^ self onInvalidAttribute attributeValue
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> onInvalid: anObject [
	self onInvalidAttribute onInvalid: anObject
]

{ #category : 'generated method' }
LuiModelWidgetAttributes >> onInvalidAttribute [
	^ self lazyInitializedAttribute: LuiOnInvalidAttribute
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
