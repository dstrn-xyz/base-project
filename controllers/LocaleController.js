import { Locale } from 'dframework';

const SUPPORTED_LOCALES = ['en', 'ja'];

export default class LocaleController {
  async set(req) {
    const locale = req.params?.locale;
    if (SUPPORTED_LOCALES.includes(locale)) {
      await Locale.set(locale);
    }
    return back();
  }
}