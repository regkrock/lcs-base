Class {
	#name : 'LuiCssClassesMapExamples',
	#superclass : 'LcsExamples',
	#instVars : [
		'selector'
	],
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiCssClassesMapExamples >> cssClassNamedExample [
	<gtExample>
	<after: #removeMethod>
	| cssClassesMap |
	cssClassesMap := LuiCssClassesMap singleton cssClassesMap.
	selector := #foo.
	self assert: (cssClassesMap at: selector ifAbsent: []) isNil.
	self assert: (LuiCssClassesMap canUnderstand: selector) not.
	self assert: LuiCssClassesMap / selector equals: selector asString.
	self assert: (cssClassesMap at: selector ifAbsent: []) equals: 'foo'.
	self assert: (LuiCssClassesMap canUnderstand: selector).
	self assert: (LuiCssClassesMap methodNamed: #foo) sourceCode equals: 'foo
	^ ''foo'''
]

{ #category : 'cleanup' }
LuiCssClassesMapExamples >> removeMethod [
	(RBRemoveMethodChange  remove: selector from: LuiCssClassesMap) executeNotifying: [].
	LuiCssClassesMap singleton cssClassesMap removeKey: selector ifAbsent: []
]
