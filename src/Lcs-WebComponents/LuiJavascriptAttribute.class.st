Class {
	#name : 'LuiJavascriptAttribute',
	#superclass : 'LuiComponentAttribute',
	#instVars : [
		'html'
	],
	#category : 'Lcs-WebComponents-Attributes',
	#package : 'Lcs-WebComponents',
	#tag : 'Attributes'
}

{ #category : 'gt views' }
LuiJavascriptAttribute >> gtRenderedFor: aView [
	<gtView>
	^ aView textEditor
		title: 'HTML';
		priority: 80;
		text: [ '<1s>: ''<2s>'''
				expandMacrosWith: self attributeName
				with: self renderedJavascript ];
		actionUpdateButton	"styler: Gt4XMLStyler new;"
]

{ #category : 'accessing' }
LuiJavascriptAttribute >> html [
	^ html
]

{ #category : 'accessing' }
LuiJavascriptAttribute >> html: anObject [
	html := anObject
]

{ #category : 'rendering' }
LuiJavascriptAttribute >> renderOnTag: aTagBrush [
	self html: aTagBrush.
	super renderOnTag: aTagBrush
]

{ #category : 'gt views' }
LuiJavascriptAttribute >> renderedJavascript [
	^ self cachedValue renderedJavascript
]
