import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sakanak_app/features/home/data/models/offer_model.dart';
import 'package:sakanak_app/features/home/data/models/offer_request_model.dart';
import 'package:sakanak_app/features/home/data/repo/offer_repo.dart';

part 'offer_state.dart';

class OfferCubit extends Cubit<OfferState> {
  OfferCubit({required this.repo}) : super(OfferInitial());
  final OfferRepo repo;

  Future<void> relocation({required OfferRequestModel model}) async {
    emit(OfferLoading());
    final response = await repo.relocation(model: model);
    response.fold(
      (err) => emit(OfferFailure(err: err.message)),
      (OfferModel) => emit(OfferSucces(offerModel: OfferModel)),
    );
  }
}
