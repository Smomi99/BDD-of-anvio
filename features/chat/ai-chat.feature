# features/chat/ai-chat.feature
@chat
@ai
Feature: AI Chat
  As a user
  I want to chat with an AI assistant that can reference my knowledgebase
  So that I can get relevant answers, suggestions, and formatted outputs

  Background:
    Given I am an authenticated user
    And I am on the AI Chat page

  Scenario: Ask a general question
    When I ask the AI "What is our refund policy?"
    Then I should receive a helpful answer

  Scenario: AI answers using Knowledgebase (RAG)
    Given the knowledgebase contains a file or link relevant to "refund policy"
    When I ask the AI "What is our refund policy?"
    Then the AI should reference the knowledgebase content to answer
    And the answer should include citations or indicators of the referenced items

  Scenario: AI provides two similar question suggestions
    When I receive any AI answer
    Then I should see two suggested follow-up questions related to my query

  Scenario: AI returns a markdown table
    When I ask the AI to "Create a table of plans vs features"
    Then the AI response should include a rendered table in markdown

  Scenario: AI returns a Mermaid diagram
    When I ask the AI to "Draw a Mermaid flowchart for onboarding"
    Then the AI response should include a Mermaid code block

  Scenario: Attach a specific link to the current chat context
    When I add the link "https://example.com/policy" to this chat
    Then the link should be available as context for AI answers in this chat

  Scenario: Upload a file to the current chat context
    When I upload a file named "policy.pdf" to this chat
    Then the file should be available as context for AI answers in this chat

  Scenario: Add an existing Knowledgebase file into the chat context
    Given the knowledgebase contains a file "policy.pdf"
    When I add "policy.pdf" to this chat
    Then the file should be available as context for AI answers in this chat

  Scenario: Copy a chat message
    Given the AI has produced an answer
    When I click "Copy"
    Then the message content should be copied to my clipboard

  Scenario: Save a chat
    Given a chat has at least one message
    When I click "Save chat"
    Then the chat should be stored in Saved Messages with a default or editable title

  Scenario Outline: Export chat in different formats
    Given a chat has at least one message
    When I export the chat as <format>
    Then a file should be downloaded in <format>

    Examples:
      | format   |
      | markdown |
      | pdf      |
      | docx     |

  Scenario: Translate a chat to another language
    Given a chat has at least one message
    When I choose to translate the chat to "Spanish"
    Then the chat content should be shown in "Spanish"

  Scenario: Web search feature is present but disabled
    When I attempt to use Web Search within the chat
    Then I should see a message "Web Search is not available yet"
