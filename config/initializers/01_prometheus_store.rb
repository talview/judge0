# Configure prometheus-client to use a multi-process file store (SRE-3266).
#
# Judge0 runs several processes per pod that all touch the same metrics:
#   - the API pod runs Puma in cluster mode (RAILS_SERVER_PROCESSES workers),
#   - the consumer pod runs `rails resque:workers` which forks a child per job.
# Without a shared store each process keeps its own in-memory counters and a
# /metrics scrape would return only the serving process's slice. DirectFileStore
# writes per-process .bin files into a shared directory; the scraping process
# aggregates every file on read, so cluster workers and resque forks roll up
# correctly.
#
# The directory only has to be shared by processes in the SAME container (the
# writers and the exporter are co-located per pod), so a plain path works — no
# k8s volume is required. PROMETHEUS_MULTIPROC_DIR lets the chart point it at a
# tmpfs emptyDir if desired. The container filesystem is fresh on every restart,
# so there are no stale .bin files from a previous PID to clean up.
#
# Drop this whole file once Judge0 is upgraded off Rails 5 and a single-process
# metrics model is viable.
require "fileutils"
require "prometheus/client"
require "prometheus/client/data_stores/direct_file_store"

multiproc_dir = ENV.fetch("PROMETHEUS_MULTIPROC_DIR", "/tmp/prometheus")
FileUtils.mkdir_p(multiproc_dir)

Prometheus::Client.config.data_store =
  Prometheus::Client::DataStores::DirectFileStore.new(dir: multiproc_dir)
