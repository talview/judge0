# Judge0 application-level Prometheus metrics (SRE-3266).
#
# yabeda-rails (HTTP request histograms) and yabeda-puma-plugin (web-pool
# saturation) auto-register their own metrics via railties when their gems are
# present. This file declares the Judge0-specific business metrics emitted from
# IsolateJob — the executor is where submissions actually run, so it owns the
# signals that matter most: throughput by language/status and isolate timing.
#
# Cardinality is intentionally bounded: `language` (~60 enumerated languages)
# and `status` (~14 enumerated Judge0 statuses). Never add a per-submission or
# per-token label here — that would explode series count on the shared
# Prometheus (p009).
Yabeda.configure do
  group :judge0 do
    counter :submissions_total,
            comment: "Judge0 submissions processed by the executor, by language and final status",
            tags: %i[language status]

    histogram :isolate_cpu_seconds,
              comment: "isolate-reported CPU time per submission run, by language",
              unit: :seconds,
              buckets: [0.05, 0.1, 0.25, 0.5, 1, 2, 5, 10, 20, 40, 60],
              tags: %i[language]

    histogram :isolate_wall_seconds,
              comment: "isolate-reported wall-clock time per submission run, by language",
              unit: :seconds,
              buckets: [0.05, 0.1, 0.25, 0.5, 1, 2, 5, 10, 20, 40, 60, 90],
              tags: %i[language]
  end
end
