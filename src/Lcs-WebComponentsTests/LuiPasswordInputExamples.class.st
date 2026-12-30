Class {
	#name : 'LuiPasswordInputExamples',
	#superclass : 'LuiSeasideComponentExamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiPasswordInputExamples >> componentWithCurrentPasswordAutoComplete [
	<gtExample>
	| component |
	component := self componentWithoutAutocomplete.
	component beCurrentPasswordAutocomplete.
	self assert: component autocomplete equals: 'current-password'.
	self assertRendered: component equals: '<input id="183886232" data-name="xxxx" data-StClass="LuiPasswordInput" name="1" autocomplete="current-password" class="inputField" onchange="if(document.getElementById(&quot;183886232&quot;).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#183886232&quot;).val())].join(&quot;&amp;&quot;)})}" value="" type="password"/>'.
	^ component
]

{ #category : 'examples' }
LuiPasswordInputExamples >> componentWithNewPasswordAutoComplete [
	<gtExample>
	| component |
	component := self componentWithCurrentPasswordAutoComplete.
	component beNewPasswordAutocomplete.
	self assert: component autocomplete equals: 'new-password'.
	self assertRendered: component equals: '<input id="183886232" data-name="xxxx" data-StClass="LuiPasswordInput" name="1" autocomplete="new-password" class="inputField" onchange="if(document.getElementById(&quot;183886232&quot;).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#183886232&quot;).val())].join(&quot;&amp;&quot;)})}" value="" type="password"/>'.
	^ component
]

{ #category : 'examples' }
LuiPasswordInputExamples >> componentWithoutAutocomplete [
	<gtExample>
	| component |
	component := self newComponent.
	component attributes removeAttributeKey: 'onInvalid'.
	self assertRendered: component equals: '<input id="183886232" data-name="xxxx" data-StClass="LuiPasswordInput" name="1" class="inputField" onchange="if(document.getElementById(&quot;183886232&quot;).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#183886232&quot;).val())].join(&quot;&amp;&quot;)})}" value="" type="password"/>'. 
	self assert: component autocomplete equals: nil. 
	^ component
]

{ #category : 'examples' }
LuiPasswordInputExamples >> newComponent [
	<gtExample>
	| component |
	component := LuiPasswordInput named: 'xxxx'.
	self wrapComponent: component.
	self assert: component hasNoComponents.
	self assert: component componentName equals: 'xxxx'.
	self assert: component cssClassesString equals: 'inputField'.
	self assert: component valueAccessor class name equals: LuiSmalltalkObjectAccessor name.
	self assert: component valueAccessor parent equals: component.
	self assert: component valueAccessor model equals: ''.
	self assert: component displayValue equals: ''.
	self assert: (component componentDecorations hasNoDependentComponent). 
	self assert: component autocomplete isNil.
	self assert: component autocomplete equals: nil.
	component attributes hasOnChangeAttribute ifTrue: [
		self assert: component onChange class equals:  LuiJSPasswordOnChangeFunction.
		self assert: component onChange parentComponent equals: component].
	self deny: component hasDependentComponents.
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
	self assert: (component componentDecorations hasNoDependentComponent).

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

{ #category : 'examples' }
LuiPasswordInputExamples >> onChangeJavasscript [
	<gtExample>
	| component jsObject |
	component := LuiPasswordInput named: 'xxxx'.
	self wrapComponent: component.
	self assert: component hasNoComponents.
	jsObject := component onChange.
	self assert: jsObject class equals: LuiJSPasswordOnChangeFunction.
	self assert: jsObject renderedJavascript  equals: 'if(document.getElementById("183886232").checkValidity()){$.ajax({"dataType":"script","url":"/","data":["1","2="+encodeURIComponent($("#183886232").val())].join("&")})}'.
	^ jsObject
]

{ #category : 'examples' }
LuiPasswordInputExamples >> renderedNewComponent [
	<gtExample>
	| component |
	component := self newComponent.
	self
		assertRendered: component
		equals: self renderedWithJSPasswordOnChangeFunctionHtml.
	^ component
]

{ #category : 'html' }
LuiPasswordInputExamples >> renderedWithJSPasswordOnChangeFunctionHtml [
	^ '<input id="183886232" data-name="xxxx" data-StClass="LuiPasswordInput" name="1" oninvalid="event.preventDefault();$(&quot;missingErrorMessageId&quot;).text(&quot;In error - needs to be implemented in more detail&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" class="inputField" onchange="if(document.getElementById(&quot;183886232&quot;).checkValidity()){$.ajax({&quot;dataType&quot;:&quot;script&quot;,&quot;url&quot;:&quot;/&quot;,&quot;data&quot;:[&quot;1&quot;,&quot;2=&quot;+encodeURIComponent($(&quot;#183886232&quot;).val())].join(&quot;&amp;&quot;)})}" value="" type="password"/>'
]
