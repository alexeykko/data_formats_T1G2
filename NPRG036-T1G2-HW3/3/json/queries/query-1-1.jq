[
  .Clients[]
  | select((.Accounts // []) | length > 0)
  | {
      client_id: .ClientID,
      full_name: ([.first_name, ((.middle_name // [])[] | ltrimstr(" ")), .last_name] | join(" ")),
      account_count: (.Accounts | length),
      total_balance: ([.Accounts[].amount | tonumber] | add),
      projected_annual_interest: ([.Accounts[] | (.amount | tonumber) * (.interest | tonumber)] | add)
    }
]
| sort_by(-.total_balance)