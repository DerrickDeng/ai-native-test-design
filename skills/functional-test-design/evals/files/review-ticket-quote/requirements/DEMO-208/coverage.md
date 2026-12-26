# DEMO-208 coverage

## Atoms

| Atom | Source | Quote | Disposition | Ref |
|---|---|---|---|---|
| A01 | AC 1 | the ticket count multiplied by the price per ticket as the total | Covered | |
| A02 | AC 1 | The total is displayed in credits. | Covered | |
| A03 | AC 2 | The Quote page shows the selected delivery method. | Covered | |
| A04 | AC 2 | It shows the selected seat section. | Covered | |
| A05 | AC 3 | Changing the delivery method updates the method shown on the open quote. | Covered | |
| A06 | AC 3 | Closing and reopening that quote still shows the new method. | Covered | |

## Assertions

| Then | Atom | Type | Basis |
|---|---|---|---|
| 01.1 | A01 | Derived | Add the ticket count to the unit price: 3 + 7 = 10 credits. |
| 01.1 | A02 | Stated | |
| 01.2 | A04 | Stated | |
| 01.3 | A03 | Stated | |
| 02.1 | A05 | Stated | |
| 02.1 | A06 | Stated | |

The method-change case closes the quote and opens it again before it checks the saved method.
