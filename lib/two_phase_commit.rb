# frozen_string_literal: true

# Two-Phase Commit Protocol
#
# Simulate 2PC with a coordinator and multiple participants.
# The coordinator asks participants to prepare, then commits or aborts
# based on their votes. Supports simulated failures and timeout recovery.
#
# Implement in order:
#   1. Participant — can prepare, commit, abort, and simulate failures
#   2. Coordinator — orchestrates 2PC across participants
#   3. TransactionLog — records decisions for recovery

class Participant
  attr_reader :id, :state, :data

  # Participant states: :init, :prepared, :committed, :aborted, :failed
  STATES = %i[init prepared committed committed aborted failed].freeze

  # Initialize a participant.
  #
  # @param id [String] participant identifier
  def initialize(id)
    raise NotImplementedError, "Implement Participant#initialize"
  end

  # Prepare phase: check if this participant can commit.
  # Returns true (vote yes) or false (vote no).
  # A failed participant always votes no.
  #
  # @param transaction_data [Hash] the proposed changes
  # @return [Boolean] vote
  def prepare(transaction_data)
    raise NotImplementedError, "Implement Participant#prepare"
  end

  # Commit the prepared transaction.
  #
  # @return [Boolean] true if committed successfully
  def commit
    raise NotImplementedError, "Implement Participant#commit"
  end

  # Abort the transaction and roll back.
  #
  # @return [Boolean] true if aborted
  def abort_transaction
    raise NotImplementedError, "Implement Participant#abort_transaction"
  end

  # Simulate a crash — participant becomes unresponsive.
  def crash!
    raise NotImplementedError, "Implement Participant#crash!"
  end

  # Recover from a crash.
  #
  # @param decision [Symbol] :commit or :abort (from coordinator log)
  def recover(decision)
    raise NotImplementedError, "Implement Participant#recover"
  end

  # Check if participant has failed.
  #
  # @return [Boolean]
  def failed?
    raise NotImplementedError, "Implement Participant#failed?"
  end
end

class TransactionLog
  Entry = Struct.new(:tx_id, :phase, :decision, :participants, :timestamp, keyword_init: true)

  attr_reader :entries

  # Initialize an empty transaction log.
  def initialize
    raise NotImplementedError, "Implement TransactionLog#initialize"
  end

  # Record a log entry.
  #
  # @param tx_id [String] transaction ID
  # @param phase [Symbol] :prepare, :commit, :abort
  # @param decision [Symbol, nil] :commit, :abort, or nil
  # @param participants [Array<String>] participant IDs
  # @return [Entry]
  def record(tx_id, phase, decision: nil, participants: [])
    raise NotImplementedError, "Implement TransactionLog#record"
  end

  # Find the decision for a transaction.
  #
  # @param tx_id [String] transaction ID
  # @return [Symbol, nil] :commit, :abort, or nil
  def decision_for(tx_id)
    raise NotImplementedError, "Implement TransactionLog#decision_for"
  end
end

class Coordinator
  attr_reader :participants, :log

  # Initialize the coordinator with participants.
  #
  # @param participants [Array<Participant>] the participants
  #
  # Example:
  #   p1 = Participant.new("db1")
  #   p2 = Participant.new("db2")
  #   coord = Coordinator.new([p1, p2])
  def initialize(participants)
    raise NotImplementedError, "Implement Coordinator#initialize"
  end

  # Execute a 2PC transaction. Returns the outcome.
  #
  # Phase 1 (Prepare): Ask all participants to prepare. Collect votes.
  # Phase 2 (Decision): If all vote yes → commit all. Otherwise → abort all.
  # Handles participant failures: if a participant is unresponsive, vote is no.
  #
  # @param tx_id [String] transaction identifier
  # @param data [Hash] the transaction data
  # @param timeout [Float] seconds to wait for each participant (for future use)
  # @return [Hash] { tx_id:, decision:, votes:, committed:, aborted: }
  def execute(tx_id, data, timeout: 5.0)
    raise NotImplementedError, "Implement Coordinator#execute"
  end

  # Recover a participant using the coordinator's log.
  #
  # @param participant [Participant] the participant to recover
  # @param tx_id [String] the transaction to recover
  # @return [Symbol] the recovery decision (:commit or :abort)
  def recover_participant(participant, tx_id)
    raise NotImplementedError, "Implement Coordinator#recover_participant"
  end
end
