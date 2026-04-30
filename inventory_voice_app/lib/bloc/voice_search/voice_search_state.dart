import 'package:equatable/equatable.dart';
import '../../data/models/item_model.dart';

abstract class VoiceSearchState extends Equatable {
  const VoiceSearchState();

  @override
  List<Object?> get props => [];
}

class VoiceSearchInitial extends VoiceSearchState {
  const VoiceSearchInitial();
}

class VoiceListening extends VoiceSearchState {
  final String recognizedText;
  const VoiceListening({this.recognizedText = ''});

  @override
  List<Object?> get props => [recognizedText];
}

class VoiceSearching extends VoiceSearchState {
  final String query;
  const VoiceSearching(this.query);

  @override
  List<Object?> get props => [query];
}

class VoiceSearchFound extends VoiceSearchState {
  final ItemModel item;
  final String query;
  const VoiceSearchFound({required this.item, required this.query});

  @override
  List<Object?> get props => [item, query];
}

class VoiceSearchNotFound extends VoiceSearchState {
  final String query;
  const VoiceSearchNotFound(this.query);

  @override
  List<Object?> get props => [query];
}

class VoiceSearchError extends VoiceSearchState {
  final String message;
  const VoiceSearchError(this.message);

  @override
  List<Object?> get props => [message];
}

class VoiceNotAvailable extends VoiceSearchState {
  const VoiceNotAvailable();
}
