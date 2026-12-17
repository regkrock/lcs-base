Class {
	#name : 'LcsStringSlot',
	#superclass : 'LcsBaseSmalltalkObjectSlot',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'as yet unclassified' }
LcsStringSlot >> beAllowInitialNull [
	super beAllowInitialNull.
	self slotTypeRules first slotType: String.
	self validationRules first nullInstance: ''
]

{ #category : 'as yet unclassified' }
LcsStringSlot >> beAllowNull [
	super beAllowNull.
	self slotTypeRules first slotType: String.
	self validationRules first nullInstance: ''
]

{ #category : 'defaults' }
LcsStringSlot >> defaultInitialValueBlock [
	^ [ :parentDomainObject :slot | self typeClass new ]
]

{ #category : 'testing' }
LcsStringSlot >> isNullObject: anObject [ 
	^ anObject isString and: [ anObject isEmpty ]
]

{ #category : 'properties' }
LcsStringSlot >> maxLength [
	^ self propertyAt: #'maxLength' ifAbsent: [ nil ]
]

{ #category : 'properties' }
LcsStringSlot >> maxLength: anInteger [
	self propertyAt: #'maxLength' put: anInteger
]

{ #category : 'properties' }
LcsStringSlot >> minLength [
	^ self propertyAt: #'minLength' ifAbsent: [ nil ]
]

{ #category : 'properties' }
LcsStringSlot >> minLength: anInteger [
	self propertyAt: #'minLength' put: anInteger
]

{ #category : 'properties' }
LcsStringSlot >> pattern [
	^ self propertyAt: #'pattern' ifAbsent: [ nil ]
]

{ #category : 'properties' }
LcsStringSlot >> pattern: aRexexString [
	self propertyAt: #'pattern' put: aRexexString
]

{ #category : 'configuration' }
LcsStringSlot >> typeClass [
	<todo: 'This needs to use UTF-8 string calss'> 
	^ LcsSmalltalkConfiguration stringClass
]
