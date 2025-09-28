@users
@overview
Feature: Users and Groups Overview
  As an admin
  I want to view groups and users with key details
  So that I can manage membership and status

  Background:
    Given I am an authenticated admin
    And I am on the Users page

  Scenario: View users list with required columns
    When I open the Users tab
    Then I should see users with columns "name", "email", "role", "added on", "status"

  Scenario: View groups list
    When I open the Groups tab
    Then I should see a list of groups
