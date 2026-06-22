# Database\_Assignment\_2

1. Our query used multiple joins and subquery in WHERE clause, causing redundant and high execution cost.



Problems was in sequential scans in large table(O(n)) and redundant filtering after joins



I optimized it by adding CTEs to pre-filter datasets, also applied filtering before joins, reduced dataset size early and added indexes on join and filter columns



Indexes Used

* opt\_orders(client\_id)
* opt\_orders(order\_date)
* opt\_reviews(product\_id)
* opt\_clients(status)



Results:

Non-optimized query

Planning Time: 1.071 ms

Execution Time: 45020.538 ms





Optimized query

Planning Time: 10.713 ms

Execution Time: 1797.153 ms

