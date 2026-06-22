# A Smart Software Requirements Analysis System

## Overview

This project implements a multi-stage prompt chain using LangChain LCEL (LangChain Expression Language) in Dart. The system analyzes a client's unstructured software project description and produces an initial project assessment.

The workflow follows five stages:

1. Interpret the Project Request
2. Identify Possible Project Categories
3. Select the Best Category
4. Extract Missing Requirements
5. Generate an Initial Assessment

Each stage builds on the output of the previous stage, creating a logical reasoning chain from understanding the project to producing actionable recommendations.

## Technologies Used

* Dart
* LangChain
* LangChain OpenAI
* OpenRouter API
* dotenv

## Setup

1. Clone the repository.
2. Install dependencies:

```bash
dart pub get
```

3. Create a `.env` file in the project root:

```env
OPENROUTER_API_KEY=your_api_key
MODEL_NAME=openai/gpt-4o-mini
```

4. Run the application:

```bash
dart run main.dart "Your project description here"
```

## Example

```bash
dart run main.dart "Build a mobile app for online food ordering and delivery tracking."
```

The application will display the output of each analysis stage and a final project assessment.

## Note

The `.env` file is excluded from version control to protect sensitive API credentials.
