# Media Library Feature — media-library.feature
@media
@library
Feature: Media Library and History Management
  As a user
  I want to view and manage my previously generated media
  So that I can revisit, reprompt, or delete past generated images

  Background:
    Given I am an authenticated user
    And I am on the Media Library page

  Scenario: View media generation history
    When I open the Media Library
    Then I should see a list of all previously generated media items with thumbnails, prompts, and timestamps

  Scenario: View a specific previously generated media item
    Given a media item titled "Sunset Poster" exists
    When I open the media item
    Then I should see the full-size image and its associated metadata

  Scenario: Reprompt a previously generated image
    Given a media item titled "Sunset Poster" exists
    When I reprompt the image with changes like "add more orange hue"
    Then a new version of the image should be generated and saved to the Media Library

  Scenario: Delete a generated media item
    Given a media item titled "Old Logo Concept" exists
    When I delete the media item
    Then it should no longer appear in the Media Library

  Scenario: Confirm before deleting a media item
    Given a media item titled "Old Logo Concept" exists
    When I click delete
    Then the system should ask for confirmation before deletion

  Scenario: Refresh media library list
    When I refresh the Media Library
    Then I should see the most recent generated media items
