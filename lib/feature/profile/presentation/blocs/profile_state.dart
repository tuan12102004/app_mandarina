part of 'profile_bloc.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(false) bool isLoading,
    ProfileEntity? profile,
    Failure? failure,
}) = _ProfileState;
}
