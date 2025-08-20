defmodule AllInOneWeb.Router do
  use AllInOneWeb, :router
  alias Property


  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {AllInOneWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", AllInOneWeb do
    pipe_through :browser

    get "/", PageController, :home
    live "/properties", Property, :index
    live "/properties/new", Property, :new
    live "/properties/:id/edit", Property, :edit

    live "/properties/:id", Property.Show, :show
    live "/properties/:id/show/edit", Property.Show, :edit
  end

  # Other scopes may use custom stacks.
  # scope "/api", AllInOneWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:all_in_one, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: AllInOneWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
