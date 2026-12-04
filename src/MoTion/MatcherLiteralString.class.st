"
I match a String exactly: the value must be a String or Symbol equal to mine, or a collection holding one.

For regular expressions, use String>>#asRegexMatcher (see MatcherRegex).
"
Class {
	#name : 'MatcherLiteralString',
	#superclass : 'MatcherLiteral',
	#category : 'MoTion-matcher',
	#package : 'MoTion',
	#tag : 'matcher'
}

{ #category : 'instance creation' }
MatcherLiteralString class >> of: aString [
    ^ self new value: aString
]

{ #category : 'matching' }
MatcherLiteralString >> match: aNewValue withContext: aContext [
	"Match aNewValue if it is a String or Symbol equal to my value, or a collection holding such a String or Symbol. Strings and Symbols are compared by their characters, so 'name' and #name match each other. For regular expressions, use String>>#asRegexMatcher."
	aContext isMatch: (aNewValue isString
			 ifTrue: [ self matchesString: aNewValue ]
			 ifFalse: [
				 aNewValue isCollection and: [
					 aNewValue anySatisfy: [ :each |
						 each isString and: [ self matchesString: each ] ] ] ]).
	^ { aContext }
]

{ #category : 'matching' }
MatcherLiteralString >> matchesString: aStringOrSymbol [
	^ value asString = aStringOrSymbol asString
]
