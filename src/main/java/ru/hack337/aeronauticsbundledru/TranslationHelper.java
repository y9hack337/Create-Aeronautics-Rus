package ru.hack337.aeronauticsbundledru;

public final class TranslationHelper {

	private TranslationHelper() {
	}

	public static String translate(String original) {
		if (original == null || original.isEmpty()) {
			return original;
		}

		String translated = GeneratedTranslations.MAP.get(original);
		return translated != null ? translated : original;
	}
}
