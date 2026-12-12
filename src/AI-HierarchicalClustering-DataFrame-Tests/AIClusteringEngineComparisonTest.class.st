"
This class is used to compare the behaviour of Pharo's hierarchical clustering with Python's behaviour on circles, moons and blobs datasets, using single, complete, average and wards linkages.
For better comparison, datasets are created in Python and stored as csv files in the same folder. The datasets are loaded in Pharo with the loadDatasets method, and the clusterings are shown with the plot method.
An example of Python script to generate and visualize clusterings can be found here: https://scikit-learn.org/stable/auto_examples/cluster/plot_linkage_comparison.html .
"
Class {
	#name : 'AIClusteringEngineComparisonTest',
	#superclass : 'Object',
	#instVars : [
		'datasets',
		'linkageMethods',
		'numbersOfClusters'
	],
	#category : 'AI-HierarchicalClustering-DataFrame-Tests',
	#package : 'AI-HierarchicalClustering-DataFrame-Tests'
}

{ #category : 'accessing' }
AIClusteringEngineComparisonTest >> datasets [

	^ datasets
]

{ #category : 'accessing' }
AIClusteringEngineComparisonTest >> datasets: anObject [

	datasets := anObject
]

{ #category : 'accessing' }
AIClusteringEngineComparisonTest >> defaultFileLocation [
	"Put here the absolute path to the directory where the datasets are stored"

	^ nil
]

{ #category : 'initialization' }
AIClusteringEngineComparisonTest >> initialize [

	datasets := self loadDatasets.
	linkageMethods := { #singleLinkage. #averageLinkage. #completeLinkage. #wardsMethod }.
	numbersOfClusters := { 2. 2. 3 }
]

{ #category : 'accessing' }
AIClusteringEngineComparisonTest >> linkageMethods [

	^ linkageMethods
]

{ #category : 'accessing' }
AIClusteringEngineComparisonTest >> linkageMethods: anObject [

	linkageMethods := anObject
]

{ #category : 'loading' }
AIClusteringEngineComparisonTest >> loadDatasets [

	| circles moons blobs |
	circles := (DataFrame
		            readFromCsv: (self defaultFileLocation , 'circles.csv') asFileReference
		            withColumnNames: { 'x'. 'y' }
		            separator: $,) collect: [ :row | row collect: #asNumber ].
	moons := (DataFrame
		          readFromCsv: (self defaultFileLocation , 'moons.csv') asFileReference
		          withColumnNames: { 'x'. 'y' }
		          separator: $,) collect: [ :row | row collect: #asNumber ].
	blobs := (DataFrame
		          readFromCsv: (self defaultFileLocation , 'blobs.csv') asFileReference
		          withColumnNames: { 'x'. 'y' }
		          separator: $,) collect: [ :row | row collect: #asNumber ].
	^ {
		  circles.
		  moons.
		  blobs }
]

{ #category : 'accessing' }
AIClusteringEngineComparisonTest >> numbersOfClusters [

	^ numbersOfClusters
]

{ #category : 'accessing' }
AIClusteringEngineComparisonTest >> numbersOfClusters: anObject [

	numbersOfClusters := anObject
]

{ #category : 'rendering' }
AIClusteringEngineComparisonTest >> plot [

	<script: 'self new plot open'>
	| canvas layout |
	canvas := RSCanvas new.

	datasets withIndexDo: [ :dataset :index |
			| normalizedDataset |
			normalizedDataset := dataset normalizedUsing: AIStandardizationNormalizer new.

			linkageMethods do: [ :linkage |
					| numberOfCluster clusty clusters compChart |
					numberOfCluster := numbersOfClusters at: index.
					clusty := AIClusterEngine with: normalizedDataset.
					clusty hierarchicalClusteringUsing: linkage.
					clusters := clusty dendrogram breakInto: numberOfCluster.
					compChart := RSCompositeChart new.
					clusters do: [ :cluster | compChart add: (RSScatterPlot new x: (cluster collect: #first) y: (cluster collect: #second)) ].
					compChart colors: NSScale category10.
					compChart removeAllTicks.
					index = 1 ifTrue: [ compChart title: linkage ].
					canvas add: compChart asShape ] ].

	layout := RSGridLayout on: canvas shapes.
	canvas @ RSCanvasController.
	^ canvas
]
