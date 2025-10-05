# Clarity Magic 8-Ball

A decentralized Magic 8-ball implementation built on the Stacks blockchain using Clarity smart contracts. This project leverages blockchain height as a source of pseudo-randomness to provide one of eight mystical responses to user queries.

## Overview

The Magic 8-ball system consists of two main contracts that work together to provide randomized responses:

- **eight-ball-core**: Core randomness engine that uses blockchain height to generate pseudo-random responses
- **response-buffer-manager**: Buffer management system for storing and selecting from eight possible responses

## How It Works

1. Users submit a question to the Magic 8-ball contract
2. The system uses the current blockchain height as a seed for randomness
3. The randomness engine calculates which of the eight responses to return
4. The response buffer manager retrieves the corresponding mystical answer

## Eight Possible Responses

The Magic 8-ball provides eight classic responses:
1. "It is certain"
2. "Reply hazy, try again"
3. "Don't count on it"
4. "It is decidedly so"
5. "Ask again later"
6. "My reply is no"
7. "Without a doubt"
8. "Very doubtful"

## Architecture

### eight-ball-core Contract
- Handles the core randomness generation
- Uses blockchain height modulo 8 for response selection
- Provides the main `ask-question` function

### response-buffer-manager Contract
- Manages the eight response strings
- Provides response lookup functionality
- Handles response buffer initialization

## Getting Started

### Prerequisites
- [Clarinet](https://github.com/hirosystems/clarinet) - Clarity development tool
- Node.js and npm (for testing)
- Git

### Installation

```bash
git clone https://github.com/danosaur98/clarity-magic-8-ball.git
cd clarity-magic-8-ball
npm install
```

### Testing

Run the test suite:
```bash
npm test
```

Run Clarity contract checks:
```bash
clarinet check
```

## Usage

Deploy the contracts to a Stacks testnet or mainnet, then interact with the Magic 8-ball by calling the `ask-question` function with your question as a parameter.

## License

MIT License - see LICENSE file for details

## Contributing

Feel free to submit issues and enhancement requests!