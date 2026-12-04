"
I match a String or Symbol that contains my value (case sensitive). In a collection, I match if any String or Symbol element contains it. An empty value never matches.

Special characters are taken literally (no regex). Create me with String>>#asSubstringMatcher:
```
ClassA % {
   #property <=> 'param' asSubstringMatcher.
}
```
"
Class {
	#name : 'MatcherSubstring',
	#superclass : 'MatcherLiteralString',
	#category : 'MoTion-matcher',
	#package : 'MoTion',
	#tag : 'matcher'
}

{ #category : 'matching' }
MatcherSubstring >> matchesString: aStringOrSymbol [
	"Answer true if aStringOrSymbol contains my value (case sensitive). An empty value never matches."

	value isEmpty ifTrue: [ ^ false ].
	^ aStringOrSymbol asString includesSubstring: value asString
]
