# Queries

Run on `https://grizik.tech/obs/` on 19 Dec, after about five minutes of traffic.

## Error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="danilalazarenko25"}[5m]))
  / sum by (env) (rate(app_requests_total{student="danilalazarenko25"}[5m]))
```

```
integration  0.0426
prod         0
```

Integration got `/cats?page=x` (a 500) every tenth round, prod got none.

## p95 latency

```promql
histogram_quantile(0.95,
  sum by (le, env) (rate(app_request_seconds_bucket{student="danilalazarenko25"}[5m])))
```

```
integration  0.0423 s
prod         0.0016 s
```

Integration's traffic includes `/visits`, which writes to Postgres; prod's does not.

## My question: which environment answers 404

```promql
sum by (env) (rate(app_requests_total{student="danilalazarenko25", status="404"}[5m]))
```

```
prod         0.066 per second
integration  (no series)
```

Prod got a typo, `/catz`, every tenth round. Its error rate above is still 0: a 404 is not counted as an error.
