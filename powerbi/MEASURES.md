# Dashboard measures (DAX)

All measures live on the `FactSales` table and are stored as **report-level measures** inside `GoVentes_Dashboard.pbix`. They are listed here for documentation and so they can be re-created in the model if needed (Home → New measure).


## 1 Sales

### Total Sales
Quantity x unit sale price

Format: `#,0`

```dax
Total Sales =
SUM ( FactSales[TotalAmount] )
```

### Total Cost

Format: `#,0`

```dax
Total Cost =
SUM ( FactSales[TotalCost] )
```

### Gross Margin
Total sales minus total cost

Format: `#,0`

```dax
Gross Margin =
SUM ( FactSales[Margin] )
```

### Margin %

Format: `0.0%`

```dax
Margin % =
DIVIDE ( [Gross Margin], [Total Sales] )
```


## 2 Volume

### Units Sold

Format: `#,0`

```dax
Units Sold =
SUM ( FactSales[Quantity] )
```

### Orders

Format: `#,0`

```dax
Orders =
DISTINCTCOUNT ( FactSales[ORDER_NUMBER] )
```

### Order Lines

Format: `#,0`

```dax
Order Lines =
COUNTROWS ( FactSales )
```

### Avg Order Value

Format: `#,0`

```dax
Avg Order Value =
DIVIDE ( [Total Sales], [Orders] )
```

### Avg Selling Price

Format: `#,0.00`

```dax
Avg Selling Price =
DIVIDE ( [Total Sales], [Units Sold] )
```


## 3 Reach

### Active Branches

Format: `#,0`

```dax
Active Branches =
DISTINCTCOUNTNOBLANK ( FactSales[sk_Branch] )
```

### Active Customers
Distinct retailer contacts with at least one order line

Format: `#,0`

```dax
Active Customers =
DISTINCTCOUNTNOBLANK ( FactSales[sk_RetailerContact] )
```

### Products Sold

Format: `#,0`

```dax
Products Sold =
DISTINCTCOUNTNOBLANK ( FactSales[sk_Product] )
```


## 4 Time intelligence

### Sales YoY %
Growth of the latest year in the current selection vs the prior year, like-for-like: a partial year (2007, loaded to 20 Jul) is compared with the same period of the previous year

Format: `+0.0%;-0.0%;0.0%`

```dax
Sales YoY % =
VAR LastYear = MAX ( DimDate[CalendarYear] )
VAR LastSalesDate = CALCULATE ( MAX ( FactSales[ORDER_DATE] ), REMOVEFILTERS () )
VAR PYCutoff =
    IF (
        LastYear = YEAR ( LastSalesDate ),
        EDATE ( LastSalesDate, -12 ),
        DATE ( LastYear - 1, 12, 31 )
    )
VAR CurrentSales = CALCULATE ( [Total Sales], DimDate[CalendarYear] = LastYear )
VAR PriorSales =
    CALCULATE (
        [Total Sales],
        DimDate[CalendarYear] = LastYear - 1,
        DimDate[FullDateAlternateKey] <= PYCutoff
    )
RETURN
    DIVIDE ( CurrentSales - PriorSales, PriorSales )
```


## 5 Quality

### Loss-making Lines

Format: `#,0`

```dax
Loss-making Lines =
CALCULATE ( COUNTROWS ( FactSales ), FactSales[Margin] < 0 )
```

### Loss-making Share %
Share of order lines sold below unit cost

Format: `0.0%`

```dax
Loss-making Share % =
DIVIDE ( [Loss-making Lines], [Order Lines] )
```
