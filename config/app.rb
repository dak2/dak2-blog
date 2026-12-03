# Application settings; see Cybertrain::Config for every option.
# Environment variables (PORT, CYBERTRAIN_ENV, CYBERTRAIN_DATABASE,
# CYBERTRAIN_SECRET_KEY_BASE, CYBERTRAIN_HOST, CYBERTRAIN_SESSION_SAME_SITE,
# CYBERTRAIN_SESSION_PARTITIONED, CYBERTRAIN_ALLOWED_HOSTS) are read before this block runs.
Cybertrain.configure do |c|
  # c.port = 3000
  # c.workers = 1

  # Development accepts localhost, 127.0.0.1 and [::1]. Add an exact
  # forwarding hostname here or via CYBERTRAIN_ALLOWED_HOSTS (comma-separated).
  # c.allowed_hosts << "my-preview.example.com"

  # Production marks the session cookie Secure (HTTPS only). Turn it
  # off only if production is really served over plain http://.
  # c.session_secure = false

  # Sent with every response; "" turns the header off.
  # c.permissions_policy = "camera=(), microphone=(), geolocation=()"

  # Content Security Policy, off until you set it. Start in report-only
  # mode, watch the browser console, then turn it on. The nonce lets
  # the tags csp_meta_tag, javascript_importmap_tags and
  # stylesheet_link_tag(nonce: true) through without "unsafe-inline".
  # When you list style-src, add nonce: true to the layout's
  # stylesheet_link_tag too, or the browser blocks the stylesheet.
  # c.content_security_policy do |p|
  #   p.default_src :self
  #   p.script_src :self, "https://cdn.jsdelivr.net"
  #   p.style_src :self
  # end
  # c.content_security_policy_nonce_directives = %w[script-src style-src]
  # c.content_security_policy_report_only = true

  # Translations (config/locales/*.yml). The default locale starts each
  # request; list more locales to accept them in I18n.locale= (and
  # pass I18n.available_locales to request.preferred_locale). A
  # missing key shows a marker, or raises
  # with i18n_raise_on_missing. To pick the locale per request, see
  # docs/guide/i18n.md (a set_locale before_action in
  # ApplicationController using request.preferred_locale).
  # c.i18n_default_locale = :en
  # c.i18n_available_locales = [:en, :ja]
  # c.i18n_raise_on_missing = true

  # Log lines as JSON objects (one per line) in production, for a
  # log collector; text otherwise. CYBERTRAIN_LOG_FORMAT sets the
  # format too, but an assignment here wins over the variable.
  # c.log_format = :json if c.production?
  # The request's tags on every log line it causes: :request_id (the
  # default) and :remote_ip (personal data, so off by default).
  # c.log_tags = [:request_id]
end

# Error reports go to a Sentry DSN (CYBERTRAIN_SENTRY_DSN, with
# require "cybertrain/error_reporter/sentry" in bin/<app>.rb) and to
# the subscribers added here. A subscriber is a class you write: a
# subclass of Cybertrain::ErrorSubscriber that defines report(event),
# which receives each Cybertrain::ErrorEvent on the reporter's own
# thread. bin/<app>.rb loads this file before app/, so define the
# class in this file, above the line that subscribes it (or in a
# file this one requires): a class under app/ is not loaded yet here.
# Cybertrain.error.subscribe(AuditSubscriber.new)

# A scheduled task: a cron expression (read in c.scheduler_tz, which
# follows c.time_zone, UTC by default, unless set), a unique name and
# a block. One process at a time leads the schedule; the web and
# worker roles both run it. Finished jobs stay in cybertrain_jobs
# until something deletes them: this one deletes the done ones a week
# old (failed ones are kept for the jobs command). It needs
# require "cybertrain/jobs" in bin/<app>.rb and bin/db.rb
# (`cybertrain generate job` adds it).
# Cybertrain::Scheduler.cron("0 4 * * *", "prune done jobs") do
#   Cybertrain::Job.prune_done(Time.now.to_i - 7 * 86_400)
# end
