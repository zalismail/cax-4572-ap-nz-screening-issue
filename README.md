# CAX-4572 AP NZ Screening Issue - SQL Optimization

## Overview
This PR contains optimized SQL scripts for the AP NZ screening issue. The original scripts used temporary tables which have been refactored to use WITH statements (CTEs) for better performance and cleaner code.

## Changes Made

### 1. Entity/Trading Names Query (`entity_trading_names_with_statements.sql`)
- **Original**: Used temporary tables `tmp_active_merchants`, `tmp_acct_name`, `tmp_bus_name`
- **Optimized**: Converted to WITH statements using CTEs: `active_merchants`, `acct_name`, `bus_name`
- **Benefits**: 
  - No temporary table creation/cleanup required
  - Single execution statement
  - Better readability and maintainability
  - Reduced database overhead

### 2. Business Owners Query (`business_owners_with_statements.sql`)
- **Original**: Used temporary tables `active_merchants_ind`, `bo1`, `bo2`, `bo3`, `bo4`
- **Optimized**: Converted to WITH statements using CTEs for all components
- **Benefits**:
  - Eliminates need for table creation and cleanup
  - Consolidates 4 separate business owner extracts into a single query
  - Improved performance through single execution
  - Cleaner, more maintainable code structure

## Key Improvements

### Code Quality
- ✅ Standardized function names (`CHR()` instead of `CHAR()`)
- ✅ Improved formatting and indentation
- ✅ Better organization of complex logic
- ✅ Removed commented/unused code sections

### Performance
- ✅ Eliminated temporary table overhead
- ✅ Single statement execution
- ✅ Reduced database I/O operations
- ✅ No cleanup operations required

### Maintainability
- ✅ Logical flow from base data to final results
- ✅ Clear separation of concerns in CTEs
- ✅ Easier to understand and modify
- ✅ Self-contained queries

## Usage

### Entity/Trading Names
```sql
-- Run the entity_trading_names_with_statements.sql file
-- Returns combined entity and trading name data
```

### Business Owners
```sql
-- Run the business_owners_with_statements.sql file  
-- Returns combined business owner data from all 4 individual sources
```

## Technical Details

Both scripts:
- Use the same merchant ID list (331 merchants)
- Apply identical data cleaning and transformation logic
- Maintain the same output schema and data quality
- Handle country-specific date formatting (US/CA vs others)
- Include comprehensive address and contact information cleaning

## Testing
- [ ] Verify output matches original temporary table approach
- [ ] Confirm performance improvements
- [ ] Validate data integrity and completeness
- [ ] Test in development environment before production deployment
