// import 'package:silicon_grid/generated/json/base/json_field.dart';
// import 'package:silicon_grid/generated/json/model_validation_failure_entity.g.dart';
// import 'dart:convert';
//
// @JsonSerializable()
// class ModelValidationFailureEntity {
// 	List<ModelValidationFailureDetail>? detail = [];
//
// 	ModelValidationFailureEntity();
//
// 	factory ModelValidationFailureEntity.fromJson(Map<String, dynamic> json) => $ModelValidationFailureEntityFromJson(json);
//
// 	Map<String, dynamic> toJson() => $ModelValidationFailureEntityToJson(this);
//
// 	@override
// 	String toString() {
// 		return jsonEncode(this);
// 	}
// }
//
// @JsonSerializable()
// class ModelValidationFailureDetail {
// 	List<String>? loc = [];
// 	String? msg = '';
// 	String? type = '';
// 	ModelValidationFailureDetailCtx? ctx;
//
// 	ModelValidationFailureDetail();
//
// 	factory ModelValidationFailureDetail.fromJson(Map<String, dynamic> json) => $ModelValidationFailureDetailFromJson(json);
//
// 	Map<String, dynamic> toJson() => $ModelValidationFailureDetailToJson(this);
//
// 	@override
// 	String toString() {
// 		return jsonEncode(this);
// 	}
// }
//
// @JsonSerializable()
// class ModelValidationFailureDetailCtx {
// 	@JSONField(name: "limit_value")
// 	int? limitValue = 0;
//
// 	ModelValidationFailureDetailCtx();
//
// 	factory ModelValidationFailureDetailCtx.fromJson(Map<String, dynamic> json) => $ModelValidationFailureDetailCtxFromJson(json);
//
// 	Map<String, dynamic> toJson() => $ModelValidationFailureDetailCtxToJson(this);
//
// 	@override
// 	String toString() {
// 		return jsonEncode(this);
// 	}
// }