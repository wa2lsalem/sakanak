part of 'offer_cubit.dart';

@immutable
sealed class OfferState {}

final class OfferInitial extends OfferState {}

final class OfferLoading extends OfferState {}

final class OfferFailure extends OfferState {
  final String err;

  OfferFailure({required this.err});
}

final class OfferSucces extends OfferState {
  final OfferModel offerModel;

  OfferSucces({required this.offerModel});
}
