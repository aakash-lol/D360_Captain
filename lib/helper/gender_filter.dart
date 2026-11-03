bool genderAllowsService(String? name, String? gender) {
  if (gender == null || gender.isEmpty) return true;

  final n = (name ?? '').toLowerCase().replaceAll('_', ' ');
  final g = gender.toLowerCase();

  final isFemale =
      RegExp(r'\b(female|girls?|women|ladies)\b').hasMatch(n);
  final isMale = RegExp(r'\b(male|men|boys?)\b').hasMatch(n);

  // 1. Name says the gender explicitly: follow it
  if (isFemale || isMale) {
    return g == 'female' ? isFemale : isMale;
  }

  // 2. Male-only services that don't have "male" in the name
  final maleOnly = RegExp(
    r'\brunners?\b|driver\s*cum\s*bouncer|bouncer\s*cum\s*driver',
  ).hasMatch(n);

  if (maleOnly) return g == 'male';

  // 3. Anything else is shown to everyone (e.g. Hotel Grads for Odessey)
  return true;
}