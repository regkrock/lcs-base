Class {
	#name : 'LuiJavascriptAttribute',
	#superclass : 'LuiComponentAttribute',
	#instVars : [
		''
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

{ #category : 'gt views' }
LuiJavascriptAttribute >> renderedJavascript [
	^ self cachedValue renderedJavascript
]
