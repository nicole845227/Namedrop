# Namedrop 

> Your on-chain identity card, powered by BNS and the Stacks blockchain.

Namedrop lets anyone with a Stacks wallet create a shareable profile card stored entirely on-chain. Link your BNS name, bio, socials, and a personal tag — then share your card with the world via a single URL.

---

##  Features

- **On-chain profiles** — all data lives in a Clarity smart contract, not a database
- **BNS-first** — your `.btc` name is the centerpiece of your card
- **Fully self-sovereign** — only you can create, update, or delete your profile
- **Shareable link** — `namedrop.app/alice.btc` resolves to a beautiful profile card
- **Zero fees beyond gas** — no subscriptions, no middlemen

---

##  Tech Stack

| Layer | Tech |
|---|---|
| Smart Contract | Clarity (Stacks) |
| Contract Dev & Testing | Clarinet |
| Frontend | Next.js + Stacks.js |
| Wallet | Hiro Wallet |
| Name Resolution | BNS (Bitcoin Name System) |

---

##  Project Structure
```
namedrop/
├── contracts/
│   └── namedrop.clar
├── tests/
│   └── namedrop_test.ts
├── Clarinet.toml
├── frontend/
│   ├── pages/
│   │   ├── index.tsx
│   │   └── [bns].tsx
│   └── components/
│       └── ProfileCard.tsx
└── README.md
```

---

## Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Node.js v18+
- [Hiro Wallet](https://wallet.hiro.so/) browser extension

### 1. Clone the repo
```bash
git clone https://github.com/nicole845227/Namedrop.git
cd namedrop
```

### 2. Validate and test the contract
```bash
clarinet check
clarinet test
```

### 3. Start the frontend
```bash
cd frontend
npm install
npm run dev
```

---

##  Contract Reference

| Function | Type | Description |
|---|---|---|
| `create-profile` | public | Create a new profile card |
| `update-profile` | public | Update your existing profile |
| `delete-profile` | public | Remove your profile from the chain |
| `get-profile` | read-only | Fetch a profile by principal |
| `profile-exists?` | read-only | Check if a profile exists |
| `get-total-profiles` | read-only | Get total profiles created |

### Error Codes

| Code | Meaning |
|---|---|
| `u100` | Not authorized |
| `u101` | Profile not found |
| `u102` | Invalid input |

---

##  Example Console Usage
```clarity
(contract-call? .namedrop create-profile
  "alice.btc"
  u"Building cool stuff on Stacks "
  "https://example.com/avatar.png"
  "https://alice.dev"
  "aliceonchain"
  "alice-dev"
  "builder"
)

(contract-call? .namedrop get-profile tx-sender)
```

---

##  Roadmap

- [ ] On-chain BNS name ownership verification
- [ ] Soulbound NFT receipt on profile creation (SIP-009)
- [ ] Profile view analytics via indexer
- [ ] Custom card themes as on-chain metadata