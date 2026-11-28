import 'package:freezed_annotation/freezed_annotation.dart';

part 'server_urls.freezed.dart';

/// The two servers the application talks to.
/// They are separate: the accounts are managed by FlorAccess, shared by several applications.
@freezed
abstract class ServerUrls with _$ServerUrls {
  const factory ServerUrls({
    /// Address of the authentication API (FlorAccess), without trailing slash.
    required String authUrl,

    /// Address of the Econoris API, without trailing slash.
    required String dataUrl,
  }) = _ServerUrls;
}
