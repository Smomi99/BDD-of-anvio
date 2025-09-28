@chat
@history
Feature: Chat History
  As a user
  I want to view and manage my previous chat sessions
  So that I can easily continue or review past conversations

  Background:
    Given I am an authenticated user
    And I am on the AI Chat page

  Scenario: View chat history list
    When I open Chat History
    Then I should see a list of my previous chat sessions with titles and timestamps

  Scenario: Open a chat from history
    Given I have previous chat sessions
    When I select a chat from Chat History
    Then that chat should open in the chat window

  Scenario: Search within chat history
    Given I have multiple previous chat sessions
    When I search for "Refund Policy" in Chat History
    Then I should see only chats that include the phrase "Refund Policy"

  Scenario: Delete a chat from history
    Given I have previous chat sessions
    When I delete one of them
    Then the deleted chat should no longer appear in Chat History

  Scenario: Chat history persists between sessions
    When I log out and log back in
    Then my previous chat history should still be visible
