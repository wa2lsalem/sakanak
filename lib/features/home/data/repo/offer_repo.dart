import 'package:dartz/dartz.dart';
import 'package:sakanak_app/core/api/api_consumer.dart';
import 'package:sakanak_app/core/api/end_ponits.dart';
import 'package:sakanak_app/core/errors/error_model.dart';
import 'package:sakanak_app/core/errors/exceptions.dart';
import 'package:sakanak_app/features/home/data/models/offer_model.dart';
import 'package:sakanak_app/features/home/data/models/offer_request_model.dart';

class OfferRepo {
  final ApiConsumer api;

  OfferRepo({required this.api});

  Future<Either<ErrorModel, OfferModel>> relocation({
    required OfferRequestModel model,
  }) async {
    try {
      final response = await api.post(
        EndPoints.relocation,

        data: model.toJson(),
      );
      return Right(OfferModel.fromJson(response));
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(message: e.toString()));
    }
  }
}
