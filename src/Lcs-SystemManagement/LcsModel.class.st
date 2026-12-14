Class {
	#name : 'LcsModel',
	#superclass : 'LcsSupportDomainObject',
	#instVars : [
		'model'
	],
	#category : 'Lcs-SystemManagement-Domain',
	#package : 'Lcs-SystemManagement',
	#tag : 'Domain'
}

{ #category : 'slot definitions' }
LcsModel class >> modelSlotDefinition [
	<accessorSlotDefinition>
	^ LcsDomainObjectSlot new
		slotName: 'model';
		addSlotType: LcsDomainObject;
		beAllowInitialNil;
		initialValueBlock: [ :parentDomainObject :slot | nil ];
		makeDirectUpdateOfVariable;
		yourself
]

{ #category : 'accessing' }
LcsModel >> model [
	^ self slotVarNamed: 'model'
]

{ #category : 'accessing' }
LcsModel >> model: anObject [
	self slotVarNamed: 'model' put: anObject
]
