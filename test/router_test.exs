defmodule Samly.RouterTest do
  use Samly.RouterCase

  setup do
    setup_providers([@sp_config], [@idp_config])
  end

  test "GET on signin sends header values without surrounding whitespace" do
    conn =
      conn(:get, "/auth/signin/idp1")
      |> init_test_session(%{})
      |> Samly.Router.call([])

    for {name, value} <- conn.resp_headers do
      assert value == String.trim(value), "#{name} header has surrounding whitespace"
    end
  end
end
