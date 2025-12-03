
@feature_user_registration
Feature: UserRegistrationProcess

  Background: 
    Given the user is on the Registration Page

  @valid-registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password as "<confirmation>"
    And I click the "Register" button
    Then the system should create the account and redirect to a success page
    And I should receive a confirmation email in my inbox

    Examples:
      | email               | password              | confirmation        |
      | <email>            | <password>           | <confirmation>       |
      | krishna@gmail.com   | ValidPassword123!     | ValidPassword123!    |

  @unique-email-registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password "<confirmation>"
    And I click the "Register" button
    Then the user should see a success message
    And the user should be redirected to the Login Page

    Examples:
      | email              | password              | confirmation         |
      | krishna@gmail.com  | ValidPassword123      | ValidPassword123      |

  @valid-registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirm_password>"
    And I click the "Register" button
    Then the user should see a success message

    Examples:
      | email               | password      | confirm_password |
      | krishna@gmail.com   | Password123   | Password123      |

  @valid-email
  Scenario Outline: Validate Email Format
    Given the user is on the Registration Page
    When I enter "<email>"
    Then the email field accepts the unique email format

    Examples:
      | email               |
      | krishna@gmail.com   |

  @valid-password
  Scenario Outline: Validate Password Length
    Given the user is on the Registration Page
    When I enter "<password>"
    Then the password field accepts the valid password

    Examples:
      | password      |
      | Password123   |

  @valid-confirmation
  Scenario Outline: Validate Password Confirmation
    Given the user is on the Registration Page
    When I enter "<confirm_password>"
    Then the confirmation field matches the password

    Examples:
      | confirm_password |
      | Password123      |

  @success-message
  Scenario Outline: Verify Success Message
    Given the user is on the Registration Page
    When I click the "Register" button
    Then the user should see a success message

    Examples:
      | 
      |

  @valid-registration
  Scenario Outline: User Registration Process
    When the user enters "<email>" in the email field
    And the user enters "<password>" in the password field
    And the user enters "<confirmation>" in the confirmation field
    And the user clicks the "Register" button
    Then the user should see a success message displayed on the screen
    And the user is redirected to the login page

    Examples:
      | email               | password             | confirmation        |
      | krishna@gmail.com   | ValidPassword123     | ValidPassword123     |

  @valid_registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirmation_password>"
    And I click the "Register" button
    Then the success message should be displayed
    And the user should be redirected to the Login Page

    Examples:
      | email               | password            | confirmation_password |
      | krishna@gmail.com   | ValidPassword123    | ValidPassword123      |

  @valid-user-registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirm_password>"
    And I click the "Register" button
    Then the user should see a success message displayed on the screen
    And the user should be redirected to the login page

    Examples:
      | email                       | password        | confirm_password  |
      | uniqueuser@example.com     | Password123!    | Password123!      |

  @valid-registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When the user enters "<email>" in the email field
    And the user enters "<password>" in the password field
    And the user enters "<confirmation>" in the confirmation field
    And the user clicks the "Register" button
    Then the user should see the success message displayed on the screen
    And the user should be redirected to the login page

    Examples:
      | email                | password              | confirmation         |
      | krishna@gmail.com    | ValidPassword123!     | ValidPassword123!     |

  @successful-registration
  Scenario Outline: User Registration Process
    When I enter "<email>" in the email field
    And I enter "<password>" in the password field
    And I enter "<confirmation_password>" in the confirmation field
    And I click the "Register" button
    Then the system should create the account and redirect to a success page
    And I should receive a confirmation email in my inbox

    Examples:
      | email               | password              | confirmation_password  |
      | krishna@gmail.com   | ValidPassword123!     | ValidPassword123!      |

  @valid-registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter a password of maximum length "<password>"
    And I confirm the password "<confirmation>"
    And I click the "Register" button
    Then the user should see a success message

    Examples:
      | email              | password              | confirmation          |
      | krishna@gmail.com  | aaaaaaaaaaaaaaaaaaaa  | aaaaaaaaaaaaaaaaaaaa  |

  @valid-registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>" in the email field
    And I enter "<password>" in the password field
    And I enter "<confirmation_password>" in the confirmation field
    And I click the "Register" button
    Then the user should see the success message displayed on the screen

    Examples:
      | email               | password         | confirmation_password |
      | krishna@gmail.com   | Password123!     | Password123!          |

  @valid-registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When the user enters "<email>" in the email field
    And the user enters "<password>" in the password field
    And the user enters "<confirmation>" in the confirmation field
    And the user clicks the "Register" button
    Then the user should see a success message displayed on the screen
    And the user should be redirected to the login page

    Examples:
      | email                | password             | confirmation         |
      | krishna@gmail.com    | SecurePassword123    | SecurePassword123     |

  @validate_email_password_fields
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I verify that the email field is visible
    And I verify that the password field is visible
    And I verify that the confirmation password field is visible
    And I enter a unique email address in the email field "<email>"
    And I enter a valid password in the password field "<password>"
    Then the registration should be successful

    Examples:
      | email               | password          |
      | krishna@gmail.com   | ValidPassword123  |

@validate_fields_enabled
Scenario Outline: User Registration Process
  When I navigate to the registration page
  Then the registration page loads successfully
  And the email field is enabled and can be interacted with
  And the password field is enabled and can be interacted with
  And the confirmation password field is enabled and can be interacted with
  When I enter a unique email address "<email>"
  And I enter a valid password "<password>"
  Then the email field accepts the unique email format
  And the password field accepts the valid password

  Examples:
    | email               | password             |
    | <email>            | <password>           |
    | krishna@gmail.com   | ValidPassword123     |

  @keyboard_navigation
  Scenario Outline: User Registration Process
    When the user uses the Tab key to focus on the email field
    And the user enters "<email>" in the email field
    And the user uses the Tab key to focus on the password field
    And the user enters "<password>" in the password field
    And the user uses the Tab key to focus on the confirmation password field
    Then the user should be able to focus on the confirmation password field

    Examples:
      | email               | password            |
      | krishna@gmail.com   | ValidPassword123    |

@validate_labels
Scenario Outline: User Registration Process
  Given the user is on the Registration Page
  Then the email field has a visible label that describes its purpose
  And the password field has a visible label that describes its purpose
  And the confirmation password field has a visible label that describes its purpose
  When I enter "<email>" in the email field
  And I enter "<password>" in the password field
  Then the email field accepts the unique email format
  And the password field accepts the valid password

  Examples:
    | email               | password            |
    | <email>            | <password>          |
    | krishna@gmail.com   | ValidPassword123    |

  @validate_accessibility
  Scenario Outline: User Registration Process
    Given the user navigates to the registration page using a screen reader
    Then the screen reader announces the email field correctly
    And the screen reader announces the password field correctly
    And the screen reader announces the confirmation password field correctly
    When the user enters a unique email address "<email>"
    And the user enters a valid password "<password>"
    Then the email field accepts the unique email format
    And the password field accepts the valid password

    Examples:
      | email                | password            |
      | krishna@gmail.com    | ValidPassword123    |

  @validate_email_password_fields
  Scenario Outline: User Registration Process
    When I open the registration page on a mobile device
    Then the registration page loads successfully on mobile
    And the email field is visible and accessible on mobile
    And the password field is visible and accessible on mobile
    And the confirmation password field is visible and accessible on mobile
    When I enter a unique email address "<email>"
    And I enter a valid password "<password>"
    Then the email field accepts the unique email format
    And the password field accepts the valid password

    Examples:
      | email                | password           |
      | <email>             | <password>         |
      | krishna@gmail.com    | ValidPassword123   |

@valid-registration-touch
Scenario Outline: User Registration Process on Touch Device
  Given the user is on the Registration Page
  When the user taps on the email field to focus
  And the user enters "<email>" in the email field
  And the user taps on the password field to focus
  And the user enters "<password>" in the password field
  And the user taps on the confirmation password field to focus
  And the user enters "<confirmation_password>" in the confirmation password field
  Then the registration page should accept the unique email format
  And the registration page should accept the valid password
  And the registration page should accept the confirmation password

  Examples:
    | email                | password            | confirmation_password  |
    | krishna@gmail.com    | ValidPassword123    | ValidPassword123        |

  @invalid-email
  Scenario Outline: Validate email and password fields retain values after error
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirmation>"
    And the user clicks the Register button
    Then the email field should retain the value "<email>"
    And the password field should retain the value "<password>"
    And the system displays an error message for the invalid email

    Examples:
      | email       | password            | confirmation         |
      | abc@        | ValidPassword123    | ValidPassword123      |

  @successful_registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When the user enters "<email>" in the email field
    And the user enters "<password>" in the password field
    And the user confirms the password in the confirmation field
    And the user clicks the Register button
    Then the email and password fields should be cleared after successful registration

    Examples:
      | email               | password             |
      | krishna@gmail.com   | ValidPassword123     |

  @registration_loading_indicator
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>" in the email field
    And I enter "<password>" in the password field
    And I enter "<confirmation>" in the confirmation field
    And the user clicks the Register button
    Then a loading indicator should be displayed while the registration request is processed

    Examples:
      | email              | password              | confirmation         |
      | krishna@gmail.com  | ValidPassword123!     | ValidPassword123!     |

  @error-registration
  Scenario Outline: User Registration Process with Already Registered Email
    Given the user is on the Registration Page
    When I enter "<email>" in the email field
    And I enter "<password>" in the password field
    And I enter "<confirmation>" in the confirmation field
    And I click the "Register" button
    Then the system should display an error message indicating the email is already in use
    And the email field should be highlighted to indicate the error

    Examples:
      | email                | password             | confirmation        |
      | krishna@gmail.com    | ValidPassword123     | ValidPassword123     |

  @successful-registration
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirmation>"
    And the user clicks the "Register" button
    Then a success message should be displayed indicating the account has been created

    Examples:
      | email               | password             | confirmation         |
      | krishna@gmail.com   | ValidPassword123!    | ValidPassword123!     |

  @verify-success-message
  Scenario Outline: Verify Success Message
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirmation>"
    And the user clicks the "Register" button
    Then a success message should be displayed indicating the account has been created
    And the user is redirected to the login page

    Examples:
      | email               | password             | confirmation         |
      | krishna@gmail.com   | ValidPassword123!    | ValidPassword123!     |

  @feature_user_registration
  @tooltip-validation
  Scenario Outline: Validate Tooltips on Registration Fields
    When the user hovers over the email field
    Then the tooltip for the email field should provide information about valid email format
    When the user hovers over the password field
    Then the tooltip for the password field should provide information about password requirements
    When the user hovers over the confirmation password field
    Then the tooltip for the confirmation password field should provide information about matching passwords
    When the user clicks the "Register" button without filling in the fields
    Then the system should display error messages for empty fields
    And the tooltips should disappear after the user interacts with the fields

    Examples:
      | <email> | <password> | <confirmation_password> |
      |         |            |                        |

@password_length_error
Scenario Outline: User Registration with Password Exceeding Character Limit
  Given the user is on the Registration Page
  When I enter "<email>" in the email field
  And I enter "<password>" in the password field
  And I enter "<confirmation>" in the confirmation field
  And I click the "Register" button
  Then an error message should be displayed indicating the password exceeds the maximum length
  And the password field should be highlighted to indicate the error

  Examples:
    | email                | password                            | confirmation                         |
    | krishna@gmail.com    | aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa  | aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa  |

  @required-field-validation
  Scenario Outline: User Registration Process
    When the user verifies that the email field has a required field indicator
    And the user verifies that the password field has a required field indicator
    And the user verifies that the confirmation password field has a required field indicator
    And the user clicks the "Register" button without filling in the fields
    Then the system displays error messages for empty fields
    And the required field indicators remain visible until the fields are filled

    Examples:
      | <email_field_required> | <password_field_required> | <confirmation_password_field_required> |
      | Yes                    | Yes                       | Yes                                      |

  @empty_fields_error
  Scenario Outline: User Registration with Empty Fields
    Given the user is on the Registration Page
    When the user leaves the email field empty
    And the user leaves the password field empty
    And the user leaves the confirmation password field empty
    And the user clicks the Register button
    Then the system should display error messages for all empty fields
    And the email and password fields are highlighted to indicate the errors

    Examples:
      | email | password | confirmation_password |
      |       |          |                       |

  @invalid-email
  Scenario Outline: User Registration with Invalid Email Format
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm "<confirmation>"
    And the user clicks the Register button
    Then an error message should be displayed indicating the email format is invalid

    Examples:
      | email   | password            | confirmation         |
      | abc@    | ValidPassword123!   | ValidPassword123!    |

  @password_mismatch
  Scenario Outline: User Registration with Mismatched Passwords
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirmation_password>"
    And I click the "Register" button
    Then an error message should be displayed indicating the passwords do not match
    And the confirmation password field should be highlighted

    Examples:
      | email                | password             | confirmation_password   |
      | krishna@gmail.com    | ValidPassword123     | DifferentPassword456    |

  @short-password-error
  Scenario Outline: User Registration Process with Short Password
    Given the user is on the Registration Page
    When I enter a unique email address "<email>"
    And I enter a password "<password>"
    And I confirm the password "<confirmation>"
    And I click the "Register" button
    Then an error message should be displayed indicating the password is too short

    Examples:
      | email                | password | confirmation |
      | krishna@gmail.com    | short    | short        |

  @long-password-error
  Scenario Outline: User Registration Process with Password Exceeding Maximum Length
    Given the user is on the Registration Page
    When I enter "<email>" in the email field
    And I enter a password that exceeds the maximum length in the password field
    And I confirm the password in the confirmation field
    And I click the "Register" button
    Then an error message should be displayed indicating the password is too long
    And the password field should be highlighted to indicate the error

    Examples:
      | email               |
      | krishna@gmail.com   |

@invalid-password
Scenario Outline: User Registration Process with Invalid Password
  Given the user is on the Registration Page
  When I enter "<email>"
  And I enter "<password>"
  And I confirm the password "<confirmation>"
  And I click the "Register" button
  Then an error message should be displayed indicating the password contains invalid characters

  Examples:
    | email               | password      | confirmation   |
    | krishna@gmail.com   | !@#$%^&*      | !@#$%^&*       |

  @empty_email_error
  Scenario Outline: User Registration Process with Empty Email Field
    Given the user is on the Registration Page
    And the email field is empty
    When I enter "<password>" in the password field
    And I confirm the password with "<confirmation>"
    And the user clicks the Register button
    Then the system displays an error message indicating the email field is required
    And the email field is highlighted to indicate the error

    Examples:
      | password            | confirmation        |
      | ValidPassword123    | ValidPassword123     |

  @empty-password-error
  Scenario Outline: User Registration Process with Empty Password Field
    Given the user is on the Registration Page
    When I enter "<email>"
    And I leave the password field empty
    And I leave the confirmation password field empty
    And the user clicks the Register button
    Then the system displays an error message indicating the password field is required

    Examples:
      | email              |
      | krishna@gmail.com  |

  @empty_confirmation_password
  Scenario Outline: User Registration Process with Empty Confirmation Password
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I leave the confirmation password field empty
    And I click the "Register" button
    Then the user should see an error message indicating the confirmation password field is required
    And the confirmation password field should be highlighted to indicate the error

    Examples:
      | email                | password             |
      | krishna@gmail.com    | ValidPassword123     |

  @invalid-email-domain
  Scenario Outline: User Registration Process with Invalid Email Domain
    Given the user is on the registration page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password "<confirmation>"
    And I click the Register button
    Then an error message should be displayed indicating the email domain is invalid
    And the email field should be highlighted to indicate the error

    Examples:
      | email    | password               | confirmation         |
      | abc@     | ValidPassword123!      | ValidPassword123!     |

  @invalid-email-format
  Scenario Outline: User Registration Process with Invalid Email Format
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password "<confirmation>"
    And I click the "Register" button
    Then an error message should be displayed indicating the email format is invalid
    And the email field should be highlighted to indicate the error

    Examples:
      | email      | password              | confirmation          |
      | abc@      | ValidPassword123!     | ValidPassword123!     |

  @invalid-email
  Scenario Outline: User Registration with Invalid Email Format
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password "<confirmation>"
    And the user clicks the Register button
    Then an error message should be displayed indicating the email format is invalid
    And the email field should be highlighted to indicate the error

    Examples:
      | email   | password              | confirmation         |
      | abc@    | ValidPassword123!     | ValidPassword123!     |

  @invalid-email-format
  Scenario Outline: User Registration with Invalid Email Format
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirmation>"
    And I click the Register button
    Then the system displays an error message for the invalid email format
    And the email field is highlighted to indicate the error

    Examples:
      | email              | password              | confirmation         |
      | abc@@example.com   | ValidPassword123!     | ValidPassword123!     |

  @invalid-email
  Scenario Outline: User Registration with Invalid Email Format
    Given the user is on the Registration Page
    When I enter "<email>" in the email field
    And I enter "<password>" in the password field
    And I enter "<confirmation>" in the confirmation field
    And I click the "Register" button
    Then an error message should be displayed indicating the email format is invalid
    And the email field should be highlighted to indicate the error

    Examples:
      | email    | password             | confirmation         |
      | abc@!    | ValidPassword123     | ValidPassword123     |

  @invalid-password
  Scenario Outline: User Registration Process with Password Missing Uppercase Letters
    Given the user is on the Registration Page
    When the user enters "<email>" in the email field
    And the user enters "<password>" in the password field
    And the user enters "<confirmation>" in the confirmation field
    And the user clicks the "Register" button
    Then an error message should be displayed indicating the password must contain uppercase letters

    Examples:
      | email                      | password      | confirmation   |
      | uniqueuser@example.com     | password123   | password123     |

  @invalid-password
  Scenario Outline: User Registration Process with Invalid Password
    Given the user is on the Registration Page
    When I enter "<email>" in the email field
    And I enter "<password>" in the password field
    And I enter "<confirmation>" in the confirmation field
    And I click the "Register" button
    Then an error message should be displayed indicating the password must contain lowercase letters
    And the password field should be highlighted to indicate the error

    Examples:
      | email               | password      | confirmation  |
      | krishna@gmail.com   | PASSWORD123   | PASSWORD123    |

  @invalid-password
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password as "<confirmation>"
    And I click the "Register" button
    Then the system should display an error message indicating the password must contain numbers
    And the password field should be highlighted to indicate the error

    Examples:
      | email                 | password                    | confirmation                |
      | krishna@gmail.com     | passwordwithoutnumbers      | passwordwithoutnumbers       |

  @invalid-password
  Scenario Outline: User Registration Process
    Given the user is on the Registration Page
    When the user enters "<email>" in the email field
    And the user enters "<password>" in the password field
    And the user enters "<confirmation>" in the confirmation field
    And the user clicks the Register button
    Then an error message should be displayed indicating the password must contain special characters
    And the password field should be highlighted to indicate the error

    Examples:
      | email              | password      | confirmation   |
      | krishna@gmail.com  | password123   | password123     |

  @duplicate-email
  Scenario Outline: User Registration Fails with Already Registered Email
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirmation>"
    And the user clicks the Register button
    Then an error message should be displayed indicating the email is already in use
    And the email field should be highlighted to indicate the error

    Examples:
      | email               | password              | confirmation         |
      | krishna@gmail.com   | ValidPassword123!     | ValidPassword123!     |

  @invalid-email-registration
  Scenario Outline: User Registration Process with Invalid Email Format
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password as "<confirmation>"
    And the user clicks the Register button
    Then the system should display an error message for the invalid email format
    And the email field should be highlighted to indicate the error

    Examples:
      | email     | password              | confirmation        |
      | abc@      | ValidPassword123      | ValidPassword123     |

  @empty-email
  Scenario Outline: User Registration Fails with Empty Email
    Given the user is on the Registration Page
    When I leave the email field empty
    And I enter "<password>" in the password field
    And I confirm "<confirmation>" in the confirmation field
    And I click the "Register" button
    Then an error message should be displayed indicating the email field is required
    And the email field should be highlighted to indicate the error

    Examples:
      | password            | confirmation        |
      | ValidPassword123    | ValidPassword123     |

  @empty_password_error
  Scenario Outline: User Registration Process with Empty Password
    Given the user is on the Registration Page
    When the user enters "<email>"
    And the user leaves the password field empty
    And the user leaves the confirmation password field empty
    And the user clicks the "Register" button
    Then an error message should be displayed indicating the password field is required
    And the password field should be highlighted to indicate the error

    Examples:
      | email              |
      | krishna@gmail.com  |

  @empty_confirmation_password
  Scenario Outline: User Registration Fails with Empty Confirmation Password
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I leave the confirmation password field empty
    And I click the "Register" button
    Then an error message should be displayed indicating the confirmation password field is required
    And the confirmation password field should be highlighted

    Examples:
      | email              | password             |
      | krishna@gmail.com  | ValidPassword123     |

  @password_mismatch
  Scenario Outline: User Registration Process with Mismatched Passwords
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I enter "<confirmation_password>"
    And I click the "Register" button
    Then the system should display an error message indicating the passwords do not match
    And the confirmation password field should be highlighted to indicate the error

    Examples:
      | email               | password            | confirmation_password  |
      | krishna@gmail.com   | ValidPassword123    | DifferentPassword456    |

  @invalid-password
  Scenario Outline: User Registration Process with Short Password
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password "<confirmation>"
    And I click the "Register" button
    Then an error message should be displayed indicating the password is too short
    And the password field should be highlighted to indicate the error

    Examples:
      | email               | password | confirmation |
      | krishna@gmail.com   | short    | short        |

@invalid-password-length
Scenario Outline: User Registration Process with Long Password
  Given the user is on the Registration Page
  When the user enters "<email>" in the email field
  And the user enters a password that exceeds the maximum length in the password field
  And the user confirms the password in the confirmation field
  And the user clicks the "Register" button
  Then an error message should be displayed indicating the password is too long
  And the password field should be highlighted to indicate the error

  Examples:
    | email               |
    | krishna@gmail.com   |

@invalid-password
Scenario Outline: User Registration Process
  Given the user is on the Registration Page
  When I enter "<email>"
  And I enter "<password>"
  And I enter "<confirmation>"
  And I click the "Register" button
  Then an error message should be displayed indicating the password contains invalid characters
  And the password field should be highlighted to indicate the error

  Examples:
    | email                | password      | confirmation   |
    | krishna@gmail.com    | !@#$%^&*      | !@#$%^&*       |

  @invalid-email-registration
  Scenario Outline: User Registration Process with Invalid Email
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password "<confirmation>"
    And I click the "Register" button
    Then an error message should be displayed indicating the email format is invalid
    And the email field is highlighted to indicate the error

    Examples:
      | email    | password            | confirmation         |
      | abc@     | ValidPassword123!   | ValidPassword123!    |

  @invalid-email
  Scenario Outline: User Registration Process Fails with Invalid Email Format
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password "<confirmation>"
    And I click the "Register" button
    Then an error message should be displayed indicating the email format is invalid
    And the email field should be highlighted to indicate the error

    Examples:
      | email         | password             | confirmation          |
      | abc@          | ValidPassword123!    | ValidPassword123!      |

  @invalid-email
  Scenario Outline: User Registration Process with Email Without Domain
    Given the user is on the Registration Page
    When I enter "<email>"
    And I enter "<password>"
    And I confirm the password "<confirmation>"
    And the user clicks the Register button
    Then the user should see an error message indicating the email format is invalid

    Examples:
      | email   | password             | confirmation        |
      | abc@    | ValidPassword123!    | ValidPassword123!    |

  @invalid-email-format
  Scenario Outline: User Registration Process with Invalid Email Format
    Given the user is on the Registration Page
    When the user enters "<email>"
    And the user enters "<password>"
    And the user confirms the password as "<confirmation>"
    And the user clicks the Register button
    Then the system should display an error message indicating the email format is invalid
    And the email field should be highlighted to indicate the error

    Examples:
      | email            | password               | confirmation           |
      | abc@@gmail.com   | ValidPassword123!      | ValidPassword123!      |

  @invalid-email
  Scenario Outline: User Registration Process with Invalid Email
    When I enter "<email>" in the email field
    And I enter "<password>" in the password field
    And I enter "<confirmation>" in the confirmation field
    And I click the Register button
    Then an error message should be displayed indicating the email format is invalid
    And the email field should be highlighted to indicate the error

    Examples:
      | email   | password              | confirmation         |
      | abc@!   | ValidPassword123      | ValidPassword123      |

  @invalid-password
  Scenario Outline: Validate Registration Fails with No Uppercase Letters
    Given the user is on the Registration Page
    When I enter "<email>" in the email field
    And I enter "<password>" in the password field
    And I enter "<confirmation>" in the confirmation field
    And I click the "Register" button
    Then an error message should be displayed indicating the password must contain uppercase letters

    Examples:
      | email                     | password     | confirmation  |
      | uniqueuser@gmail.com     | password123  | password123    |
