import Config

# Only in tests, remove the complexity from the password hashing algorithm
config :bcrypt_elixir, :log_rounds, 1

# Tests must never reach the live MUL service; use fixtures.
config :aces, mul_client_source: :fixture

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
#
# DB_USERNAME/DB_PASSWORD/DB_HOSTNAME override the connection, as in dev.exs.
config :aces, Aces.Repo,
  username: System.get_env("DB_USERNAME", "postgres"),
  password: System.get_env("DB_PASSWORD", "postgres"),
  hostname: System.get_env("DB_HOSTNAME", "localhost"),
  database: "aces_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: System.schedulers_online() * 2

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :aces, AcesWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "aB09HHlOy2hDGQGVGA8Y2u0Po97XScJKp8vrZ9C0ngwbjIOGFKqQjPBztuUmGnND",
  server: false

# In test we use Local adapter which stores emails in memory without sending messages
# to the calling process (unlike Swoosh.Adapters.Test which sends {:email, _} messages)
config :aces, Aces.Mailer, adapter: Swoosh.Adapters.Local

# Disable swoosh api client as it is only required for production adapters
config :swoosh, :api_client, false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Enable helpful, but potentially expensive runtime checks
config :phoenix_live_view,
  enable_expensive_runtime_checks: true
