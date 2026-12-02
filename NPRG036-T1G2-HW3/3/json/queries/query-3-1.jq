(.Employees | length) as $total
| .Employees
| group_by(.employed_at // "unassigned")
| map({
    branch: (.[0].employed_at // "unassigned"),
    employee_count: length,
    share_percent: ((length / $total) * 100),
    employees: ([.[] | "\(.first_name) \(.last_name)"] | sort)
  })
| sort_by(-.employee_count, .branch)