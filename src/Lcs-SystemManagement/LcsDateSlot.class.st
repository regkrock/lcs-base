Class {
	#name : 'LcsDateSlot',
	#superclass : 'LcsBaseSmalltalkObjectSlot',
	#traits : 'LtRangeRule',
	#classTraits : 'LtRangeRule classTrait',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'defaults' }
LcsDateSlot >> convertStringToDate: value [
	value isString ifTrue: [ 
		^ [ Date readFrom: value pattern: 'y-m-d' ]
			on: Error
			do: [ :s | s return: value ] ].
	^ value
]

{ #category : 'defaults' }
LcsDateSlot >> defaultInitialValueBlock [ 
	^ [ :parentDomainObject :slot | nil ]
]

{ #category : 'defaults' }
LcsDateSlot >> defaultPrevalidationTransformBlock [
	^ [ :value :slot | self convertStringToDate: value ]
]

{ #category : 'initialize' }
LcsDateSlot >> initialize [
	super initialize.
	self beAllowInitialNil
]

{ #category : 'defaults' }
LcsDateSlot >> todayInitialValueBlock [ 
	^ [ :parentDomainObject :slot | self typeClass today ]
]

{ #category : 'configuration' }
LcsDateSlot >> typeClass [
	^ Date
]
