require "test_helper"

class PartnersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @partner = partners(:one)
  end

  test "should get index" do
    get partners_url
    assert_response :success
  end

  test "should get new" do
    get new_partner_url
    assert_response :success
  end

  test "should create partner" do
    assert_difference("Partner.count") do
      post partners_url, params: {
        partner: {
          colsize: @partner.colsize, description: @partner.description, edition_id: @partner.edition_id,
          link: @partner.link, logo: @partner.logo, name: @partner.name, rowsize: @partner.rowsize
        }
      }
    end

    assert_redirected_to partner_url(Partner.last)
  end

  test "should show partner" do
    get partner_url(@partner)
    assert_response :success
  end

  test "should get edit" do
    get edit_partner_url(@partner)
    assert_response :success
  end

  test "should update partner" do
    patch partner_url(@partner), params: {
      partner: {
        colsize: @partner.colsize, description: @partner.description, edition_id: @partner.edition_id,
        link: @partner.link, logo: @partner.logo, name: @partner.name, rowsize: @partner.rowsize
      }
    }
    assert_redirected_to partner_url(@partner)
  end

  test "should destroy partner" do
    assert_difference("Partner.count", -1) do
      delete partner_url(@partner)
    end

    assert_redirected_to partners_url
  end
end
