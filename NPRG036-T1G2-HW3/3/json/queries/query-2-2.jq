def parse_int:
  sub("^0+"; "") | if . == "" then 0 else tonumber end;

def to_hours:
  rtrimstr("Z") | split(":") | map(parse_int) | .[0] + (.[1] / 60) + (.[2] / 3600);

[
  .Banks[] as $b
  | ($b.Branches // [])[]
  | {
      branch_id: .BranchID,
      bank_name: $b.name,
      opening_hour: .opening_hour,
      closing_hour: .closing_hour,
      open_hours: ((.closing_hour | to_hours) - (.opening_hour | to_hours))
    }
] as $all
| ([$all[].open_hours] | add / ($all | length)) as $avg
| {
    overall_avg_open_hours: $avg,
    above_average_branches: (
      $all
      | map(select(.open_hours > $avg) | . + { diff_from_avg: (.open_hours - $avg) })
      | sort_by(-.open_hours)
    )
  }