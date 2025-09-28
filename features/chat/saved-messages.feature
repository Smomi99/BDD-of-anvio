@chat
@saved
Feature: Saved Messages
  As a user
  I want to view, share, rename, open, and delete my saved messages
  So that I can organize and reuse my AI chat responses effectively

  Background:
    Given I am an authenticated user
    And I am on the AI Chat page

  Scenario: View saved messages
    When I open Saved Messages
    Then I should see a list of all my saved messages with their titles

  Scenario: Open a saved message
    Given a saved message titled "Refund Policy Summary" exists
    When I open the saved message
    Then the full content of "Refund Policy Summary" should be displayed

  Scenario: Rename a saved message
    Given a saved message titled "Refund Policy Summary" exists
    When I rename it to "Refund Policy Version 2"
    Then the saved message should now appear as "Refund Policy Version 2"

  Scenario: Share a saved message
    Given a saved message titled "Refund Policy Summary" exists
    When I click on the "Share" option
    Then a shareable link or share modal should appear

  Scenario: Add a saved message to Knowledgebase
    Given a saved message titled "Refund Policy Summary" exists
    When I choose to add it to the Knowledgebase
    And I select folder "Company Policies"
    Then the message should be added to the Knowledgebase under folder "Company Policies"

  Scenario: Delete a saved message
    Given a saved message titled "Refund Policy Summary" exists
    When I delete the message
    Then it should no longer appear in Saved Messages

  Scenario: Go to chat from a saved message
    Given a saved message titled "Refund Policy Summary" exists
    When I click "Go to Chat"
    Then the AI chat window should open with that saved conversation
