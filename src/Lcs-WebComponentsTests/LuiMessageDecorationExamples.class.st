Class {
	#name : 'LuiMessageDecorationExamples',
	#superclass : 'LuiSeasideComponentExamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiMessageDecorationExamples >> newDecoration [
	<gtExample>
	| decoration |
	decoration := LuiMessageDecoration new.
	self deny: decoration isCacheDisabled.
	self assert: decoration parent isNil.
	self assert: decoration decorationName equals: 'message'.
	self assert: decoration cachedValue isNil.
	decoration decorationName: 'errorMessage'.
	self assert: decoration decorationName equals: 'errorMessage'.
	decoration text: 'sample error message <1s>'.
	self assert: decoration text equals: 'sample error message <1s>'.
	^ decoration
]

{ #category : 'examples' }
LuiMessageDecorationExamples >> noncachedBlockDecoration [
	<gtExample>
	| decoration b |
	b := 4.
	decoration := self newDecoration.
	decoration beCacheDisabled.
	decoration text: [ (3 + b) asString ].
	self assert: decoration _cachedValue isNil.
	self assert: decoration valueBlock printString equals: '[ (3 + b) asString ]'.
	self assert: decoration text equals: '7'.
	self assert: decoration _cachedValue isNil.
	b := 5.
	self assert: decoration text equals: '8'.
	^ decoration
]

{ #category : 'examples' }
LuiMessageDecorationExamples >> textDecorationWithAbcText [
	<gtExample>
	| decoration |
	decoration := self newDecoration.
	decoration text: 'Abc'.
	self assert: decoration valueBlock printString equals: '[ aStringOrBlock ]'.
	self assert: decoration cachedValue equals: 'Abc'.
	self assert: decoration decorationValue equals: 'Abc'.
	self assert: decoration text equals: 'Abc'.
	^ decoration
]

{ #category : 'examples' }
LuiMessageDecorationExamples >> textDecorationWithAbcTextAndChangeToDefText [
	<gtExample>
	| decoration |
	decoration := self textDecorationWithAbcText.
	decoration text: 'Def'.
	self assert: (decoration instVarNamed: 'cachedValue') isNil.
	self assert: decoration cachedValue equals: 'Def'.
	self assert: decoration decorationValue equals: 'Def'.
	self assert: decoration text equals: 'Def'.
	^ decoration
]
