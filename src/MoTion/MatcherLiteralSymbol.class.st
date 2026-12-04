"
I match a Symbol literal. I behave exactly like MatcherLiteralString.
"
Class {
	#name : 'MatcherLiteralSymbol',
	#superclass : 'MatcherLiteralString',
	#category : 'MoTion-matcher',
	#package : 'MoTion',
	#tag : 'matcher'
}

{ #category : 'instance creation' }
MatcherLiteralSymbol class >> of: aSymbol [
    ^ self new value: aSymbol
]
