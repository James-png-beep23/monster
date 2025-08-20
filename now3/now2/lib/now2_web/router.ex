defmodule Now2Web.Router do
  use Now2Web, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {Now2Web.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", Now2Web do
    pipe_through :browser

    get "/", PageController, :home
    live "/units", UnitLive.Index, :index
    live "/units/new", UnitLive.Index, :new
    live "/units/:id/edit", UnitLive.Index, :edit

    live "/units/:id", UnitLive.Show, :show
    live "/units/:id/show/edit", UnitLive.Show, :edit

  end
  scope "/floors", Now2Web do
    pipe_through :browser

    live "/", FloorLive.Index, :index
    live "/new", FloorLive.Index, :new
    live "/:id/edit", FloorLive.Index, :edit

    live "/:id", FloorLive.Show, :show
    live "/:id/show/edit", FloorLive.Show, :edit
  end

  scope "/apartments", Now2Web do
    pipe_through :browser

    live "/", ApartmentLive.Index, :index
    live "/new", ApartmentLive.Index, :new
    live "/:id/edit", ApartmentLive.Index, :edit
    live "/:id/floors", ApartmentLive.Show, :show_floors


    live "/:id", ApartmentLive.Show, :show
    live "/:id/show/edit", ApartmentLive.Show, :edit
  end



  # Other scopes may use custom stacks.
  # scope "/api", Now2Web do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:now2, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: Now2Web.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
