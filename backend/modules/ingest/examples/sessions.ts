// Reference: no cookies, so a "visitor" is a hash that changes daily, and a "session" is that visitor's
// events with less than 30 minutes between them. The server keeps the open session per visitor in Redis.
import { createHash } from 'node:crypto';

export const SESSION_TIMEOUT_MS = 30 * 60 * 1000;

export function visitorId(dailySalt: string, siteId: string, ip: string, userAgent: string): string {
  return createHash('sha256').update(`${dailySalt}|${siteId}|${ip}|${userAgent}`).digest('hex').slice(0, 24);
}

export interface OpenSession { id: string; lastEventAt: number }

export interface SessionDecision { sessionId: string; isNew: boolean }

/** Continue the open session, or start a new one after 30 minutes of silence (or at the salt rotation). */
export function assignSession(open: OpenSession | undefined, now: number, newId: () => string): SessionDecision {
  if (open && now - open.lastEventAt < SESSION_TIMEOUT_MS) return { sessionId: open.id, isNew: false };
  return { sessionId: newId(), isNew: true };
}
