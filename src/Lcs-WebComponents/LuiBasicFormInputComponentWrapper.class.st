Class {
	#name : 'LuiBasicFormInputComponentWrapper',
	#superclass : 'LuiDiv',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'instance creation' }
LuiBasicFormInputComponentWrapper class >> onSlot: aSlotDefinition model: aModel componentName: aString [
	^ self new
		initializeOnSlot: aSlotDefinition model: aModel componentName: aString;
		yourself
]

{ #category : 'instance creation' }
LuiBasicFormInputComponentWrapper class >> onSlot: aSlotDefinition model: aModel componentName: aString inputComponentClass: anInputComponentClas [
	^ self new
		initializeOnSlot: aSlotDefinition model: aModel componentName: aString inputComponentClass: anInputComponentClas;
		yourself
]

{ #category : 'initialize' }
LuiBasicFormInputComponentWrapper >> initializeOnSlot: aSlotDefinition model: aModel componentName: aString [ 
	self componentName: aString
]

{ #category : 'components - querying' }
LuiBasicFormInputComponentWrapper >> inputComponent [
	^ self componentNamed: self parentComponent inputComponentName
]
