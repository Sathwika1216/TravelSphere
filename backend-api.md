# TravelSphere Backend API Documentation

## 1. Overview

TravelSphere uses a Flask-based backend API to generate travel itineraries based on user preferences.

The API accepts travel details such as destination, number of days, budget, interests, and traveller information. It returns a generated itinerary with traveller metadata and a cost breakdown.

## 2. Base URL

When running locally:

`http://localhost:5000`

## 3. API Endpoints

### 3.1 Health Check

**Endpoint:** `GET /`

Checks whether the TravelSphere backend is running.

**Example Response:**

```json
{
  "status": "ok",
  "service": "TravelSphere API"
}
```

### 3.2 Generate Travel Plan

**Endpoint:** `POST /api/travel/plan`

Generates a travel itinerary based on the submitted travel preferences.

**Example Request Body:**

```json
{
  "destination": "Hyderabad",
  "days": 3,
  "budget": 15000,
  "interests": ["food", "history"],
  "travellers": [
    {"name": "Asha"},
    {"name": "Rohan"}
  ]
}
```

### Request Parameters

| Parameter | Type | Description |
|---|---|---|
| destination | String | Destination for the trip |
| days | Integer | Number of days (1–30) |
| budget | Number | Total trip budget in INR |
| interests | Array | List of travel interests |
| travellers | Array | List of traveller details |
| traveller_count | Integer | Number of travellers, when supplied |

## 4. Input Validation

The API validates the submitted travel information before generating an itinerary.

### Destination
- Must not be empty.
- Invalid input returns HTTP 400.

### Number of Days
- Must be between 1 and 30.
- Values outside this range return HTTP 400.

### Budget
- Must be at least ₹100.
- Values below this amount return HTTP 400.

### Traveller Information
- At least one traveller is required.
- A request with zero travellers returns HTTP 400.

**Example Error Response:**

```json
{
  "error": "At least one traveller is required"
}
```

## 5. Default Values

The backend supports default values for travel preferences when optional values are not supplied.

| Parameter | Default Value |
|---|---|
| destination | Hyderabad |
| days | 3 |
| budget | 10000 |
| interests | Empty list |

## 6. Cost Breakdown

The itinerary generator calculates the travel budget using the following allocation:

| Category | Budget Allocation |
|---|---:|
| Transport | 35% |
| Accommodation | 30% |
| Food | 20% |
| Activities | 15% |

The system also calculates:
- Total trip cost
- Number of travellers
- Cost per person

**Example:** For a total budget of ₹16,000 shared by four travellers, the per-person cost is ₹4,000.

## 7. API Processing Flow

1. The client sends a POST request to `/api/travel/plan`.
2. The backend reads the JSON request body.
3. Travel preferences and traveller information are extracted.
4. Input values are validated.
5. The backend calls `generate_itinerary()` from `itinerary_generator.py`.
6. The itinerary generator prepares the itinerary and cost breakdown.
7. The generated result is returned as a JSON response.

## 8. Error Handling

The API handles different types of errors.

### Invalid Input
Returns HTTP 400 when submitted values are invalid.

### Missing Request Body
Returns HTTP 400 when the request body is missing or invalid.

### Server Error
Returns HTTP 500 if an unexpected error occurs during itinerary generation.

## 9. CORS

The backend uses Flask-CORS to allow cross-origin requests, enabling communication between the frontend and Flask backend.

## 10. Environment Variables

The backend loads environment variables from a `.env` file when available.

| Variable | Description |
|---|---|
| PORT | Port used by the Flask server |
| FLASK_DEBUG | Enables or disables Flask debug mode |
| GEMINI_API_KEY | API key used for Gemini-based itinerary generation |

The default port is 5000.

## 11. Backend Components

### app.py

Responsible for:
- Creating the Flask application
- Configuring CORS
- Defining API routes
- Validating travel requests
- Calling the itinerary generator
- Returning JSON responses

### itinerary_generator.py

Responsible for:
- Generating travel itineraries
- Preparing mock itineraries when Gemini is unavailable
- Calculating cost breakdowns
- Processing traveller information

## 12. Database Design

A proposed SQLite database schema is provided under the `database/` directory.

The schema includes:

- `users`
- `trips`
- `travellers`
- `itineraries`
- `cost_breakdowns`

The schema defines primary keys, foreign keys, and constraints to support data consistency.

Sample records are available in `database/sample_data.sql`.

**Note:** The database schema is a proposed design for Issue #7. It is not currently integrated into the Flask application's runtime.

## 13. Testing

API test cases are maintained in:

`tests/test_travel_api.py`

The tests cover:
- Cost breakdown calculation
- Group traveller metadata
- Zero-traveller validation
- Successful group trip generation
- Health-check endpoint
- Empty destination validation
- Invalid number of days
- Budget validation

## 14. Running the Backend

Start the Flask application using the project's configured startup command.

When the application starts successfully, the API is available at:

`http://localhost:5000`

The health-check endpoint can be accessed using:

`GET /`

## 15. Summary

The TravelSphere backend provides a Flask REST API for travel itinerary generation, input validation, group traveller support, and cost calculation.

The main itinerary endpoint is:

`POST /api/travel/plan`
`POST /api/travel/plan`

It accepts travel preferences and passes them to the itinerary generation module, returning the generated itinerary as JSON.
