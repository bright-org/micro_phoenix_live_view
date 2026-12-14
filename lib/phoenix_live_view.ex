defmodule Phoenix.LiveView do
  @moduledoc false
  defmacro __using__(_opts) do
    quote do
      use Phoenix.Component
      @__phoenix_live_view__ true
    end
  end
end
