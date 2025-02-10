# jiotogether_backend.model.CommonBlock

## Load the model package
```dart
import 'package:jiotogether_backend/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**key** | **String** | Key to compare (e.g. \"name\", \"createdAt\") | 
**operation** | **String** | Operation to perform, list of operations include \"equal\" and \"contains\" (for strings); \"gte\", \"lte\", \"gt\", \"lt\" (for integers or time strings) | 
**value** | [**JsonObject**](.md) | Value to compare, can be string, int, or time string | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


