[
  .Clients[] as $c
  | ($c.Accounts // [])[]
  | {
      bank: .account_at,
      client: $c.ClientID,
      amount: (.amount | tonumber),
      interest: (.interest | tonumber)
    }
]
| group_by(.bank)
| map({
    bank: .[0].bank,
    account_count: length,
    unique_clients: ([.[].client] | unique),
    total_deposits: ([.[].amount] | add),
    avg_interest_rate: (([.[].interest] | add) / length)
  })
| sort_by(-.total_deposits)