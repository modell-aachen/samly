defmodule Samly.HelperTest do
  use ExUnit.Case, async: true

  alias Samly.Helper

  test "a SAML payload esaml refuses is an invalid response, not an exit" do
    payload = Base.encode64(~s(<!DOCTYPE r [<!ELEMENT r ANY>]><r/>))

    assert {:error, {:invalid_response, _}} = Helper.decode_idp_auth_resp(nil, nil, payload)
  end
end
