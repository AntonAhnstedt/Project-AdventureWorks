USE AdventureWorks2025

SELECT pc.Name AS HuvudKategori, SUM(ss.Linetotal)/1000000 AS FörsäljningPerKategori
FROM Sales.SalesOrderDetail ss
INNER JOIN Production.Product p
    ON ss.ProductId = p.ProductID
INNER JOIN Production.ProductSubcategory psc 
    ON p.ProductSubcategoryId = psc.ProductSubcategoryId
INNER JOIN Production.ProductCategory pc 
    ON psc.ProductCategoryId = pc.ProductCategoryId
GROUP BY pc.Name
ORDER BY FörsäljningPerKategori DESC