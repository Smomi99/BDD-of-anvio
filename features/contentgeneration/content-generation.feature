Feature: Content generation
  As a user, I want to generate different types of content so I can preview and manage outputs.

  Background:
    Given I am logged in
    And I am on the Content Generation page
    And the editor is visible

  Scenario: Generate visual content (diagram or chart)
    When I select the "visual" snippet "Feature Comparison Diagram"
    And I click "Generate"
    Then I should see a visual output preview

  Scenario: Generate HTML Canvas interactive content
    When I select the "game_canvas" snippet "Typing Speed Test (Canvas)"
    And I click "Generate"
    Then I should see a playable HTML Canvas block

  Scenario: Generate math expressions with KaTeX
    When I select the "math_katex" snippet "Solve Equation"
    And I click "Generate"
    Then I should see KaTeX-rendered math expressions

  Scenario: Add links to generated content
    Given I have generated content in the editor
    When I add a link "https://example.com/resource"
    Then the link should appear in the content metadata

  Scenario: Attach files to generated content
    Given I have generated content in the editor
    When I attach the file "example.pdf"
    Then the file should appear in the content metadata

  Scenario: Add generated content to the Knowledgebase
    Given I have generated content in the editor
    When I click "Add to Knowledgebase"
    And I select folder "Product Docs"
    Then the content should be saved to the Knowledgebase under folder "Product Docs"

  Scenario: Attempt to use Web Search when disabled
    Given Web Search is not available yet
    When I attempt to use Web Search
    Then I should see a message "Web Search is not available yet"

  Scenario: Listen to generated content
    Given I have generated content in the editor
    When I click the "Listen" option
    Then the content should be played as audio narration

  Scenario: Translate generated content
    Given I have generated content in the editor
    When I choose to translate it to "Spanish"
    Then the translated version should be displayed in "Spanish"

  Scenario: Copy generated content
    Given I have generated content in the editor
    When I click "Copy"
    Then the entire generated content should be copied to my clipboard

  Scenario: Edit generated content
    Given I have generated content in the editor
    When I click "Edit"
    Then I should be able to modify the generated content directly

  Scenario: Share generated content
    Given I have generated content in the editor
    When I click "Share"
    Then I should get a shareable link or sharing options

  Scenario: Download generated content as PDF
    Given I have generated content in the editor
    When I click "Download as PDF"
    Then a PDF file of the generated content should be downloaded

  Scenario: Regenerate content with updated inputs
    Given I have generated content in the editor
    When I update the topic or tone
    And I click "Regenerate"
    Then the system should produce updated output reflecting the new input
