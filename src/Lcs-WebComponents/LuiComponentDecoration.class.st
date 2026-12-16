Class {
	#name : 'LuiComponentDecoration',
	#superclass : 'Object',
	#instVars : [
		'parent',
		'valueBlock',
		'cachedValue',
		'tagDecorationSetSelector',
		'cacheDisabled',
		'decorationName'
	],
	#category : 'Lcs-WebComponents-Decorations',
	#package : 'Lcs-WebComponents',
	#tag : 'Decorations'
}

{ #category : 'constant' }
LuiComponentDecoration class >> decorationName [
	self subclassResponsibility
]

{ #category : 'instance creation' }
LuiComponentDecoration class >> on: aProperties [
	^ self new
		initializeOn: aProperties;
		yourself
]

{ #category : 'accessing' }
LuiComponentDecoration >> _cachedValue [
	^ cachedValue
]

{ #category : 'private' }
LuiComponentDecoration >> _decorationValue [
	^ self valueBlock cull: self component
]

{ #category : 'initialize' }
LuiComponentDecoration >> beCacheDisabled [
	self cacheDisabled: true
]

{ #category : 'initialize' }
LuiComponentDecoration >> beCacheEnabled [
	self cacheDisabled: false
]

{ #category : 'accessing' }
LuiComponentDecoration >> cacheDisabled [
	^ cacheDisabled
]

{ #category : 'accessing' }
LuiComponentDecoration >> cacheDisabled: anObject [
	cacheDisabled := anObject
]

{ #category : 'accessing' }
LuiComponentDecoration >> cachedValue [
	^ cachedValue ifNil: [ cachedValue := self _decorationValue ]
]

{ #category : 'accessing' }
LuiComponentDecoration >> cachedValue: anObject [
	cachedValue := anObject
]

{ #category : 'accessing' }
LuiComponentDecoration >> clearCache [
	self cachedValue: nil
]

{ #category : 'components' }
LuiComponentDecoration >> component [
	^ self parent ifNotNil: [ :decorations | decorations parentComponent ]
]

{ #category : 'gt view' }
LuiComponentDecoration >> componentId [
	^ ''
]

{ #category : 'gt view' }
LuiComponentDecoration >> componentName [
	^ ''
]

{ #category : 'asking' }
LuiComponentDecoration >> decorationName [
	^ decorationName ifNil: [ decorationName := self class decorationName ]
]

{ #category : 'accessing' }
LuiComponentDecoration >> decorationName: anObject [
	decorationName := anObject
]

{ #category : 'asking' }
LuiComponentDecoration >> decorationValue [
	^ self cachedValue
]

{ #category : 'gt view' }
LuiComponentDecoration >> gtComponentFor: aView [
	<gtView>
	
	^ aView forward
		title: 'Parent Component';
		priority: 101;
		object: [ self parent parentComponent ];
		view: #gtComponentsFor:
]

{ #category : 'gt view' }
LuiComponentDecoration >> gtParentComponentsFor: aView [
	<gtView>
	
	^ aView columnedTree
		title: 'Parents';
		priority: 15;
		expandUpTo: 4;
		items: [ self parent isNil ifTrue: [ {} ] ifFalse: [ { self } ] ];
		children: #parentViewComponents;
		column: 'Component Class' text: [ :aComponent | aComponent class name ];
		column: 'Name' text: [ :aComponent | aComponent componentName displayString ];
		column: 'ID' text: [ :aComponent | aComponent componentId displayString ]
]

{ #category : 'gt view' }
LuiComponentDecoration >> gtViewDecorationsOn: aView [
	<gtView>
	^ aView forward
		title: 'Parent Decorations';
		priority: 102;
		object: [ self parent ];
		view: #gtViewDecorationsOn:
]

{ #category : 'initialize' }
LuiComponentDecoration >> initialize [
	super initialize.
	self valueBlock: [ ].
	self beCacheEnabled.
]

{ #category : 'initialize' }
LuiComponentDecoration >> initializeOn: aDecorations [ 
	self parent: aDecorations
]

{ #category : 'testing' }
LuiComponentDecoration >> isCacheDisabled [
	^ self cacheDisabled == true
]

{ #category : 'accessing' }
LuiComponentDecoration >> parent [
	^ parent
]

{ #category : 'accessing' }
LuiComponentDecoration >> parent: anObject [
	parent := anObject
]

{ #category : 'accessing' }
LuiComponentDecoration >> parentComponent [
	^ self parent
]

{ #category : 'accessing' }
LuiComponentDecoration >> parentComponent: anObject [
	self parent: anObject
]

{ #category : 'gt view' }
LuiComponentDecoration >> parentViewComponents [
	^ OrderedCollection with: self parentComponent
]

{ #category : 'accessing' }
LuiComponentDecoration >> tagDecorationSetSelector [
	^ tagDecorationSetSelector ifNil: [ tagDecorationSetSelector := (self attributeName , ':') asSymbol ]
]

{ #category : 'accessing' }
LuiComponentDecoration >> tagDecorationSetSelector: aSymbol [
	tagDecorationSetSelector := aSymbol
]

{ #category : 'accessing' }
LuiComponentDecoration >> valueBlock [
	^ valueBlock
]

{ #category : 'accessing' }
LuiComponentDecoration >> valueBlock: anObject [
	self clearCache.
	valueBlock := anObject
]
