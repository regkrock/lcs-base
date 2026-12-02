Class {
	#name : 'LuiSignInPresenter',
	#superclass : 'LuiPresenter',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'building' }
LuiSignInPresenter >> buildComponents [
	self cssClass: LuiCssClassesMap / #signInForm.
	self 
		addComponent: ((LuiDiv named: 'signinMessage')
			cssClass: LuiCssClassesMap / #signinText;
			text: 'Sign in to SEAS';
			yourself);
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'userId' model: self model)
				beVerticalDisplay;
				autocomplete: 'userId';
				yourself);
		addComponent: ((LuiLabelWithInputComponent onSlotNamed: 'password' model: self model)
				beVerticalDisplay;
				beCurrentPasswordAutocomplete;
				yourself);
		addComponent: (LuiErrorMessage named: 'signinError');
		addComponent: ((LuiSignInButton new)
				"beDisabled;"
				serializeForm;
				onClick: [
						[ self signInUser] 
							on: LcsSigninError 
							do: [ :s |
								(self componentNamed: 'signinError') text: s messageText.
							]. 
							] 
					updateComponents: { 
						[ self rootComponent mainForm currentSwitchableComponent ].
						[ self rootComponent navigationBar ] };
				yourself);
		addComponent: self newToSeasGroup.
	^ self
]

{ #category : 'building' }
LuiSignInPresenter >> createAnAccountMessagePresenter [
	^ LuiUserRegistrationPresenter named: 'userRegistrationPresenter' model: LcsUserRegistrationProcess new
]

{ #category : 'building' }
LuiSignInPresenter >> newToSeasGroup [
	| item |
	(item := LuiDiv named: 'newToSeasMessageGroup')
			cssClass: LuiCssClassesMap / #newToSeasMessageGroup;
			addComponent: (
				(LuiDiv named: 'newToSeasMessage')
					text: 'New to SEAS Monmout? ';
					yourself);
			addComponent: (
				(LuiAnchor named: 'createAnAccountAnchor')
					url: '#';
					text: 'Create an account';
					onClickExecute: [ item rootComponent switchMainComponentTo: self createAnAccountMessagePresenter ] 
						update: [ item rootComponent currentSwitchableComponent ]
						update: [ item rootComponent navigationBar ];
					yourself).
	^ item
]

{ #category : 'building' }
LuiSignInPresenter >> signInUser [
	self model signInUser ifTrue: [ self rootComponent switchToHomePresenter ]
]
