defmodule MicroPhoenixLiveView.MixProject do
  use Mix.Project

  def project do
    [
      app: :micro_phoenix_live_view,
      version: "0.1.0",
      elixir: "~> 1.13",
      deps: deps()
    ]
  end

  defp deps do
    [
      fork_dep(:micro_phoenix, "MICRO_PHOENIX_PATH", "micro_phoenix", "main"),
      {:plug, "~> 1.14"},
      {:jason, "~> 1.2"},
      # AtomVM-oriented fork (app name remains :phoenix_html)
      {:phoenix_html, git: "https://github.com/bright-org/micro_phoenix_html.git", branch: "main"}
    ]
  end

  defp fork_dep(app, env_var, repo, branch) do
    case System.get_env(env_var) do
      nil ->
        {app, git: "https://github.com/bright-org/#{repo}.git", branch: branch}

      path ->
        {app, path: path}
    end
  end
end
