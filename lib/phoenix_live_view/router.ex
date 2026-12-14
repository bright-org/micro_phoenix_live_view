defmodule Phoenix.LiveView.Router do
  @moduledoc false
  defmacro live(path, module, action \\ nil, _opts \\ []) do
    quote do
      @phoenix_routes {:live, @phoenix_scope_prefix <> unquote(path), unquote(module),
                       unquote(action), @phoenix_scope_alias, @phoenix_scope_pipelines}
    end
  end

  defmacro live_session(_name, _opts \\ [], _block), do: :ok
end
