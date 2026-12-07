Class {
	#name : 'LuiOnClickScriptBlockAttribute',
	#superclass : 'LuiJavascriptAttribute',
	#instVars : [
		'actionBlock',
		'updateBlocks',
		'serializeForm'
	],
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'defaults' }
LuiOnClickScriptBlockAttribute class >> attributeName [
	^ 'onClickScriptBlock'
]

{ #category : 'private' }
LuiOnClickScriptBlockAttribute >> _attributeValue [
	^ self valueBlock
]

{ #category : 'accessing' }
LuiOnClickScriptBlockAttribute >> actionBlock [
	^ actionBlock
]

{ #category : 'accessing' }
LuiOnClickScriptBlockAttribute >> actionBlock: anObject [
	actionBlock := anObject
]

{ #category : 'rendering' }
LuiOnClickScriptBlockAttribute >> attributeObjectForTag: aTagBrush [ 
	| jsObject |
	jsObject := aTagBrush canvas jQuery ajax.
	self serializeForm == true ifTrue: [
		jsObject serializeForm ].
	jsObject script: self cachedValue.
	^ jsObject
]

{ #category : 'updating' }
LuiOnClickScriptBlockAttribute >> clearDependentComponents [
	self updateBlocks: OrderedCollection new
]

{ #category : 'initialize' }
LuiOnClickScriptBlockAttribute >> initialize [
	super initialize.
	self updateBlocks: OrderedCollection new.
	self tagAttributeSetterSelector: #onClick:
]

{ #category : 'updating' }
LuiOnClickScriptBlockAttribute >> onClick: anActionBlock onCompleteUpdateComponents: aComponents [
	"This changes what is displayed without any verification"
	self clearDependentComponents.
	self actionBlock: anActionBlock.
	self updateBlocks addAll: aComponents.
	self valueBlock: [ :s |
		self actionBlock value.
		self updateBlocks do: [ :eachBlock |
			s << ((s jQuery: eachBlock value parentComponent componentIdSelector)
						html: [ :r | r render: eachBlock value ]) ] ]

]

{ #category : 'updating' }
LuiOnClickScriptBlockAttribute >> onClick: anActionBlock updateComponent: aComponentBlock [
	self onClick: anActionBlock updateComponents: (Array with: aComponentBlock)
]

{ #category : 'updating' }
LuiOnClickScriptBlockAttribute >> onClick: anActionBlock updateComponent: aComponentBlock updateComponent: aComponentBlock2 [
	self
		onClick: anActionBlock
		updateComponents: (Array with: aComponentBlock with: aComponentBlock2)
]

{ #category : 'updating' }
LuiOnClickScriptBlockAttribute >> onClick: anActionBlock updateComponents: aComponents [
	"This changes what is displayed without any verification"
	self clearDependentComponents.
	self actionBlock: anActionBlock.
	self updateBlocks addAll: aComponents.
	self valueBlock: [ :s |
		self actionBlock value.
		self updateBlocks do: [ :eachBlock |
			s << ((s jQuery: eachBlock value parentComponent componentIdSelector)
						html: [ :r | r render: eachBlock value ]) ] ]

]

{ #category : 'accessing' }
LuiOnClickScriptBlockAttribute >> onClickScriptBlock [
	^ self cachedValue
]

{ #category : 'accessing' }
LuiOnClickScriptBlockAttribute >> onClickScriptBlock: aBlock [
	self valueBlock: aBlock
]

{ #category : 'updating' }
LuiOnClickScriptBlockAttribute >> onClickTogglePasswordVisibity: anInputComponent [
	"This changes what is displayed without any verification"
	self clearDependentComponents.
	"self actionBlock: anActionBlock.
	self updateBlocks addAll: aComponents."
	self valueBlock: [ :s |
		s << "JSStream on: "
                    ('const inp = document.getElementById("', anInputComponent value componentIdSelector , '");' ,
                    'const btn = document.getElementById("', self component componentIdSelector , '");' ,
                    'const isHidden = inp.type === "password";' ,
                    'inp.type = isHidden ? "text" : "password";' ,
                    'btn.classList.toggle("is-visible", isHidden);')]
		"self actionBlock value."
		"self updateBlocks do: [ :eachBlock |
			s << ((s jQuery: eachBlock value parentComponent componentIdSelector)
						html: [ :r | r render: eachBlock value ]) ]"

]

{ #category : 'accessing' }
LuiOnClickScriptBlockAttribute >> serializeForm [
	^ serializeForm
]

{ #category : 'accessing' }
LuiOnClickScriptBlockAttribute >> serializeForm: anObject [
	serializeForm := anObject
]

{ #category : 'accessing' }
LuiOnClickScriptBlockAttribute >> updateBlocks [
	^ updateBlocks
]

{ #category : 'accessing' }
LuiOnClickScriptBlockAttribute >> updateBlocks: anObject [
	updateBlocks := anObject
]
