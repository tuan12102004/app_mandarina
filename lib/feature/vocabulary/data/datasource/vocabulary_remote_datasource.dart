import 'dart:io';

import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/data/models/hanzi_model/hanzi_model.dart';
import 'package:dio/dio.dart';
import '../../../../common/enums/dio_method.dart';
import '../../../../common/models/api_res/api_res_model.dart';

abstract interface class VocabularyRemoteDatasource {
  Future<List<HanziModel>> getAllVocabulary({
    required int page,
    required int limit,
    required String? liushuCategory,
    required String? search,
    required int? strokeMin,
    required int? strokeMax,
  });

  Future<List<HanziModel>> getAllVocabularyMyTeacher({
    required int page,
    required int limit,
    required String? liushuCategory,
    required String? search,
    required int? strokeMin,
    required int? strokeMax,
  });

  Future<HanziModel> getDetailVocabulary({required int id});

  Future<bool> addNewVocabulary({
    required File image,
    required String pinyin,
    required String liushuCategory,
    required String radical,
    required int strokeCount,
    required String meaning,
  });

  Future<bool> updateVocabulary({
    required int id,
    File? image,
    String? oldImage,
    String? pinyin,
    String? liushuCategory,
    String? radical,
    int? strokeCount,
    String? meaning,
  });
}

class VocabularyRemoteDatasourceImpl implements VocabularyRemoteDatasource {
  final DioClient dioClient;

  VocabularyRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<List<HanziModel>> getAllVocabulary({
    required int page,
    required int limit,
    required String? liushuCategory,
    required String? search,
    required int? strokeMin,
    required int? strokeMax,
  }) async {
    try {
      final params = <String, dynamic>{
        'page': page,
        'limit': limit,
      };

      if (liushuCategory != null) {
        params['liushu_category'] = liushuCategory;
      }

      if (search != null && search.isNotEmpty) {
        params['search'] = search;
      }

      if (strokeMin != null) {
        params['stroke_min'] = strokeMin;
      }

      if (strokeMax != null) {
        params['stroke_max'] = strokeMax;
      }

      final res = await dioClient.request(
        ApiConsts.getAllLessonVocaList,
        DioMethod.get,
        param: params,
      );

      if (res.statusCode != 200) throw ServerException(err: '');

      final dataParser = ApiResModel<List<HanziModel>>.fromJson(
        res.data,
        (rawJson) => (rawJson as List<dynamic>)
            .map((e) => HanziModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

      return dataParser.data!;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<List<HanziModel>> getAllVocabularyMyTeacher({
    required int page,
    required int limit,
    required String? liushuCategory,
    required String? search,
    required int? strokeMin,
    required int? strokeMax,
  }) async {
    try {
      final params = <String, dynamic>{
        'page': page,
        'limit': limit,
      };

      if (liushuCategory != null) {
        params['liushu_category'] = liushuCategory;
      }

      if (search != null && search.isNotEmpty) {
        params['search'] = search;
      }

      if (strokeMin != null) {
        params['stroke_min'] = strokeMin;
      }

      if (strokeMax != null) {
        params['stroke_max'] = strokeMax;
      }

      final res = await dioClient.request(
        ApiConsts.getAllLessonVocaListMyTeacher,
        DioMethod.get,
        param: params,
      );

      if (res.statusCode != 200) throw ServerException(err: '');

      final dataParser = ApiResModel<List<HanziModel>>.fromJson(
        res.data,
        (rawJson) => (rawJson as List<dynamic>)
            .map((e) => HanziModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

      return dataParser.data!;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<HanziModel> getDetailVocabulary({required int id}) async {
    try {
      final res = await dioClient.request(
        '${ApiConsts.getDetailLessonVoca}/$id',
        DioMethod.get,
      );

      if (res.statusCode != 200) throw ServerException(err: '');

      final dataParser = ApiResModel<HanziModel>.fromJson(
        res.data,
        (rawJson) => HanziModel.fromJson(rawJson as Map<String, dynamic>),
      );

      return dataParser.data!;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<bool> addNewVocabulary({
    required File image,
    required String pinyin,
    required String liushuCategory,
    required String radical,
    required int strokeCount,
    required String meaning,
  }) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(image.path),
        'pinyin': pinyin,
        'liushu_category': liushuCategory,
        'radical': radical,
        'stroke_count': strokeCount,
        'meaning': meaning,
      });

      final res = await dioClient.request(
        ApiConsts.addNewLessonVoca,
        DioMethod.post,
        data: formData,
      );

      if (res.statusCode != 200) throw ServerException(err: '');
      return true;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<bool> updateVocabulary({
    required int id,
    File? image,
    String? pinyin,
    String? oldImage,
    String? liushuCategory,
    String? radical,
    int? strokeCount,
    String? meaning,
  }) async {
    try {
      final formData = FormData.fromMap({
        'id': id,
        if (image != null) 'image': await MultipartFile.fromFile(image.path),
        if (pinyin != null) 'pinyin': pinyin,
        if (image is String) 'image': image,
        if (liushuCategory != null) 'liushu_category': liushuCategory,
        if (radical != null) 'radical': radical,
        if (strokeCount != null) 'stroke_count': strokeCount,
        if (meaning != null) 'meaning': meaning,
      });

      final res = await dioClient.request(
        ApiConsts.updateLessonVoca,
        DioMethod.post,
        data: formData,
      );

      if (res.statusCode != 200) throw ServerException(err: '');
      return true;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }
}
