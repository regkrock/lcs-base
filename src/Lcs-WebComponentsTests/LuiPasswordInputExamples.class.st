Class {
	#name : 'LuiPasswordInputExamples',
	#superclass : 'LuiSeasideComponentExamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiPasswordInputExamples >> newComponent [
	<gtExample>
	| component |
	component := LuiPasswordInput named: 'xxxx'.
	LuiDiv new addComponent: component.
	self assert: component hasNoComponents.
	self assert: component componentName equals: 'xxxx'.
	self assert: component cssClassesString equals: 'inputField'.
	self assert: component valueAccessor class name equals: LuiSmalltalkObjectAccessor name.
	self assert: component valueAccessor parent equals: component.
	self assert: component valueAccessor model equals: ''.
	self assert: component displayValue equals: ''.
	self assert: (component componentDecorations hasOnlyDependentComponent: component).
	self assert: component autocomplete isNil.
	self assertRendered: component equals: '<input id="176282330" data-name="xxxx" data-StClass="LuiPasswordInput" class="inputField" name="1" onchange="if(document.getElementById(176282330).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;2&quot;,&quot;3=&quot;+encodeURIComponent($(&quot;#176282330&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;4&quot;)}})}" value="" type="password"/>'.
	component beCurrentPasswordAutocomplete.
	self assert: component autocomplete equals: 'current-password'.
	self assertRendered: component equals: '<input id="176282330" data-name="xxxx" data-StClass="LuiPasswordInput" autocomplete="current-password" class="inputField" name="1" onchange="if(document.getElementById(176282330).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;2&quot;,&quot;3=&quot;+encodeURIComponent($(&quot;#176282330&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;4&quot;)}})}" value="" type="password"/>'.
	component beNewPasswordAutocomplete.
	self assert: component autocomplete equals: 'new-password'.
	self assertRendered: component equals: '<input id="176282330" data-name="xxxx" data-StClass="LuiPasswordInput" autocomplete="new-password" class="inputField" name="1" onchange="if(document.getElementById(176282330).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;2&quot;,&quot;3=&quot;+encodeURIComponent($(&quot;#176282330&quot;).val())].join(&quot;&amp;&quot;),&quot;success&quot;:function(){$(&quot;#nil&quot;).load(&quot;/&quot;,&quot;4&quot;)}})}" value="" type="password"/>'.
	component beNoAutocomplete.
	self assert: component autocomplete equals: nil.
	^ component
]

{ #category : 'examples' }
LuiPasswordInputExamples >> newComponentOnSlot [
	<gtExample>
	<after: #clearUnitOfWork>
	| component signInProcess inputComponentClass|
	self ensureCurrentSystemIsPrototypeSystem.
	signInProcess := LcsSignInProcess new.
	inputComponentClass := LcsSignInProcess passwordSlotDefinition inputComponentClass.
	self assert: inputComponentClass equals: LuiPasswordInputWrapper.
	component := LuiPasswordInput onSlot: (signInProcess slotDefinitionNamed: 'password').
	self assert: component hasNoComponents.
	self assert: component componentName equals: 'password'.
	self assert: component cssClassesString equals: 'inputField'.
	self assert: (component componentDecorations hasDependentComponent: component).

	self assert: component valueAccessor class name equals: LuiSlotAccessor name.
	self assert: component valueAccessor parent equals: component.
	self assert: component valueAccessor slotName equals: 'password'.
	self assert: component valueAccessor readSelector equals: 'password'.
	self assert: component valueAccessor writeSelector equals: 'password:'.
	
	self assert: component model isNil.
	component model: signInProcess.
	self assert: component valueAccessor model equals: signInProcess.
	self assert: component displayValue equals: ''.

	^ component
]
