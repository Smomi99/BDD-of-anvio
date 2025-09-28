Feature: Upload Files to Knowledgebase
  As a user
  I want to upload supported file types with access, folder, and tags
  So that I can store files in the Knowledgebase

  Background:
    Given I am an authenticated user
    And I am on the Knowledgebase page
    And folder "Project Docs" exists

  # Supported
  # Documents: PDF, DOC, DOCX, EPUB, PPT, PPTX, XLS, XLSX
  # Audio: MP3
  # Video: MP4
  # Images: PNG, JPG, JPEG
  Scenario Outline: Upload a supported file type
    When I upload a <type> file named "<name>"
    And I select folder "Project Docs"
    And I set access to teams/groups ["Engineering"]
    And I add tags ["work", "files"]
    And I add the file to the Knowledgebase
    Then the file "<name>" should be visible in folder "Project Docs"

    Examples:
      | type | name        |
      | PDF  | report.pdf  |
      | DOC  | notes.doc   |
      | DOCX | brief.docx  |
      | EPUB | ebook.epub  |
      | PPT  | slides.ppt  |
      | PPTX | deck.pptx   |
      | XLS  | finance.xls |
      | XLSX | budget.xlsx |
      | MP3  | audio.mp3   |
      | MP4  | video.mp4   |
      | PNG  | image.png   |
      | JPG  | photo.jpg   |
      | JPEG | banner.jpeg |

  Scenario: Attempt to upload an unsupported file type
    When I upload a file with extension ".exe" named "tool.exe"
    Then I should see a validation error "Unsupported file type"
