# Standalone Prometheus exporter for the Resque consumer pod (SRE-3266).
#
# The consumer runs `rails resque:workers` and has no web server, so it cannot
# be scraped the way the API pod is. This rackup boots the Rails environment —
# which runs the initializers that configure the shared DirectFileStore and
# register the yabeda metric definitions — then serves the aggregated /metrics
# over HTTP. The resque worker forks write metrics into the same
# PROMETHEUS_MULTIPROC_DIR; this process reads and rolls them up on scrape.
#
# Launched from scripts/workers as: rackup metrics.ru -o 0.0.0.0 -p $METRICS_PORT
require ::File.expand_path("config/environment", __dir__)
require "yabeda/prometheus/exporter"

# `Exporter` is Rack middleware (subclass of Prometheus::Middleware::Exporter),
# not a standalone app — calling `.new` here passes 0 args and crashes
# (SRE-3266). `rack_app` wraps it in a Rack::Builder that serves the aggregated
# DirectFileStore metrics at /metrics (the upstream middleware default path the
# consumer ServiceMonitor scrapes).
run Yabeda::Prometheus::Exporter.rack_app
