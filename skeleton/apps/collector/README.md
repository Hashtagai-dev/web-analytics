# apps/collector

The event endpoint. It only:
1. validates;
2. computes the visitor hash (daily salt from Redis);
3. reads the country;
4. drops the IP;
5. `XADD`;
6. answers 202.

No database. No framework beyond Fastify/Hono. p95 target: 30 ms.
