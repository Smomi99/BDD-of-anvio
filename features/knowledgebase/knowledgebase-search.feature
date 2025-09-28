Feature: Knowledge base search
  Users can find files and folders via global and in-folder search, including filters and access controls.

  Background:
    Given I am logged in
    And the knowledge base contains files and folders

  # --- Global search ---
  Scenario: Global search returns matching files and folders
    When I search globally for keyword "report"
    Then I should see files and folders whose names contain "report"
    And each result should display its location breadcrumbs

  Scenario: Global search with tag filter
    When I search globally for keyword "q1"
    And I filter results by tags:
      | finance |
    Then I should see only results tagged with:
      | finance |

  Scenario: Global search respects access controls
    When I search globally for keyword "roadmap"
    Then I should not see results I do not have access to

  Scenario: Global search with type filter
    When I search globally for keyword "design"
    And I filter results by type "files"
    Then only file results should be shown

  Scenario: Global search with no results
    When I search globally for keyword "nonexistent-keyword"
    Then I should see a message "No results found"

  # --- In-folder recursive search ---
  Scenario: Search within a specific folder includes nested subfolders and files
    Given a folder named "Project Docs" exists
    And within "Project Docs" there are nested folders and files
    When I open folder "Project Docs"
    And I search in the current folder for keyword "spec"
    Then results should include items from all nested levels under "Project Docs"

  Scenario: In-folder search filtered to folders only
    Given a folder named "Project Docs" exists
    When I open folder "Project Docs"
    And I search in the current folder for keyword "archive"
    And I filter results by type "folders"
    Then only matching folders under "Project Docs" (including nested) should be shown

  Scenario: In-folder search filtered to files only
    Given a folder named "Project Docs" exists
    When I open folder "Project Docs"
    And I search in the current folder for keyword "budget"
    And I filter results by type "files"
    Then only matching files under "Project Docs" (including nested) should be shown

  Scenario: In-folder search with tag filter
    Given a folder named "Project Docs" exists
    When I open folder "Project Docs"
    And I search in the current folder for keyword "q2"
    And I filter results by tags:
      | finance  |
      | approved |
    Then I should see only items under "Project Docs" tagged with:
      | finance  |
      | approved |

  Scenario: In-folder search shows no results message
    Given a folder named "Project Docs" exists
    When I open folder "Project Docs"
    And I search in the current folder for keyword "xyz123"
    Then I should see a message "No results found in this folder"

  # --- Usability expectations ---
  Scenario: Search supports partial and case-insensitive matches
    When I search globally for keyword "RePo"
    Then I should see results that match "repo" regardless of case

  Scenario: Search result items can be opened directly
    When I search globally for keyword "presentation"
    And I open a result item from the list
    Then I should be taken to the item's detail page or viewer
