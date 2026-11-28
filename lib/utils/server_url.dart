/// Validation of the server addresses typed by the user.
///
/// Only https is accepted: the requests carry the session (JWT) and financial data, and an
/// Android release refuses plain http anyway.
library;

/// Returns the address in the form stored and used by the application: without the spaces
/// around it nor the slashes at its end, so that `'$url/users'` gives a valid address.
String normalizeServerUrl(String typedUrl) {
  var normalizedUrl = typedUrl.trim();

  while (normalizedUrl.endsWith('/')) {
    normalizedUrl = normalizedUrl.substring(0, normalizedUrl.length - 1);
  }

  return normalizedUrl;
}

/// Returns why the address cannot be used as a server, or null when it can.
/// The message is shown to the user, under the field.
String? serverUrlError(String typedUrl) {
  final normalizedUrl = normalizeServerUrl(typedUrl);

  if (normalizedUrl.isEmpty) {
    return 'Adresse obligatoire';
  }

  final uri = Uri.tryParse(normalizedUrl);

  if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
    return 'Adresse invalide, par exemple https://api.example.com';
  }

  if (uri.scheme != 'https') {
    return 'L\'adresse doit commencer par https://';
  }

  /* The requests add their path after the address: a query or a fragment would end up in the middle */
  if (uri.hasQuery || uri.hasFragment) {
    return 'L\'adresse ne doit contenir ni « ? » ni « # »';
  }

  if (uri.userInfo.isNotEmpty) {
    return 'L\'adresse ne doit pas contenir d\'identifiant';
  }

  return null;
}
