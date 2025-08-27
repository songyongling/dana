# Feedback System API Documentation

## Overview

The Feedback System provides APIs for app clients to submit feedback without authentication and comprehensive admin management capabilities. The system supports various feedback types and statuses with proper tracking and analytics.

## Base URL
```
Production: https://your-domain.com
Development: http://localhost:8080
```

## Authentication

### Public APIs
- **App Client APIs**: No authentication required
- **Endpoints**: `/api/v1/feedback/*`

### Admin APIs  
- **Admin APIs**: Requires admin JWT token
- **Endpoints**: `/api/v1/admin/feedback/*`
- **Authentication**: Bearer token in Authorization header

---

## Public APIs (App Clients)

### 1. Submit Feedback

Submit feedback from app clients without requiring authentication.

**Endpoint:** `POST /api/v1/feedback/submit`

**Headers:**
```
Content-Type: application/json
```

**Request Body:**
```json
{
  "title": "App crashes when uploading images",
  "type": "Bug Report",
  "content": "The app crashes every time I try to upload an image from my gallery. This happens on both WiFi and mobile data.",
  "contact": "user@example.com",
  "deviceInfo": "iPhone 14 Pro, iOS 16.5"
}
```

**Request Fields:**
| Field | Type | Required | Max Length | Description |
|-------|------|----------|------------|-------------|
| title | string | Yes | 200 | Feedback title |
| type | string | Yes | 50 | Feedback type |
| content | string | Yes | 2000 | Detailed feedback content |
| contact | string | No | 100 | Contact information (email/phone) |
| deviceInfo | string | No | 200 | Device and system information |

**Response:**
```json
{
  "code": 200,
  "message": "操作成功",
  "data": 12345
}
```

**Response Fields:**
| Field | Type | Description |
|-------|------|-------------|
| code | integer | HTTP status code |
| message | string | Response message |
| data | long | Generated feedback ID |

---

### 2. Get Feedback Types

Get available feedback types for the client UI.

**Endpoint:** `GET /api/v1/feedback/types`

**Headers:**
```
Content-Type: application/json
```

**Response:**
```json
{
  "code": 200,
  "message": "操作成功",
  "data": [
    "Bug Report",
    "Feature Request",
    "User Experience",
    "Performance Issue",
    "Content Issue",
    "Account Issue",
    "Payment Issue",
    "Other"
  ]
}
```

---

## Admin APIs

### 3. Get Feedback List

Get paginated feedback list with optional filtering.

**Endpoint:** `GET /api/v1/admin/feedback/list`

**Headers:**
```
Authorization: Bearer <admin_jwt_token>
Content-Type: application/json
```

**Query Parameters:**
| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| type | string | No | - | Filter by feedback type |
| status | integer | No | - | Filter by status (0-3) |
| keyword | string | No | - | Search in title and content |
| pageNum | integer | No | 1 | Page number (min: 1) |
| pageSize | integer | No | 20 | Items per page (min: 1) |

**Example Request:**
```
GET /api/v1/admin/feedback/list?type=Bug%20Report&status=0&pageNum=1&pageSize=10
```

**Response:**
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "list": [
      {
        "id": 12345,
        "title": "App crashes when uploading images",
        "type": "Bug Report",
        "content": "The app crashes every time I try to upload an image...",
        "contact": "user@example.com",
        "userId": null,
        "status": 0,
        "statusText": "Pending",
        "adminReply": null,
        "createTime": "2024-01-15T10:30:00",
        "updateTime": "2024-01-15T10:30:00",
        "replyTime": null
      }
    ],
    "pageNum": 1,
    "pageSize": 10,
    "total": 145,
    "totalPages": 15
  }
}
```

---

### 4. Get Feedback Details

Get detailed information about a specific feedback.

**Endpoint:** `GET /api/v1/admin/feedback/{feedbackId}`

**Headers:**
```
Authorization: Bearer <admin_jwt_token>
Content-Type: application/json
```

**Path Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| feedbackId | long | Yes | Feedback ID |

**Example Request:**
```
GET /api/v1/admin/feedback/12345
```

**Response:**
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "id": 12345,
    "title": "App crashes when uploading images",
    "type": "Bug Report",
    "content": "The app crashes every time I try to upload an image from my gallery. This happens on both WiFi and mobile data. Error occurs immediately after selecting image.",
    "contact": "user@example.com",
    "userId": null,
    "status": 1,
    "statusText": "Processing",
    "adminReply": "Thank you for reporting this issue. Our development team is investigating the image upload crash. We'll update you soon.",
    "createTime": "2024-01-15T10:30:00",
    "updateTime": "2024-01-15T14:22:00",
    "replyTime": "2024-01-15T14:22:00"
  }
}
```

---

### 5. Update Feedback

Update feedback status and add admin reply.

**Endpoint:** `POST /api/v1/admin/feedback/update`

**Headers:**
```
Authorization: Bearer <admin_jwt_token>
Content-Type: application/json
```

**Request Body:**
```json
{
  "feedbackId": 12345,
  "status": 2,
  "adminReply": "This issue has been fixed in version 2.1.0. Please update your app to the latest version."
}
```

**Request Fields:**
| Field | Type | Required | Max Length | Description |
|-------|------|----------|------------|-------------|
| feedbackId | long | Yes | - | Feedback ID to update |
| status | integer | No | - | New status (0-3) |
| adminReply | string | No | 2000 | Admin response message |

**Response:**
```json
{
  "code": 200,
  "message": "操作成功",
  "data": true
}
```

---

### 6. Delete Feedback

Delete a feedback entry (admin only).

**Endpoint:** `DELETE /api/v1/admin/feedback/{feedbackId}`

**Headers:**
```
Authorization: Bearer <admin_jwt_token>
Content-Type: application/json
```

**Path Parameters:**
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| feedbackId | long | Yes | Feedback ID to delete |

**Example Request:**
```
DELETE /api/v1/admin/feedback/12345
```

**Response:**
```json
{
  "code": 200,
  "message": "操作成功",
  "data": true
}
```

---

### 7. Get Feedback Statistics

Get statistical data about feedback submissions.

**Endpoint:** `GET /api/v1/admin/feedback/statistics`

**Headers:**
```
Authorization: Bearer <admin_jwt_token>
Content-Type: application/json
```

**Response:**
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    "totalCount": 1247,
    "typeStats": [
      {
        "type": "Bug Report",
        "count": 456
      },
      {
        "type": "Feature Request", 
        "count": 324
      },
      {
        "type": "User Experience",
        "count": 187
      },
      {
        "type": "Performance Issue",
        "count": 142
      },
      {
        "type": "Other",
        "count": 138
      }
    ],
    "statusStats": [
      {
        "status": 0,
        "count": 89
      },
      {
        "status": 1,
        "count": 156
      },
      {
        "status": 2,
        "count": 923
      },
      {
        "status": 3,
        "count": 79
      }
    ]
  }
}
```

---

## Data Models

### Feedback Status

| Status | Value | Description |
|--------|-------|-------------|
| Pending | 0 | Newly submitted, awaiting review |
| Processing | 1 | Admin is working on the feedback |
| Resolved | 2 | Issue has been resolved |
| Closed | 3 | Feedback has been closed |

### Feedback Types

| Type | Description |
|------|-------------|
| Bug Report | Report app bugs and technical issues |
| Feature Request | Suggest new features or improvements |
| User Experience | Report UX/UI related issues |
| Performance Issue | Report app performance problems |
| Content Issue | Report inappropriate or incorrect content |
| Account Issue | Report account-related problems |
| Payment Issue | Report payment or billing problems |
| Other | General feedback not covered by other types |

---

## Error Codes

### HTTP Status Codes

| Code | Description |
|------|-------------|
| 200 | Success |
| 400 | Bad Request - Invalid parameters |
| 401 | Unauthorized - Invalid or missing authentication |
| 403 | Forbidden - Insufficient permissions |
| 404 | Not Found - Resource doesn't exist |
| 500 | Internal Server Error |

### Error Response Format

```json
{
  "code": 400,
  "message": "Feedback title cannot be empty",
  "data": null
}
```

### Common Error Messages

| Error | Description |
|-------|-------------|
| "Feedback title cannot be empty" | Required field validation failed |
| "Feedback type cannot be empty" | Required field validation failed |
| "Feedback content cannot be empty" | Required field validation failed |
| "Feedback not found" | Requested feedback doesn't exist |
| "Failed to submit feedback" | Database or system error |
| "Failed to update feedback" | Update operation failed |

---

## Rate Limiting

- **Public APIs**: 100 requests per minute per IP
- **Admin APIs**: 1000 requests per minute per admin account

## Best Practices

### For App Clients

1. **Validate input** before sending requests
2. **Include device info** for better debugging
3. **Provide contact info** for follow-up communication
4. **Use appropriate feedback types** for better categorization

### For Admin Dashboard

1. **Use pagination** for large datasets
2. **Filter by status** to prioritize urgent issues
3. **Search by keywords** to find specific feedback
4. **Update status regularly** to track progress
5. **Provide meaningful replies** to users

### Error Handling

```javascript
// Example error handling in JavaScript
try {
  const response = await fetch('/api/v1/feedback/submit', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json'
    },
    body: JSON.stringify(feedbackData)
  });
  
  const result = await response.json();
  
  if (result.code === 200) {
    // Success
    console.log('Feedback submitted with ID:', result.data);
  } else {
    // Handle error
    console.error('Error:', result.message);
  }
} catch (error) {
  console.error('Network error:', error);
}
```

---

## Testing

### Example cURL Commands

**Submit Feedback:**
```bash
curl -X POST "http://localhost:8080/api/v1/feedback/submit" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Test feedback",
    "type": "Bug Report", 
    "content": "This is a test feedback submission",
    "contact": "test@example.com",
    "deviceInfo": "Test Device"
  }'
```

**Get Feedback List (Admin):**
```bash
curl -X GET "http://localhost:8080/api/v1/admin/feedback/list?pageNum=1&pageSize=10" \
  -H "Authorization: Bearer YOUR_ADMIN_JWT_TOKEN" \
  -H "Content-Type: application/json"
```

---

## Change Log

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2024-01-15 | Initial release |

---

## Support

For API support or questions, please contact the development team or create a feedback entry using the system itself. 