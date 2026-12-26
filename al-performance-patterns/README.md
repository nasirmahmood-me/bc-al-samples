# AL performance patterns

Goes with [AL Performance Habits: SetLoadFields, IsEmpty, CalcSums and Other Small Wins](https://nasirmahmood.me/business-central-al-performance-setloadfields-calcsums/).

A small codeunit showing five habits that show up in almost every Business Central code review: partial records with `SetLoadFields`, existence checks with `IsEmpty`, SQL-side totals with `CalcSums`, batch FlowField loading with `SetAutoCalcFields`, and set-based updates with `ModifyAll`.

## Files

- `NMPerformancePatterns.Codeunit.al` — one procedure per pattern, using standard Base Application tables (`Item`, `Sales Header`, `Sales Line`, `Detailed Cust. Ledg. Entry`, `Customer`).

## Notes

- `SetLoadFields` always includes primary key fields. If you read a field that was not listed, the runtime falls back to an extra query.
- `CalcSums` works on normal decimal fields, not FlowFields, and benefits from a key with matching `SumIndexFields`.
- `ModifyAll` with `RunTrigger = true`, or on tables with modify event subscribers, can fall back to row-by-row updates.
- Object ID is `50300` with the `NM` prefix. Treat this as a reference snippet and adjust IDs, permissions, and validation for your own extension.
