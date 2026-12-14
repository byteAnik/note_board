// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mockNoticeApi)
final mockNoticeApiProvider = MockNoticeApiProvider._();

final class MockNoticeApiProvider
    extends $FunctionalProvider<MockNoticeApi, MockNoticeApi, MockNoticeApi>
    with $Provider<MockNoticeApi> {
  MockNoticeApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockNoticeApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockNoticeApiHash();

  @$internal
  @override
  $ProviderElement<MockNoticeApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MockNoticeApi create(Ref ref) {
    return mockNoticeApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockNoticeApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockNoticeApi>(value),
    );
  }
}

String _$mockNoticeApiHash() => r'a8ecce986b98adc8e1bea52f1ebb30093ab038f2';

@ProviderFor(getNotesRepo)
final getNotesRepoProvider = GetNotesRepoProvider._();

final class GetNotesRepoProvider
    extends $FunctionalProvider<GetNotesRepo, GetNotesRepo, GetNotesRepo>
    with $Provider<GetNotesRepo> {
  GetNotesRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNotesRepoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNotesRepoHash();

  @$internal
  @override
  $ProviderElement<GetNotesRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetNotesRepo create(Ref ref) {
    return getNotesRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNotesRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNotesRepo>(value),
    );
  }
}

String _$getNotesRepoHash() => r'c7f884bd70a902835eff5e9778beae4db6c0315e';

/// 'all', 'unread' or a category name from the API.

@ProviderFor(NoticeFilter)
final noticeFilterProvider = NoticeFilterProvider._();

/// 'all', 'unread' or a category name from the API.
final class NoticeFilterProvider
    extends $NotifierProvider<NoticeFilter, String> {
  /// 'all', 'unread' or a category name from the API.
  NoticeFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterHash();

  @$internal
  @override
  NoticeFilter create() => NoticeFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$noticeFilterHash() => r'b578992ce8093805e660197074b05fe82c44e78c';

/// 'all', 'unread' or a category name from the API.

abstract class _$NoticeFilter extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(OpenedNoticeId)
final openedNoticeIdProvider = OpenedNoticeIdProvider._();

final class OpenedNoticeIdProvider
    extends $NotifierProvider<OpenedNoticeId, String?> {
  OpenedNoticeIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openedNoticeIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openedNoticeIdHash();

  @$internal
  @override
  OpenedNoticeId create() => OpenedNoticeId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$openedNoticeIdHash() => r'f8f6db6b421ecdbf802830b6acb8a8aed3638d69';

abstract class _$OpenedNoticeId extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Holds an [AsyncValue] itself instead of using an async `build`, because
/// the optimistic updates and rollbacks need to set the list directly.

@ProviderFor(NoticeController)
final noticeControllerProvider = NoticeControllerProvider._();

/// Holds an [AsyncValue] itself instead of using an async `build`, because
/// the optimistic updates and rollbacks need to set the list directly.
final class NoticeControllerProvider
    extends $NotifierProvider<NoticeController, AsyncValue<List<NoticeModel>>> {
  /// Holds an [AsyncValue] itself instead of using an async `build`, because
  /// the optimistic updates and rollbacks need to set the list directly.
  NoticeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeControllerHash();

  @$internal
  @override
  NoticeController create() => NoticeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<NoticeModel>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<NoticeModel>>>(
        value,
      ),
    );
  }
}

String _$noticeControllerHash() => r'1916ac26a31c55bb26a56711c39388406fcee05d';

/// Holds an [AsyncValue] itself instead of using an async `build`, because
/// the optimistic updates and rollbacks need to set the list directly.

abstract class _$NoticeController
    extends $Notifier<AsyncValue<List<NoticeModel>>> {
  AsyncValue<List<NoticeModel>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<NoticeModel>>,
              AsyncValue<List<NoticeModel>>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<NoticeModel>>,
                AsyncValue<List<NoticeModel>>
              >,
              AsyncValue<List<NoticeModel>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
