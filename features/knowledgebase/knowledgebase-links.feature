Feature: Add Links to Knowledgebase
  As a user
  I want to insert links with previews, access, folder, and tags
  So that I can store and organize external resources

  Background:
    Given I am an authenticated user
    And I am on the Knowledgebase page

  Scenario: Add a new link with preview, access, folder, and tags
    When I insert the link "https://example.com/design-system"
    And I preview the link
    And I select folder "Project Docs"
    And I set access to teams/groups ["Design"]
    And I add tags ["reference", "design"]
    And I add the link to the Knowledgebase
    Then the link "https://example.com/design-system" should be visible in folder "Project Docs"
    And the link should display a preview card

  Scenario: Add a link without tags (optional tags)
    When I insert the link "https://example.com/api"
    And I preview the link
    And I select folder "Project Docs"
    And I set access to teams/groups ["Engineering"]
    And I add the link to the Knowledgebase
    Then the link "https://example.com/api" should be visible in folder "Project Docs"

  Scenario: Validate link preview before saving
    When I insert the link "https://example.com"
    Then I should see a link preview before saving
