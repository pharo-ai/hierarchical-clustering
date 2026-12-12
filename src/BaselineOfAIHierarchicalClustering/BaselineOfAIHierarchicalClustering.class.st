Class {
	#name : 'BaselineOfAIHierarchicalClustering',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfAIHierarchicalClustering',
	#package : 'BaselineOfAIHierarchicalClustering'
}

{ #category : 'baselines' }
BaselineOfAIHierarchicalClustering >> baseline: spec [

	<baseline>
	spec for: #( common ) do: [ "External dependencies"
			spec baseline: 'CollectionExtensions' with: [ spec repository: 'github://pharo-contributions/CollectionExtensions:v1.x.x' ].
			spec baseline: 'AIExternalDataFrame' with: [ spec repository: 'github://pharo-ai/external-dependencies' ].

			"pharo-ai dependencies"
			spec baseline: 'AIMooseLinearAlgebra' with: [ spec repository: 'github://pharo-ai/moose-linear-algebra:v1.0.0' ].

			"Packages"
			spec
				package: 'AI-HierarchicalClustering' with: [ spec requires: #( 'CollectionExtensions' 'AIMooseLinearAlgebra' ) ];
				package: 'AI-HierarchicalClustering-Tests' with: [ spec requires: #( 'AI-HierarchicalClustering' ) ];
				package: 'AI-HierarchicalClustering-DataFrame'
				with: [ spec requires: #( 'AI-HierarchicalClustering' 'AIExternalDataFrame' ) ];
				package: 'AI-HierarchicalClustering-DataFrame-Tests' with: [ spec requires: #( 'AI-HierarchicalClustering-DataFrame' ) ].

			"Groups"
			spec
				group: 'Core' with: #( 'AI-HierarchicalClustering' );
				group: 'Tests' with: #( 'AI-HierarchicalClustering' 'AI-HierarchicalClustering-Tests' );
				group: 'DataFrame' with: #( 'AI-HierarchicalClustering-DataFrame' 'AI-HierarchicalClustering-DataFrame-Tests' );
				group: 'default' with: #( 'Core' 'Tests' ) ]
]
