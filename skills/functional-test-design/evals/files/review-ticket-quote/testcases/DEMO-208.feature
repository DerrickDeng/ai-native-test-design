@DEMO-208
Feature: View a ticket quote

  Scenario: 01 View the price and selections on a saved quote
    Given a customer is on My quotes with a saved quote for 3 tickets at 7 credits each
    Given the customer selected the Email delivery method and the Balcony seat section for this quote
    When the customer opens this quote
    Then the Quote page should show a total of 21 credits
    Then the Quote page should show Email as the selected delivery method
    Then the Quote page should show Balcony as the selected seat section

  Scenario: 02 Change the delivery method on a saved quote
    Given a customer has opened their saved quote from My quotes
    Given the selected delivery method is Email
    When the customer changes the delivery method to Post
    Then the open quote should show Post as the selected delivery method
