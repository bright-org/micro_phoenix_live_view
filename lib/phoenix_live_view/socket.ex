defmodule Phoenix.LiveView.Socket do
  @moduledoc false
  use Phoenix.Socket

  channel("lv:*", Phoenix.LiveView.Channel)

  defstruct id: nil, origin: nil, view: nil, endpoint: nil, root_layout: nil, assigns: %{}

  def connect(_params, %Phoenix.Socket{} = socket, _connect_info) do
    {:ok, socket}
  end

  def id(_socket), do: nil
end
