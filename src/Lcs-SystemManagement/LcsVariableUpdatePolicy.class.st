Class {
	#name : 'LcsVariableUpdatePolicy',
	#superclass : 'LcsObject',
	#instVars : [
		'parent'
	],
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'instance creation' }
LcsVariableUpdatePolicy class >> newOn: aSlotDefinition [
	^ self new
		parent: aSlotDefinition;
		yourself
]

{ #category : 'system' }
LcsVariableUpdatePolicy >> currentUnitOfWork [
	^ self parent currentUnitOfWork
]

{ #category : 'validation' }
LcsVariableUpdatePolicy >> isSatisfiedBy: anObject [
	self parent isSatisfiedBy: anObject
]

{ #category : 'validation' }
LcsVariableUpdatePolicy >> isSatisfiedBy: anObject context: aDomainObject [
	self parent isSatisfiedBy: anObject context: aDomainObject
]

{ #category : 'validation' }
LcsVariableUpdatePolicy >> isSatisfiedBy: anObject context: aDomainObject oldValue: anOldvalue [
	self parent isSatisfiedBy: anObject context: aDomainObject oldValue: anOldvalue
]

{ #category : 'acccessing' }
LcsVariableUpdatePolicy >> parent [
	^ parent
]

{ #category : 'acccessing' }
LcsVariableUpdatePolicy >> parent: aSlotDefinition [
	parent := aSlotDefinition
]

{ #category : 'validation' }
LcsVariableUpdatePolicy >> validate: anObject [
	self parent validate: anObject
]
