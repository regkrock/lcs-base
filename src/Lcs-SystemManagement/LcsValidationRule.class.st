Class {
	#name : 'LcsValidationRule',
	#superclass : 'LcsBaseValidationRule',
	#category : 'Lcs-SystemManagement-Slot',
	#package : 'Lcs-SystemManagement',
	#tag : 'Slot'
}

{ #category : 'validation' }
LcsValidationRule >> audit: aValue context: aDomainObject [ 
	| result |
	result := super audit: aValue context: aDomainObject .
	^result
		ifTrue: [ true ]
		ifFalse: [
			self signalAuditError: aValue context: aDomainObject.
			false ]
]

{ #category : 'magritte' }
LcsValidationRule >> conditionBlockDescription [
	<magritteDescription>
	^ super conditionBlockDescription
]

{ #category : 'defaults' }
LcsValidationRule >> defaultConditionBlock [
	^ [ :value | true ]
]

{ #category : 'defaults' }
LcsValidationRule >> defaultDescription [
	^ 'Always Valid Rule'
]

{ #category : 'defaults' }
LcsValidationRule >> defaultErrorMessage [
	^ nil
]

{ #category : 'magritte' }
LcsValidationRule >> descriptionDescription [
	<magritteDescription>
	^ super descriptionDescription
]

{ #category : 'audit' }
LcsValidationRule >> evaluateWith: aValidator [
	(self conditionBlock value: aValidator domainObject) ifFalse: [
		aValidator addErrorDescription: self descriptionDescription in: self ]
]

{ #category : 'validation' }
LcsValidationRule >> isSatisfiedBy: aValue context: aDomainObject oldValue: anOldValue [
	^ (super isSatisfiedBy: aValue context: aDomainObject oldValue: anOldValue) 
		ifTrue: [ true ]
		ifFalse: [ 	
			LcsRuleValidationError
				signalInvalidValue: aValue
				rule: self
				inSlot: self slotDefinition
				oldValue: anOldValue
				context: aDomainObject.
			^ false ]
]

{ #category : 'magritte' }
LcsValidationRule >> magritteAcceptAction [
	<magritteActionDescription>
	^ MAActionDescription new
		priority: 10;
		label: 'Accept';
		isLabelVisible: false;
		blocIcon: BrGlamorousVectorIcons accept;
		action: (GtMagritteAction new
				beInFutureProcess;
				beWithFutureResponse;
				action: [ :aModel :aButton :aMemento :aDescription | aMemento commit ]);
		beEnabledAndChangedAndValidAndInactiveOverallStatus;
		beToolbarAction
]

{ #category : 'magritte' }
LcsValidationRule >> magritteInspectAction [
	<magritteActionDescription>
	^ MAActionDescription new
		priority: 30;
		label: 'Inspect Memento';
		isLabelVisible: false;
		blocIcon: BrGlamorousVectorIcons inspect;
		action: (GtMagritteAction new
				beInUIProcess;
				action: [ :aModel :aButton :aMemento :aDescription | 
					aButton phlow spawnObject: aMemento ]);
		beToolbarAction
]
