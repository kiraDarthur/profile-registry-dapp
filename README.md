# Profile Registry dApp

## Overview

This project was developed as part of a coding challenge. 
It is a simple decentralized application (dApp) that allows users to connect their wallet and register a profile name stored on the blockchain.

The goal of this project was to focus on understanding the fundamentals of smart contract development, testing, and basic frontend structure.

---

## Features

- Connect wallet (MetaMask integration prepared in frontend)
- Register a profile name on-chain
- Update profile name
- Retrieve profile by wallet address
- Input validation (name restrictions)
- Event emission for profile updates

---

## Smart Contract

The smart contract is written in Solidity and stores a mapping between wallet addresses and usernames.

### Key Features:
- `mapping(address => string) public profiles`
- `setProfile(string name)` to register/update profile
- `ProfileUpdated` event for tracking changes
- Input validation (non-empty and max 32 characters)

---

## Frontend

A simple HTML/CSS interface was created to interact with the smart contract.

The UI includes:
- Wallet connection button
- Input field for profile name
- Buttons for saving and viewing profile

Note: The frontend structure is prepared, but full Web3 integration (ethers.js connection) was not completed.

---

## Tests

Smart contract tests were implemented using Foundry.

Testing approach followed basic TDD principles:

- `setUp()` to initialize test state
- `vm.prank()` to simulate different wallet addresses
- `vm.expectRevert()` to test validation failures

### Test coverage:
- Profile creation works correctly
- Input validation prevents invalid names

Working with Foundry tests was one of the most valuable parts of this project, as it was my first time applying smart contract testing in practice.

---

## Technical Decisions

- Chose a simple mapping-based design to keep the contract minimal and efficient
- Used events to allow frontend tracking of updates
- Added input validation to prevent invalid or empty names
- Focused on simplicity and clarity rather than complexity

---

## Limitations

While the smart contract and frontend were implemented successfully, full integration between the frontend and blockchain (using ethers.js or similar libraries) was not completed.

This was a conscious decision to prioritize understanding of core concepts such as smart contract logic and testing.

This project served as a practical introduction to dApp development and highlighted the next step in my learning journey: full frontend-blockchain integration.

---

## Learning Resources

During development, I used a combination of official documentation and learning platforms:

- Foundry Book – https://book.getfoundry.sh 
- OpenZeppelin Blog – https://blog.openzeppelin.com 
- LearnWeb3 DAO – https://learnweb3.io 
- Subvisual Blog 
- YouTube tutorials on Solidity and dApp development 
- W3Schools for general web development fundamentals 
- Curso em Vídeo (HTML/CSS basics)

Example tutorial used:
- https://www.youtube.com/watch?v=Q6clNJxlk1g

---

## Final Note

This project was built as a learning experience. 
Most of the implementation was done while learning the tools and concepts for the first time, with a focus on understanding rather than complexity.

