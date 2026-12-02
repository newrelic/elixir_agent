defmodule PhxExampleWeb.PageController do
  use PhxExampleWeb, :controller

  def index(conn, _params) do
    Process.sleep(300)
    render(conn, :index)
  end

  def error(_, _) do
    Process.sleep(100)
    raise "BAD"
  end

  def bad_request(_, _) do
    raise Plug.BadRequestError
  end
end
