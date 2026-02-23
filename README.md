# Two-Phase Commit Protocol

A ZeroCourse project for Course 9.2: Consensus and Replication.

## What You'll Build

Simulate the Two-Phase Commit (2PC) protocol with a coordinator and multiple participants. Handle prepare/commit/abort phases, participant crashes, and timeout-based recovery.

### Classes

| Class | Description |
|-------|-------------|
| `Participant` | Database node that can prepare, commit, abort, or crash |
| `TransactionLog` | Records decisions for crash recovery |
| `Coordinator` | Orchestrates 2PC across participants |

### Key Methods

| Method | Description |
|--------|-------------|
| `Participant#prepare(data)` | Vote yes/no on transaction |
| `Participant#commit` | Apply prepared changes |
| `Participant#abort_transaction` | Roll back changes |
| `Participant#crash!` | Simulate node failure |
| `Participant#recover(decision)` | Recover using coordinator's decision |
| `Coordinator#execute(tx_id, data)` | Run full 2PC protocol |
| `Coordinator#recover_participant(p, tx_id)` | Help crashed participant recover |
| `TransactionLog#record(tx_id, phase)` | Log a phase decision |
| `TransactionLog#decision_for(tx_id)` | Look up logged decision |

## Getting Started

1. Install dependencies: `bundle install`
2. Run the tests: `bundle exec rspec`
3. Open `lib/two_phase_commit.rb` and implement each class.

## Tips

- Start with `Participant` — it's the simplest (state machine: init → prepared → committed/aborted).
- Then `TransactionLog` — just an array of entries with a lookup method.
- `Coordinator#execute` does two phases: (1) collect prepare votes, (2) commit or abort all.
- If ANY participant votes no (or is crashed), the coordinator must abort ALL.
- The coordinator logs its decision so crashed participants can recover later.

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "Coordinator" # Run only specific tests
```
