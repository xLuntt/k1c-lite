// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rpc_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RpcReponse _$RpcReponseFromJson(Map<String, dynamic> json) => _RpcReponse(
  jsonrpc: json['jsonrpc'] as String,
  id: const StringIntegerConverter().fromJson(json['id'] as Object),
  result: json['result'] as Map<String, dynamic>,
);

Map<String, dynamic> _$RpcReponseToJson(_RpcReponse instance) =>
    <String, dynamic>{
      'jsonrpc': instance.jsonrpc,
      'id': const StringIntegerConverter().toJson(instance.id),
      'result': instance.result,
    };
