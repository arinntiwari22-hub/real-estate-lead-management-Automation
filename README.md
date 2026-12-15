# Real Estate Lead Management Automation

An AI-powered WhatsApp automation system designed to automate real estate enquiries, collect customer requirements, qualify potential leads, and notify the sales team.

Built using **n8n, WhatsApp Cloud API, Google Gemini AI, PostgreSQL, and Telegram Bot API**.

## Project Overview

Real estate businesses receive enquiries from customers who are interested in purchasing properties. Managing these enquiries manually can be time-consuming and make it difficult to track potential buyers.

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

## Project Architecture

The automation connects the following components:

**Customer → WhatsApp → n8n → Gemini AI → PostgreSQL → Telegram Notification**

## Project Status

The core automation workflow has been implemented and tested locally, including WhatsApp conversations, database storage, and Telegram notifications.

The current setup uses a local n8n instance and a temporary Cloudflare Tunnel for webhook connectivity. Production deployment and hosting configuration are separate considerations.

## Security

Credentials, API tokens, database passwords, private webhook URLs, and personal customer information are intentionally excluded from this public repository.

## Author

Developed as a practical automation project exploring AI-powered customer interaction, workflow orchestration, and lead management.
