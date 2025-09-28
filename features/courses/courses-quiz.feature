@courses
@quiz
Feature: Add and Manage Quizzes
  As a user
  I want to add quizzes to course topics
  So that I can assess learner understanding

  Background:
    Given I am an authenticated user
    And a generated course with steps exists
    And I am on the course "Steps" tab

  Scenario Outline: Add a quiz to a specific topic
    When I select step <step_number>
    And I click "Add Quiz"
    And I choose question type "<qtype>"
    And I set number of questions to <num_questions>
    And I set total marks to <marks>
    And I set duration to <duration> minutes
    And I set difficulty "<difficulty>"
    And I click "Generate"
    Then a quiz should be created for step <step_number>

    Examples:
      | step_number | qtype        | num_questions | marks | duration | difficulty |
      | 2           | MCQ          | 5             | 10    | 10       | easy       |
      | 3           | MSQ          | 6             | 12    | 12       | medium     |
      | 4           | True-False   | 8             | 8     | 8        | hard       |
      | 5           | Short Answer | 4             | 20    | 20       | medium     |
      | 6           | Essay        | 1             | 20    | 30       | hard       |

  Scenario: Cancel quiz creation
    When I select step 2
    And I click "Add Quiz"
    And I click "Cancel"
    Then no quiz should be created

  Scenario: View quiz questions
    Given a quiz exists on step 2
    When I open the quiz on step 2
    Then I should see the list of questions

  Scenario: Edit a specific question (edit text, options)
    Given a quiz exists on step 2
    And question 1 exists
    When I edit question 1 text to "What is phishing?"
    And I delete option "All of the above"
    And I add a new option "Fraudulent attempt to obtain sensitive information"
    And I click "Save"
    Then question 1 should be updated

  Scenario: Delete a specific question
    Given a quiz exists on step 2
    And question 2 exists
    When I delete question 2
    And I confirm deletion
    Then question 2 should be removed

  Scenario: Edit quiz properties
    Given a quiz exists on step 3
    When I change the quiz title to "Security Basics Quiz"
    And I change the quiz description to "Covers passwords and phishing"
    And I set total marks to 25
    And I set passing marks to 15
    And I set duration to 15 minutes
    And I click "Save"
    Then the quiz properties should be updated

  Scenario: Cancel quiz property changes
    Given a quiz exists on step 3
    When I change multiple quiz properties
    And I click "Cancel"
    Then none of the property changes should be saved
