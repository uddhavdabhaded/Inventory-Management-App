import 'package:equatable/equatable.dart';

abstract class VoiceSearchEvent extends Equatable {
  const VoiceSearchEvent();

  @override
  List<Object?> get props => [];
}

class StartListening extends VoiceSearchEvent {
  const StartListening();
}

class StopListening extends VoiceSearchEvent {
  const StopListening();
}

class SpeechResult extends VoiceSearchEvent {
  final String text;
  const SpeechResult(this.text);

  @override
  List<Object?> get props => [text];
}

class SearchItem extends VoiceSearchEvent {
  final String query;
  const SearchItem(this.query);

  @override
  List<Object?> get props => [query];
}

class ResetVoiceSearch extends VoiceSearchEvent {
  const ResetVoiceSearch();
}
