# SQL Interview Questions Evaluation

| Question | Difficulty | Status | Issues |
|----------|------------|---------|---------|
| 1: JOINs | Easy-Medium | Complete | None |
| 2: NULL Handling | Medium | Incomplete | Contradictory WHERE clause with COALESCE subquery |
| 3: Performance | Medium | Complete | None |
| 4: Complex Aggregation | Medium-Hard | Complete | None |
| 5: Date Calculations | Medium | Complete | None |

## Assessment Summary

**Overall Difficulty**: Medium  
**Coverage Requirements**: Met (JOINs, NULL handling, Performance)  
**Answer Completeness**: 80% (4/5 correct)  

**Key Finding**: Question 2 contains logical flaw that returns empty results. WHERE clause filters NULL managers while COALESCE attempts to retrieve manager names for NULL values.

**Recommendation**: Fix Question 2 by removing COALESCE subquery.
