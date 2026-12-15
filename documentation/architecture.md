# System Architecture

## Overview

The Real Estate Lead Management Automation system connects WhatsApp, AI, database storage, and Telegram notifications through an n8n workflow.

## Architecture Flow

```text
Customer
   |
   v
WhatsApp Cloud API
   |
   v
n8n Webhook
   |
   v
Incoming Message Validation
   |
   v
Retrieve Existing Lead & Conversation History
   |
   v
Prepare AI Conversation Context
   |
   v
Google Gemini AI Agent
   |
   v
Extract AI Response & Customer Details
   |
   +----------------------+
   |                      |
   v                      v
WhatsApp Reply       Lead Data Processing
                          |
                          v
                    PostgreSQL Database
                          |
                          v
                    Lead Qualification
                          |
                          v
                    Telegram Notification
```

## Component Responsibilities

| Component | Responsibility |
|---|---|
| WhatsApp Cloud API | Receives customer messages and delivers chatbot responses. |
| n8n | Coordinates the automation workflow. |
| Google Gemini | Understands customer responses and generates relevant questions. |
| PostgreSQL | Stores customer leads and conversation records. |
| Telegram Bot API | Notifies the sales team about qualified leads. |
| Cloudflare Tunnel | Exposes the local n8n webhook during development and testing. |

## Conversation Lifecycle

1. A customer sends a WhatsApp message.
2. The webhook receives the incoming event.
3. The workflow validates the event.
4. Existing lead information and conversation history are retrieved.
5. The AI agent processes the conversation context.
6. The chatbot generates an appropriate response.
7. The response is sent back through WhatsApp.
8. Customer information and conversation records are stored in PostgreSQL.
9. Lead qualification is evaluated.
10. The sales team receives a Telegram notification when the notification condition is met.

## Development Environment

The system was developed and tested using a local n8n instance, with Cloudflare Tunnel providing temporary external webhook connectivity.
