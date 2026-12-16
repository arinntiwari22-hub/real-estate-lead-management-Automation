# Real Estate Lead Management Automation

An AI-powered WhatsApp automation system designed to automate real estate enquiries, collect customer requirements, qualify potential leads, and notify the sales team.

Built using **n8n, WhatsApp Cloud API, Google Gemini AI, PostgreSQL, and Telegram Bot API**.

## Project Overview

Real estate businesses receive enquiries from customers interested in purchasing properties. Managing these enquiries manually can be time-consuming and make it difficult to track potential buyers.

This project automates the initial customer interaction through WhatsApp. An AI agent collects property requirements, maintains conversation context, and helps qualify leads for the sales team.

## Key Features

- **WhatsApp Integration:** Handles incoming customer enquiries and sends automated responses.
- **AI-Powered Conversations:** Uses Google Gemini to understand customer responses and guide conversations.
- **Lead Qualification:** Collects property requirements and evaluates potential leads.
- **Conversation Memory:** Maintains customer conversation history.
- **PostgreSQL Integration:** Stores lead information and conversation records.
- **Lead Scoring:** Categorizes leads based on qualification scores.
- **Telegram Notifications:** Sends lead notifications to the sales team.

## Technology Stack

| Technology | Purpose |
|---|---|
| n8n | Workflow automation |
| WhatsApp Cloud API | Customer communication |
| Google Gemini API | AI-powered conversations |
| PostgreSQL | Lead and conversation storage |
| Telegram Bot API | Sales team notifications |
| JavaScript | Data processing and workflow logic |
| Cloudflare Tunnel | Local webhook connectivity during development |

## Customer Information Collected

The chatbot collects information such as:

- Property type
- BHK configuration
- Required area (sq. ft.)
- Preferred location
- Budget
- Purchase timeline
- Site visit preference

## Workflow Architecture

1. Receive incoming WhatsApp messages.
2. Validate incoming message events.
3. Retrieve existing customer and conversation records.
4. Prepare conversation context.
5. Process customer responses using Gemini AI.
6. Generate the next relevant question or response.
7. Send the response through WhatsApp Cloud API.
8. Store lead information and conversation records in PostgreSQL.
9. Evaluate lead qualification.
10. Send relevant notifications through Telegram.

## Lead Management

The system uses lead qualification scores to categorize potential customers into:

- Strong Lead
- Follow-up Required
- Low Priority

This helps the sales team prioritize customer enquiries.

## Challenges Faced & Problem Solving

One of the most challenging parts of this project was integrating the WhatsApp Cloud API with n8n.

### 1. Configuring WhatsApp Cloud API HTTP Requests

I had never implemented this type of API integration before. Initially, I struggled with configuring the HTTP Request node, understanding the POST endpoint, setting the required headers and parameters, and structuring the JSON request body to send WhatsApp messages.

I worked through the API configuration and debugging process until the chatbot could successfully send automated WhatsApp responses.

### 2. Handling Meta Webhook Delivery Status Events

After the initial integration was working, I encountered another unexpected issue.

Meta sends webhook notifications for message delivery statuses, such as sent, delivered, and read, in addition to incoming customer messages.

My workflow was initially processing these status notifications as incoming customer messages. This triggered unnecessary workflow executions, repeated AI model calls, duplicate responses, and eventually Gemini API rate-limit errors.

**Solution:**

I implemented an IF node in n8n to validate incoming webhook events before allowing them into the chatbot workflow.

The condition checks whether the event contains an actual incoming customer message. Status-only notifications are routed away from the chatbot processing path.

This prevented unnecessary AI executions and resolved the repeated-response issue.

### What I Learned

- Configuring HTTP POST requests and integrating external APIs.
- Understanding webhook payloads and message delivery callbacks.
- Debugging workflow execution and API errors.
- Implementing conditional routing to filter webhook events.
- Managing AI API rate limits and unnecessary model calls.
- Building an end-to-end automation involving multiple integrated services.

## Project Architecture

**Customer → WhatsApp → n8n → Gemini AI → PostgreSQL → Telegram Notification**

## Project Screenshots

### 1. Automation Workflow
Complete n8n workflow showing WhatsApp integration, AI processing, database operations, and Telegram notifications.

![Automation Workflow](screenshots/Workflow%20Overview.png)

### 2. WhatsApp Chatbot Demo
Demonstration of the chatbot interacting with a customer and collecting property requirements.

![WhatsApp Demo](screenshots/Whatsapp%20Demo.jpeg)


### 3. Conversation History
Conversation history stored to maintain context across customer interactions.

![Conversation History](screenshots/Conversation%20History%20.png)

### 4. PostgreSQL Database
Customer lead information and records stored in PostgreSQL.

![Database Records](screenshots/Database.png)

### 5. Telegram Notification
Automated Telegram notification generated by the lead management workflow.

![Telegram Notification](screenshots/Telegram%20Notification.jpeg)


## Project Status

The core automation workflow has been implemented and tested locally, including WhatsApp conversations, database storage, and Telegram notifications.

The current setup uses a local n8n instance and a temporary Cloudflare Tunnel for webhook connectivity. Production deployment and hosting configuration are separate considerations.

## Security

Credentials, API tokens, database passwords, private webhook URLs, and personal customer information are intentionally excluded from this public repository.

## Author

**Arin Tiwari**

B.Tech Graduate | Data Analytics | AI Automation

GitHub: [@arinntiwari22-hub](https://github.com/arinntiwari22-hub)

Developed as a practical project exploring AI-powered customer interaction, workflow automation, API integration, and lead management.
