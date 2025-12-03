
@feature_pad_service
Feature: WellboreConfiguration

  Background: 
    Given the user is authenticated using PAD-Service

  @jwt-authentication
  Scenario Outline: PadService JWT Authentication
    Given the user provides a JWT token as <jwt_token>
    When the system uses the custom JWT authentication converter
    And the system merges user roles and permissions from the JWT token and external user information API
    Then the user roles and permissions should be accurately mapped for every authenticated request

    Examples:
      | jwt_token         | external_user_info   |
      | token123          | user_info_api_data1  |
      | token456          | user_info_api_data2  |
