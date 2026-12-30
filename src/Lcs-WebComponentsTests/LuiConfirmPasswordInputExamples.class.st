Class {
	#name : 'LuiConfirmPasswordInputExamples',
	#superclass : 'LuiSeasideComponentExamples',
	#category : 'Lcs-WebComponentsTests-Examples',
	#package : 'Lcs-WebComponentsTests',
	#tag : 'Examples'
}

{ #category : 'examples' }
LuiConfirmPasswordInputExamples >> newComponent [
	<gtExample>
	| component |
	component := LuiConfirmPasswordInput named: 'xxxx'.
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

	component beNoAutocomplete.
	self assert: component autocomplete equals: nil.
	self assertRendered: component equals: self newComponentHtml.
	^ component
]

{ #category : 'html' }
LuiConfirmPasswordInputExamples >> newComponentHtml [
	^ '<input id="183886232" data-name="xxxx" data-StClass="LuiConfirmPasswordInput" name="2" oninvalid="event.preventDefault();$(&quot;missingErrorMessageId&quot;).text(&quot;The passwords do not match&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" class="inputField" onchange="var p1 = document.getElementById(missingPasswordInputId); var p2 = document.getElementById(183886232); if (p1.value !== p2.value) { p2.setCustomValidity(The passwords do not match); $(&quot;#missingErrorMessageId&quot;).text(&quot;The passwords do not match&quot;).addClass(&quot;showErrorMessage&quot;).removeClass(&quot;hideErrorMessage&quot;)} else { p2.setCustomValidity(&quot;&quot;); $(&quot;#missingErrorMessageId&quot;).text(&quot;&quot;).addClass(&quot;hideErrorMessage&quot;).removeClass(&quot;showErrorMessage&quot;); }document.getElementById(183886232).checkValidity()" value="" type="password"/>'
]

{ #category : 'examples' }
LuiConfirmPasswordInputExamples >> newComponentOnSlot [
	<gtExample>
	<after: #clearUnitOfWork>
	| component signInProcess inputComponentClass|
	self ensureCurrentSystemIsPrototypeSystem.
	signInProcess := LcsSignInProcess new.
	inputComponentClass := LcsSignInProcess passwordSlotDefinition inputComponentClass.
	self assert: inputComponentClass equals: LuiPasswordInputWrapper.
	component := LuiConfirmPasswordInput onSlot: (signInProcess slotDefinitionNamed: 'password').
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

	self assert: component attributes hasOnChangeAttribute. 
	self assert: component attributes onChangeAttribute class equals: LuiOnChangeAttribute. 
	self assert: component attributes onChangeAttribute parentComponent equals: component.
	self assert: component onChange class equals: LuiJSMatchInputsScript.
	self assert: component onChange parentComponent equals: component.

	self assert: component attributes hasOnInvalidAttribute. 
	self assert: component attributes onInvalidAttribute class equals: LuiOnInvalidAttribute. 
	self assert: component attributes onInvalidAttribute parentComponent equals: component.
	self assert: component onInvalid class equals: LuiJSCheckValidityFunction.
	self assert: component onInvalid parentComponent equals: component.
	
	self assertRendered: component equals: self newComponentOnSlotHtml.

	^ component
]

{ #category : 'html' }
LuiConfirmPasswordInputExamples >> newComponentOnSlotHtml [
	^ '<input data-name="password" data-StClass="LuiConfirmPasswordInput" placeholder="Password" required pattern="(?=.*\d)(?=.*[A-Z])(?=.*[^A-Za-z0-9]).{8,}" class="inputField" oninvalid="event.preventDefault();$(&quot;missingErrorMessageId&quot;).text(&quot;The passwords do not match&quot;).removeClass(&quot;hideErrorMessage&quot;).addClass(&quot;showErrorMessage&quot;);" minlength="8" onchange="var p1 = document.getElementById(missingPasswordInputId); var p2 = document.getElementById(missingParentComponentId); if (p1.value !== p2.value) { p2.setCustomValidity(The passwords do not match); $(&quot;#missingErrorMessageId&quot;).text(&quot;The passwords do not match&quot;).addClass(&quot;showErrorMessage&quot;).removeClass(&quot;hideErrorMessage&quot;)} else { p2.setCustomValidity(&quot;&quot;); $(&quot;#missingErrorMessageId&quot;).text(&quot;&quot;).addClass(&quot;hideErrorMessage&quot;).removeClass(&quot;showErrorMessage&quot;); }document.getElementById(missingParentComponentId).checkValidity()" name="1" value="" type="password"/>'
]

{ #category : 'examples' }
LuiConfirmPasswordInputExamples >> onChangeJavasscript [
	<gtExample>
	| component jsObject |
	component := LuiConfirmPasswordInput named: 'xxxx'.
	self wrapComponent: component.
	self assert: component hasNoComponents.
	jsObject := component onChange.
	self assert: jsObject class equals: LuiJSMatchInputsScript.
	self assert: jsObject renderedJavascript  equals: 'var p1 = document.getElementById(missingPasswordInputId); var p2 = document.getElementById(183886232); if (p1.value !== p2.value) { p2.setCustomValidity(The passwords do not match); $("#missingErrorMessageId").text("The passwords do not match").addClass("showErrorMessage").removeClass("hideErrorMessage")} else { p2.setCustomValidity(""); $("#missingErrorMessageId").text("").addClass("hideErrorMessage").removeClass("showErrorMessage"); }document.getElementById(183886232).checkValidity()'.
	^ jsObject
]

{ #category : 'examples' }
LuiConfirmPasswordInputExamples >> preventInputScript [
	<gtExample>
	| component jsObject |
	component := LuiConfirmPasswordInput named: 'xxxx'.
	self wrapComponent: component.
	self assert: component hasNoComponents.
	jsObject := component onInvalid.
	self assert: jsObject renderedJavascript  equals: 'event.preventDefault();$("missingErrorMessageId").text("The passwords do not match").removeClass("hideErrorMessage").addClass("showErrorMessage");'.
	^ jsObject
]
