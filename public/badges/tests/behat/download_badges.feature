@core @core_badges @_file_upload
Feature: Download earned badges
  In order to keep a copy of the badges I have earned
  As a user
  I need to be able to download all my badges from the Manage badges page

  Background:
    Given the following "users" exist:
      | username | firstname | lastname | email                |
      | student1 | Student   | 1        | student1@example.com |
    And the following "core_badges > Badge" exists:
      | name        | Testing system badge             |
      | status      | active                           |
      | description | Testing system badge description |
      | image       | badges/tests/behat/badge.png     |
    And the following "core_badges > Criteria" exists:
      | badge | Testing system badge |
      | role  | editingteacher       |

  Scenario: A user can download all the badges they have earned as a zip file
    # Award the badge manually so that the baked badge image is created.
    Given I log in as "admin"
    And I navigate to "Badges > Manage badges" in site administration
    And I follow "Testing system badge"
    And I select "Recipients (0)" from the "jump" singleselect
    And I press "Award badge"
    And I set the field "potentialrecipients[]" to "Student 1 (student1@example.com)"
    And I press "Award badge"
    And I log out
    When I log in as "student1"
    And I follow "Preferences" in the user menu
    And I follow "Manage badges"
    Then I should see "Testing system badge"
    And following "Download all" "button" should download a file that:
      | Has mimetype  | application/zip       |
      | Contains text | Testing_system_badge_ |
