# Content List Feature — content-list.feature
@content
@list
Feature: Generated Content List and Management
  As a user
  I want to view my generated content history
  So that I can revisit, manage, and delete previously generated outputs

  Background:
    Given I am an authenticated user
    And I am on the Content List page

  Scenario: View list of previously generated content
    When I open the Generated Content List
    Then I should see a list of all previously generated content items with titles, types, and timestamps

  Scenario: View a previously generated content item
    Given I have generated content titled "Pricing Overview"
    When I open the content item "Pricing Overview"
    Then I should see the full generated content with its details and metadata

  Scenario: Delete a generated content item
    Given I have generated content titled "Old Draft"
    When I delete the content item "Old Draft"
    Then it should no longer appear in the Generated Content List

  Scenario: Confirm before deletion
    Given I have generated content titled "Report Q1"
    When I click delete on the content item "Report Q1"
    Then the system should ask for confirmation before deletion

  Scenario: Refresh generated content list
    When I refresh the Generated Content List
    Then it should display the most recent generated content items

  Scenario: Access generated content directly from history
    Given I have a generated content history available
    When I click on a content title from history
    Then the content should open directly in the editor view
