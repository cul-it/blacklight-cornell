# frozen_string_literal: true

workers 4
preload_app!

# Puma 8 binds to :: (IPv6) by default when an IPv6 interface is available.
# Keep the pre-8 IPv4 bind so ECS port mappings and health checks are unaffected.
bind "tcp://0.0.0.0:#{ENV.fetch('PORT', 9292)}"
