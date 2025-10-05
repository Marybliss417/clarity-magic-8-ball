# Add Magic 8-Ball Smart Contracts

## Overview

This PR introduces a complete Magic 8-ball implementation on the Stacks blockchain using two interconnected Clarity smart contracts. The system provides mystical answers to user questions using blockchain height as a source of pseudo-randomness.

## Features Added

### 🎲 Response Buffer Manager Contract
- **File**: `contracts/response-buffer-manager.clar`
- **Purpose**: Manages the eight classic Magic 8-ball responses
- **Functions**:
  - `get-response(response-id)` - Retrieves a response by ID (0-7)
  - `get-response-count()` - Returns total number of responses (8)
  - `is-valid-response-id(response-id)` - Validates response ID range

### ⚡ Eight-Ball Core Contract  
- **File**: `contracts/eight-ball-core.clar`
- **Purpose**: Handles randomness generation and question processing
- **Functions**:
  - `ask-question(question)` - Main function to get mystical answers
  - `get-total-questions()` - Returns total questions asked
  - `generate-response-id()` - Generates random response ID using block height

## Technical Implementation

### Randomness Generation
- Uses `stacks-block-height` combined with question counter for pseudo-randomness
- Modulo 8 operation ensures even distribution across all responses
- Each question gets a unique seed based on blockchain state

### Response Management
The system includes eight classic Magic 8-ball responses:
1. "It is certain"
2. "Reply hazy, try again"
3. "Don't count on it" 
4. "It is decidedly so"
5. "Ask again later"
6. "My reply is no"
7. "Without a doubt"
8. "Very doubtful"

### Data Storage
- Question counter tracks total usage
- Input validation ensures question length between 1-200 characters
- Return structured data including question ID, response, block height, and randomness seed

## Quality Assurance

- ✅ All contracts pass `clarinet check` validation
- ✅ Clean Clarity syntax with proper error handling
- ✅ Comprehensive input validation
- ✅ Modular architecture with contract separation

## Testing

The implementation includes:
- Syntax validation via Clarinet
- Contract interaction testing framework
- Input validation edge cases

## Files Changed

- `contracts/eight-ball-core.clar` - Core randomness and question handling
- `contracts/response-buffer-manager.clar` - Response storage and retrieval
- `Clarinet.toml` - Project configuration updates
- `tests/` - TypeScript test files (auto-generated)

## Usage Example

```clarity
;; Ask the Magic 8-ball a question
(contract-call? .eight-ball-core ask-question "Will this PR be approved?")

;; Returns: { question-id: u1, question: "Will this PR be approved?", 
;;           response: "It is certain", response-id: u0, 
;;           block-height: u1234, random-seed: u1235 }
```