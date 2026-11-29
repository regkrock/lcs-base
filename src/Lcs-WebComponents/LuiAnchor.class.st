Class {
	#name : 'LuiAnchor',
	#superclass : 'LuiComponent',
	#category : 'Lcs-WebComponents-Widgets',
	#package : 'Lcs-WebComponents',
	#tag : 'Widgets'
}

{ #category : 'as yet unclassified' }
LuiAnchor class >> newSeasLogo [
	^ (self named: 'logo')
		cssClass: LuiCssClassesMap / #'logo';
		beBlankTarget;
		url: 'https://www.sailseas.com/Monmouth/';
		addImageComponent: LuiImage seasMonmouthFavicon;
		yourself
]

{ #category : 'components' }
LuiAnchor >> addImageComponent [
	^ self addImageComponent: (LuiImage named: 'image')
]

{ #category : 'components' }
LuiAnchor >> addImageComponent: anImageComponent [
	self hasImageComponent
		ifTrue: [ LcsError signal: 'Image component already exists' ].
	^ self addComponent: (anImageComponent componentName: 'image')
]

{ #category : 'components' }
LuiAnchor >> addSpanComponent [
	^ self addComponent: (LuiSpan named: 'span')
]

{ #category : 'attributes' }
LuiAnchor >> anchorClicked [
	Transcript show: 'Clicked ' , self label; cr 
]

{ #category : 'attributes - commands' }
LuiAnchor >> beBlankTarget [
	self attributes targetAttribute beBlankTarget
]

{ #category : 'attributes' }
LuiAnchor >> callback [
	^ self attributes callback
]

{ #category : 'attributes' }
LuiAnchor >> callback: aBlock [
	self attributes callback: aBlock
]

{ #category : 'initialize' }
LuiAnchor >> componentAttributesClass [
	^ LuiAnchorAttributes
]

{ #category : 'gt views' }
LuiAnchor >> gtViewOtherInfo [
	^ self text
]

{ #category : 'gt views' }
LuiAnchor >> gtViewTagName [
	^ '<a>'
]

{ #category : 'testing' }
LuiAnchor >> hasImageComponent [
	^ (self componentNamed: 'image') notNil
]

{ #category : 'testing' }
LuiAnchor >> hasNoImageComponent [
	(self componentNamed: 'image') isNil
]

{ #category : 'testing' }
LuiAnchor >> hasNoSpanComponent [
	^ (self componentNamed: 'span') isNil
]

{ #category : 'testing' }
LuiAnchor >> hasNoTextDecoration [
	^ self componentDecorations hasNoTextDecoration
]

{ #category : 'testing' }
LuiAnchor >> hasSpanComponent [
	^ (self componentNamed: 'span') notNil
]

{ #category : 'testing' }
LuiAnchor >> hasTextDecoration [
	^ self componentDecorations hasTextDecoration
]

{ #category : 'components' }
LuiAnchor >> imageComponent [
	self hasImageComponent ifFalse: [ self addImageComponent ].
	^ self componentNamed: 'image'
]

{ #category : 'attributes' }
LuiAnchor >> labelBlock: aBlock [
	self attributes labelBlock: aBlock
]

{ #category : 'attributes - events' }
LuiAnchor >> onClickExecute: anActionBlock update: aComponentBlock update: aComponentBlock2 [
	self onClickScriptBlockAttribute
		onClick: anActionBlock
		updateComponent: aComponentBlock 
		updateComponent: aComponentBlock2
]

{ #category : 'rendering' }
LuiAnchor >> renderComponentOn: html [
	html anchor
		addCommonAttributes: self;
		with: [ self renderDetailsOn: html ] 
]

{ #category : 'rendering' }
LuiAnchor >> renderDetailsOn: html [
	self hasTextDecoration ifTrue: [
		html text: self text ].
	super renderDetailsOn: html
]

{ #category : 'components' }
LuiAnchor >> spanComponent [
	self hasSpanComponent ifFalse: [ self addSpanComponent ].
	^ self componentNamed: 'span'
]

{ #category : 'attributes' }
LuiAnchor >> target: aString [
	self attributes target: aString
]

{ #category : 'decorations' }
LuiAnchor >> textDecoration [
	^ self componentDecorations textDecoration
]

{ #category : 'attributes' }
LuiAnchor >> url [
	^ self attributes url
]

{ #category : 'attributes' }
LuiAnchor >> url: aString [
	self attributes url: aString
]

{ #category : 'attributes' }
LuiAnchor >> valueBlock: aBlock [
	self labelComponent valueBlock: aBlock
]
