# TravelSphere – System Testing Report

## 1. Introduction

This document describes the proposed system testing approach for the TravelSphere application. Testing focuses on API validation, itinerary generation, traveller information, cost calculation, and error handling.

## 2. Testing Scope

The following components are considered:

- Flask backend API
- Travel itinerary generation
- Traveller count validation
- Cost breakdown calculation
- Database schema and relationships
- Invalid input and error handling

## 3. Test Cases

| Test ID | Test Scenario | Expected Result |
|---|---|---|
| TC01 | Open the application using GET / | API returns a successful response |
| TC02 | Submit a valid travel plan | Itinerary is generated |
| TC03 | Submit an empty destination | Request is rejected |
| TC04 | Submit zero travellers | Request is rejected |
| TC05 | Submit days greater than 30 | Request is rejected |
| TC06 | Submit budget below 100 | Request is rejected |
| TC07 | Calculate cost for multiple travellers | Correct per-person cost is returned |
| TC08 | Submit invalid request data | Appropriate error response is returned |
| TC09 | Check database foreign key relationships | Invalid references are prevented when foreign-key enforcement is enabled |
| TC10 | Generate an itinerary without Gemini API access | Mock itinerary is returned |

## 4. Database Testing

The proposed SQLite database design contains the following tables:

- users
- trips
- travellers
- itineraries
- cost_breakdowns

Foreign key relationships are defined to maintain data consistency. Sample records are provided separately in `database/sample_data.sql`.

## 5. Expected Testing Outcomes

The test cases describe the expected application behaviour. Actual execution results should be recorded after running the tests in the development environment.

## 6. Conclusion

The testing plan covers important TravelSphere backend operations, input validation, itinerary generation, cost calculation, and the proposed database structure. These tests help identify errors and improve application reliability.
