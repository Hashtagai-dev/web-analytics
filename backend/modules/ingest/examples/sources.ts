// Reference: where did the visit come from? UTM parameters win; otherwise the referrer domain decides.
export type Channel = 'Direct' | 'Organic Search' | 'Paid Search' | 'Organic Social' | 'Paid Social' | 'Email' | 'Referral';

export interface Source { channel: Channel; source: string; utm: Partial<Record<'source' | 'medium' | 'campaign' | 'term' | 'content', string>> }

const SEARCH = /(^|\.)(google|bing|duckduckgo|yahoo|yandex|baidu|ecosia|brave|startpage|qwant)\./;
const SOCIAL = /(^|\.)(facebook|instagram|t|twitter|x|linkedin|lnkd|reddit|youtube|tiktok|pinterest|threads|bsky|mastodon\.social|news\.ycombinator)\.(com|co|in|app|net|social)$|(^|\.)l\.facebook\.com$/;
const EMAIL = /(^|\.)mail\.|(^|\.)outlook\.(live|office)\.com$|(^|\.)proton\.me$/;
const SOURCE_NAMES: Record<string, string> = { 't.co': 'Twitter', 'x.com': 'Twitter', 'lnkd.in': 'LinkedIn', 'news.ycombinator.com': 'Hacker News', 'l.facebook.com': 'Facebook' };

export function classifySource(pageUrl: string, referrer: string | null): Source {
  const url = new URL(pageUrl);
  const utm = Object.fromEntries(
    ['source', 'medium', 'campaign', 'term', 'content']
      .map((key) => [key, url.searchParams.get(`utm_${key}`)?.trim().toLowerCase()])
      .filter(([, value]) => value),
  ) as Source['utm'];

  const referrerHost = hostOf(referrer);
  const isInternal = referrerHost === url.hostname.replace(/^www\./, '');

  if (utm.medium || utm.source) {
    const medium = utm.medium ?? '';
    const source = utm.source ?? referrerHost ?? 'unknown';
    const paid = /^(cpc|ppc|paid|paidsearch|paid_social|paidsocial|display|cpm)$/.test(medium);
    if (/email|newsletter/.test(medium)) return { channel: 'Email', source, utm };
    if (paid) return { channel: SOCIAL.test(`${source}.com`) || /social/.test(medium) ? 'Paid Social' : 'Paid Search', source, utm };
    if (/social/.test(medium)) return { channel: 'Organic Social', source, utm };
  }

  if (!referrerHost || isInternal) return { channel: 'Direct', source: utm.source ?? 'Direct / None', utm };
  const source = utm.source ?? SOURCE_NAMES[referrerHost] ?? referrerHost;
  // Webmail first: mail.google.com is Gmail, not Google search.
  if (EMAIL.test(referrerHost)) return { channel: 'Email', source, utm };
  if (SEARCH.test(referrerHost)) return { channel: 'Organic Search', source, utm };
  if (SOCIAL.test(referrerHost)) return { channel: 'Organic Social', source, utm };
  return { channel: 'Referral', source, utm };
}

function hostOf(referrer: string | null): string | undefined {
  if (!referrer) return undefined;
  try {
    return new URL(referrer).hostname.replace(/^www\./, '');
  } catch {
    return undefined;
  }
}
