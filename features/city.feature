Feature: City Search Module

  Background:
    Given User is on the city selection page

  @ValidCitySearch
  Scenario: Search for a valid city name
    When I search for city "Chennai"
    Then I should see "Chennai" in the search results
    And verify dropdown text should be "Chennai"

  @InvalidCitySearch
  Scenario: Search for an invalid city name
    When I search for city "XYZCity"
    Then I should see an error message "No results found."

  @CityIcons
  Scenario: Select city by choosing a city icon
    When I select the city icon "Hyderabad"
    Then verify dropdown text should be "Hyderabad"

  @ViewAllCities
  Scenario: View all cities and validate additional city names
    When I click on "View All Cities"
    Then I should see city names like "Indore" and "Tirupati" 
    And verify "Indore" and "Tirupati" should not be in popular cities
