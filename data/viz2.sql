USE AdventureWorks2025

SELECT
    CONCAT(YEAR(soh.OrderDate), ' ', DATENAME(MONTH, soh.OrderDate)) AS Månad,
    SUM(sod.LineTotal)/1000000 AS Försäljning
FROM Sales.SalesOrderDetail sod
INNER JOIN Sales.SalesOrderHeader soh
    ON sod.SalesOrderID = soh.SalesOrderID
GROUP BY
    YEAR(soh.OrderDate),
    MONTH(soh.OrderDate),
    DATENAME(MONTH, soh.OrderDate)
ORDER BY
    YEAR(soh.OrderDate) ASC,
    MONTH(soh.OrderDate) ASC

    

SELECT
    CAST(soh.OrderDate AS DATE) AS Dag,
    SUM(sod.LineTotal)/1000000 AS Försäljning
FROM Sales.SalesOrderDetail sod
INNER JOIN Sales.SalesOrderHeader soh
    ON sod.SalesOrderID = soh.SalesOrderID
GROUP BY
    soh.OrderDate
ORDER BY
    Dag ASC