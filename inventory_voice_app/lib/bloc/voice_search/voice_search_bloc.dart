import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speech_to_text/speech_to_text.dart';
import '../../data/repositories/inventory_repository.dart';
import 'voice_search_event.dart';
import 'voice_search_state.dart';

class VoiceSearchBloc extends Bloc<VoiceSearchEvent, VoiceSearchState> {
  final InventoryRepository _repository;
  final SpeechToText _speechToText = SpeechToText();
  bool _isInitialized = false;

  VoiceSearchBloc({required InventoryRepository repository})
      : _repository = repository,
        super(const VoiceSearchInitial()) {
    on<StartListening>(_onStartListening);
    on<StopListening>(_onStopListening);
    on<SpeechResult>(_onSpeechResult);
    on<SearchItem>(_onSearchItem);
    on<ResetVoiceSearch>(_onReset);
  }

  Future<void> _onStartListening(
    StartListening event,
    Emitter<VoiceSearchState> emit,
  ) async {
    if (!_isInitialized) {
      _isInitialized = await _speechToText.initialize(
        onError: (error) => add(VoiceSearchEvent == VoiceSearchError
            ? const StopListening()
            : const StopListening()),
      );
    }

    if (!_isInitialized) {
      emit(const VoiceNotAvailable());
      return;
    }

    emit(const VoiceListening());

    await _speechToText.listen(
      onResult: (result) {
        if (result.finalResult) {
          add(SpeechResult(result.recognizedWords));
        } else {
          add(SpeechResult(result.recognizedWords));
        }
      },
      listenFor: const Duration(seconds: 10),
      pauseFor: const Duration(seconds: 3),
      localeId: 'en_US',
    );
  }

  Future<void> _onStopListening(
    StopListening event,
    Emitter<VoiceSearchState> emit,
  ) async {
    await _speechToText.stop();
    emit(const VoiceSearchInitial());
  }

  Future<void> _onSpeechResult(
    SpeechResult event,
    Emitter<VoiceSearchState> emit,
  ) async {
    emit(VoiceListening(recognizedText: event.text));

    if (!_speechToText.isListening && event.text.isNotEmpty) {
      add(SearchItem(event.text));
    }
  }

  Future<void> _onSearchItem(
    SearchItem event,
    Emitter<VoiceSearchState> emit,
  ) async {
    if (event.query.trim().isEmpty) return;

    emit(VoiceSearching(event.query));

    try {
      final item = await _repository.searchItemByName(event.query.trim());
      if (item != null) {
        emit(VoiceSearchFound(item: item, query: event.query));
      } else {
        emit(VoiceSearchNotFound(event.query));
      }
    } catch (e) {
      emit(VoiceSearchError('Search failed: ${e.toString()}'));
    }
  }

  Future<void> _onReset(
    ResetVoiceSearch event,
    Emitter<VoiceSearchState> emit,
  ) async {
    if (_speechToText.isListening) {
      await _speechToText.stop();
    }
    emit(const VoiceSearchInitial());
  }

  @override
  Future<void> close() {
    _speechToText.cancel();
    return super.close();
  }
}
