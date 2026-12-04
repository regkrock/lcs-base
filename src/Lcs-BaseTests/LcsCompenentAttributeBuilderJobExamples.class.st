Class {
	#name : 'LcsCompenentAttributeBuilderJobExamples',
	#superclass : 'LcsExamples',
	#category : 'Lcs-BaseTests-Examples',
	#package : 'Lcs-BaseTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LcsCompenentAttributeBuilderJobExamples >> ariaLabel2Example [
	<gtExample>
	| builderJob |
	builderJob := self newBuilderJob.
	builderJob
		classPrefix: 'Lui';
		createForRootName: 'AriaLabel';
		attributeName: 'arial-label';
		tagAttributeSetterSelector: #attributeAt:put:; 
		installNewClassesInPackageNamed: 'Lcs-WebComponents' tag: 'Attributes';
		componentClassName: LuiComponent name;
		componentAttributesClassName: LuiComponentAttributes name.
	builderJob buildJobSteps.
	self assert: builderJob refactoringText equals: self ariaLabel2RefactoringSteps.
	^ builderJob
]

{ #category : 'private' }
LcsCompenentAttributeBuilderJobExamples >> ariaLabel2RefactoringSteps [
	^ '---- Step: 1 ----

LuiAriaLabelAttribute Class already exists

---- Step: 2 ----

LuiAriaLabelAttribute >> ariallabel
	^ self cachedValue

---- Step: 3 ----

LuiAriaLabelAttribute >> ariallabel: anObject
	^ self valueBlock: [ anObject ]

---- Step: 4 ----

LuiAriaLabelAttribute class >>attributeName
	^ ''arial-label''

---- Step: 5 ----

LuiAriaLabelAttribute >> tagAttributeSetterSelector
	^ #attributeAt:put:

---- Step: 6 ----

LuiComponentAttributes >> arial-labelAttribute
	^ self lazyInitializedAttribute: LuiAriaLabelAttribute

---- Step: 7 ----

LuiComponentAttributes >> ariallabel
	self hasAriallabelAttribute ifFalse: [ ^ nil ].
	^ self ariallabelAttribute attributeValue

---- Step: 8 ----

LuiComponentAttributes >> ariallabel: anObject
	self arial-labelAttribute ariallabel: anObject

---- Step: 9 ----

LuiComponentAttributes >> hasAriaLabelAttribute
	^ self hasAttribute: LuiAriaLabelAttribute attributeName

---- Step: 10 ----

LuiComponent >> ariallabel
	^ self attributes ariallabel

---- Step: 11 ----

LuiComponent >> ariallabel: anObject
	^ self attributes ariallabel: anObject'
]

{ #category : 'examples' }
LcsCompenentAttributeBuilderJobExamples >> autocomplete2Example [
	<gtExample>
	| builderJob |
	builderJob := self componentAttributeBuilderJob.
	builderJob buildJobSteps.
	self assert: builderJob refactoringText equals: self autocomplete2RefactoringSteps.
	^ builderJob
]

{ #category : 'private' }
LcsCompenentAttributeBuilderJobExamples >> autocomplete2RefactoringSteps [
^ '---- Step: 1 ----

LuiComponentAttribute subclass: #LuiAutocomplete2Attribute
		instanceVariableNames: ''''
		classVariableNames: ''''
		poolDictionaries: ''''
		package: ''Lcs-WebComponents'' 

---- Step: 2 ----

LuiAutocomplete2Attribute >> autocomplete2
	^ self cachedValue

---- Step: 3 ----

LuiAutocomplete2Attribute >> autocomplete2: anObject
	^ self valueBlock: [ anObject ]

---- Step: 4 ----

LuiAutocomplete2Attribute class >>attributeName
	^ #autocomplete2

---- Step: 5 ----

LuiComponentAttributes >> autocomplete2Attribute
	^ self lazyInitializedAttribute: LuiAutocomplete2Attribute

---- Step: 6 ----

LuiComponentAttributes >> autocomplete2
	self hasAutocomplete2Attribute ifFalse: [ ^ nil ].
	^ self autocomplete2Attribute attributeValue

---- Step: 7 ----

LuiComponentAttributes >> autocomplete2: anObject
	self autocomplete2Attribute autocomplete2: anObject

---- Step: 8 ----

LuiComponentAttributes >> hasAutocomplete2Attribute
	^ self hasAttribute: LuiAutocomplete2Attribute attributeName

---- Step: 9 ----

LuiComponent >> autocomplete2
	^ self attributes autocomplete2

---- Step: 10 ----

LuiComponent >> autocomplete2: anObject
	^ self attributes autocomplete2: anObject'
]

{ #category : 'examples' }
LcsCompenentAttributeBuilderJobExamples >> componentAttributeBuilderJob [
	<gtExample>
	| builderJob |
	builderJob := self newBuilderJob.
	builderJob
		classPrefix: 'Lui';
		createForRootName: 'Autocomplete2';
		installNewClassesInPackageNamed: 'Lcs-WebComponents' tag: 'Attributes';
		componentClassName: LuiComponent name;
		componentAttributesClassName: LuiComponentAttributes name.
	self assert: builderJob classPrefix equals: 'Lui'.
	self assert: builderJob classRootName equals: 'Autocomplete2'.
	self assert: builderJob targetPackageName equals: 'Lcs-WebComponents'.
	self assert: builderJob targetPackageTagName equals: 'Attributes'.
	self assert: builderJob componentClassName equals: LuiComponent name.
	self assert: builderJob componentAttributesClassName equals: LuiComponentAttributes name.
	^ builderJob
]

{ #category : 'examples' }
LcsCompenentAttributeBuilderJobExamples >> newBuilderJob [
	<gtExample>
	| builderJob |
	builderJob := LcsCompenentAttributeBuilderJob new.
	self assert: builderJob class equals: LcsCompenentAttributeBuilderJob.
	^ builderJob
]
