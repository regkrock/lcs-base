Class {
	#name : 'LuiPrototypeStandardPageLayoutTemplate',
	#superclass : 'LuiStandardPageLayoutTemplate',
	#category : 'Lcs-WebComponents-Core',
	#package : 'Lcs-WebComponents',
	#tag : 'Core'
}

{ #category : 'components - definition' }
LuiPrototypeStandardPageLayoutTemplate >> brandComponentDefinition [
	^ super brandComponentDefinition
		brandName: '';
		yourself
]

{ #category : 'as yet unclassified' }
LuiPrototypeStandardPageLayoutTemplate >> homeMenuItemComponentDefinition [
	| item |
	^ (item := LuiMenuItem named: 'homeMenuItem')
		cssClass: LuiCssClassesMap / #'nav-item';
		beButtonType;
		buttonLabel: 'Home';
		buttonOnClickExecute: [ item rootComponent switchToHomePresenter ]
			update: [ item rootComponent currentSwitchableComponent ]
			update: [ item rootComponent navigationBar ];
		title: 'Home Menu Item';
		yourself
]

{ #category : 'as yet unclassified' }
LuiPrototypeStandardPageLayoutTemplate >> navigationMenuDefinition [
	^ super navigationMenuDefinition
		addComponent: self homeMenuItemComponentDefinition;
		addComponent: self signInMenuItemComponentDefinition;
		"addComponent: self contactSubenuComponentDefinition;
		addComponent: self aboutContactItemDefinition;
		addComponent: self socialMediaBarComponentDefinition;"
		yourself
]

{ #category : 'as yet unclassified' }
LuiPrototypeStandardPageLayoutTemplate >> signInMenuItemComponentDefinition [
	| item |
	^ (item := LuiMenuItem named: 'signInMenuItem')
		beButtonType;
		buttonLabel: 'Sign In';
		buttonOnClickExecute: [ item rootComponent switchMainComponentTo: self signInPresenterDefinition]
			update: [ item rootComponent currentSwitchableComponent ]
			update: [ item rootComponent navigationBar ];
		title: 'Sign In Menu Item';
		yourself
]

{ #category : 'components - definition' }
LuiPrototypeStandardPageLayoutTemplate >> signInPresenterDefinition [
	^ (LuiDiv named: 'signInWrapper')
		cssClass: LuiCssClassesMap / #signInWrapper;
		addComponent: (LuiSignInPresenter named: 'signInPresenter' model: LcsSignInProcess new);
		yourself
]
