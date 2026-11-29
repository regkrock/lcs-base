Class {
	#name : 'LuiSignInPresenter',
	#superclass : 'LuiPresenter',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'building' }
LuiSignInPresenter >> buildComponents [
	self addComponent: (LuiDiv named: LuiCssClassesMap / #signInWrapper).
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
		addComponent: ((LuiSignInButton named: 'signIn')
				beDisabled;
				cssClass: LuiCssClassesMap / #signInButton;
				text: 'Sign In';
				serializeForm;
				onClick: [
						[ self model signInUser ] 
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
	^ (LuiMessagePresenter named: 'createAnAccount')
		message: 'Create An Account From';
		yourself
]

{ #category : 'building' }
LuiSignInPresenter >> newToSeasGroup [
	| item |
	(item := LuiDiv named: 'newToSeasMessageGroup')
			cssClass: LuiCssClassesMap / #'newToSeasMessageGroup';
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
