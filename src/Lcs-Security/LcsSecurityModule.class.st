Class {
	#name : 'LcsSecurityModule',
	#superclass : 'LcsBaseSecurityModule',
	#instVars : [
		'users',
		'currentUser',
		'securityRoles'
	],
	#category : 'Lcs-Security-Core',
	#package : 'Lcs-Security',
	#tag : 'Core'
}

{ #category : 'slot definitions' }
LcsSecurityModule class >> configurationSlotDefinition [
	<accessorSlotDefinition>
	^ self configurationSlotDefinitionOn: self moduleConfigurationClass
]

{ #category : 'slot definitions' }
LcsSecurityModule class >> currentUserSlotDefinition [
	<accessorSlotDefinition>
	^ LcsMemberOfGlobalCollectionSlot new
		slotName: 'currentUser';
		collectionSlotName: 'users';
		collectionSlotModuleName: self defaultModuleName;
		initialValueBlock: [ :securityModule | securityModule users superuser ];
		addSlotType: LcsBaseUser;
		priority: 60;
		yourself
]

{ #category : 'configuration' }
LcsSecurityModule class >> defaultModuleName [
	^ 'Security Module'
]

{ #category : 'configuration' }
LcsSecurityModule class >> moduleConfigurationClass [
	^ LcsSecurityModuleConfiguration
]

{ #category : 'configuration' }
LcsSecurityModule class >> owningModules [
	<owningModule: 'LcsDemoSystem' priority: 1>
	<owningModule: 'LcsWarRabbitLibrary' priority: 1>
	<owningModule: 'LxxPrototypeSystem' priority: 1>
	<owningModule: 'LcsSailingClubSystem' priority: 1>
	<owningModule: 'LcsBasicSystem' priority: 1>
]

{ #category : 'slot definitions' }
LcsSecurityModule class >> securityRolesSlotDefinition [
	<accessorSlotDefinition>
	^ LcsGlobalCollectionSlot new
		slotName: 'securityRoles';
		addSlotType: LcsSecurityRoles;
		addCollectionMemberType: LcsSecurityRole;
		loaderClass: LcsSecurityRolesLoader;
		yourself
]

{ #category : 'slot definitions' }
LcsSecurityModule class >> usersSlotDefinition [
	<accessorSlotDefinition>
	^ LcsGlobalCollectionSlot new
		priority: 1;
		slotName: 'users';
		addSlotType: LcsUsers;
		addCollectionMemberType: LcsBaseUser;
		yourself
]

{ #category : 'accessing' }
LcsSecurityModule >> currentUser [
	^ self slotVarNamed: 'currentUser' 
]

{ #category : 'accessing' }
LcsSecurityModule >> currentUser: anObject [
	self slotVarNamed: 'currentUser' put: anObject 
]

{ #category : 'asking' }
LcsSecurityModule >> guestuser [
	^ self users guestuser
]

{ #category : 'security' }
LcsSecurityModule >> hasPermissionToAddToSlot: aSlotDefinition in: aDomainObject [ 
	^ true
]

{ #category : 'security' }
LcsSecurityModule >> hasPermissionToReadSlot: aSlotDefinition in: aDomainObject [ 
	^ true
]

{ #category : 'security' }
LcsSecurityModule >> hasPermissionToWriteSlot: aSlotDefinition in: aDomainObject [ 
	^ true
]

{ #category : 'testing' }
LcsSecurityModule >> hasUserWithId: aString [
	^ self users hasUserWithId: aString
]

{ #category : 'loading' }
LcsSecurityModule >> loadData [
	super loadData.
	self users superuser.
	self users guestuser.
	self currentUser: self superuser
]

{ #category : 'accessing' }
LcsSecurityModule >> securityRoles [
	^ self slotVarNamed: 'securityRoles' 
]

{ #category : 'accessing' }
LcsSecurityModule >> securityRoles: anObject [
	self slotVarNamed: 'securityRoles' put: anObject 
]

{ #category : 'events' }
LcsSecurityModule >> signOutCurrentUser [
	self currentUser: self guestuser
]

{ #category : 'asking' }
LcsSecurityModule >> superuser [
	^ self users superuser
]

{ #category : 'acceesing' }
LcsSecurityModule >> userWithId: aString [
	^ self users userWithId: aString
]

{ #category : 'security' }
LcsSecurityModule >> userWithUuid: aUserUuid [
	^ self users userWithUuid: aUserUuid
]

{ #category : 'accessing' }
LcsSecurityModule >> users [
	^ self slotVarNamed: 'users' 
]

{ #category : 'accessing' }
LcsSecurityModule >> users: anObject [
	self slotVarNamed: 'users' put: anObject 
]
