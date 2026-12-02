def parse_int:
  sub("^0+"; "") | if . == "" then 0 else tonumber end;

def to_hours:
  rtrimstr("Z") | split(":") | map(parse_int) | .[0] + (.[1] / 60) + (.[2] / 3600);

[
  .Banks[]
  | select((.Branches // []) | length > 0)
  | (.Branches | map(. + { open_hours: ((.closing_hour | to_hours) - (.opening_hour | to_hours)) })) as $branches
  | {
      bank_id: .BankID,
      bank_name: .name,
      branch_count: ($branches | length),
      total_open_hours: ([$branches[].open_hours] | add),
      avg_open_hours: (([$branches[].open_hours] | add) / ($branches | length)),
      longest_open_branch: ($branches | max_by(.open_hours) | {
        BranchID: .BranchID,
        opening_hour: .opening_hour,
        closing_hour: .closing_hour,
        open_hours: .open_hours
      })
    }
]
| sort_by(-.total_open_hours)