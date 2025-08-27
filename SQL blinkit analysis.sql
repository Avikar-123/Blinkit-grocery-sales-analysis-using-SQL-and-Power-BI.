SELECT * FROM [Blinkit data ]  
SELECT COUNT(*) FROM [Blinkit data ]

UPDATE [Blinkit data ]
SET Item_Fat_Content= 
CASE 
WHEN Item_Fat_Content IN ('LF','lOW fAT') THEN 'Low Fat'
WHEN Item_Fat_Content IN ('reg','REGULAR')  THEN 'Regular'
ELSE Item_Fat_Content
END 
SELECT DISTINCT(Item_Fat_Content) FROM [Blinkit data ]

SELECT SUM(Sales)  As Total_Sales 
FROM [Blinkit data ]

SELECT CAST(sum(Sales)/1000000 AS decimal(10,2)) AS Total_sales_Million
FROM [Blinkit data ]  Where Outlet_Establishment_Year= 2012

SELECT AVG(Sales) as Average_Total_sales from [Blinkit data ]
SELECT CAST (AVG(Sales) as decimal(10,0)) as Average_Total_sales from [Blinkit data ]
Where Outlet_Establishment_Year= 2012

select COUNT(*) As Total_number_items from [Blinkit data ]
Where Outlet_Establishment_Year= 2012

select CAST(Avg(Rating) As decimal(10,2)) as Average_Rating 
from [Blinkit data ] where Outlet_Establishment_Year= 2012

select item_Fat_Content, Cast (Sum(Sales) As decimal(10,2))AS Total_Sales,
                         CAST (AVG(Sales) as decimal(10,0)) as Average_Total_sales,
						 COUNT(*) As Total_number_items,
                         CAST(Avg(Rating) As decimal(10,2)) as Average_Rating 
from [Blinkit data ]
 where Outlet_Establishment_Year= 2012
group by item_Fat_Content
order by Total_Sales Desc


select top 5 Item_Type, Cast (Sum(Sales) As decimal(10,2))AS Total_Sales,
                         CAST (AVG(Sales) as decimal(10,0)) as Average_Total_sales,
						 COUNT(*) As Total_number_items,
                         CAST(Avg(Rating) As decimal(10,2)) as Average_Rating 
from [Blinkit data ]
 where Outlet_Establishment_Year= 2012
group by Item_Type
order by Total_Sales Desc



select top 5 Item_Fat_Content,outlet_Location_Type ,  Cast (Sum(Sales) As decimal(10,2))AS Total_Sales,
                         CAST (AVG(Sales) as decimal(10,0)) as Average_Total_sales,
						 COUNT(*) As Total_number_items,
                         CAST(Avg(Rating) As decimal(10,2)) as Average_Rating 
from [Blinkit data ]
group by Item_Fat_Content,Outlet_Location_Type
order by Total_Sales Asc

select Outlet_Establishment_Year, 
Cast (Sum(Sales) As decimal(10,2))AS Total_Sales
from [Blinkit data ]
group by Outlet_Establishment_Year
order by Outlet_Establishment_Year Asc


SELECT Outlet_Location_Type, 
       ISNULL([Low Fat], 0) AS Low_Fat, 
       ISNULL([Regular], 0) AS Regular
FROM 
(
    SELECT Outlet_Location_Type, Item_Fat_Content, 
           CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
    FROM [Blinkit data]
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT 
(
    SUM(Total_Sales) 
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;



select Outlet_Size,
        cast(sum(Sales) As Decimal(10,2)) As Total_Sales,
		CAST((sum(sales)*100.0/ sum(sum(Sales))over()) As Decimal(10,2)) As Sales_percentage 
		from [Blinkit data ]
		group by Outlet_Size
		order by outlet_Size  DESC;

Select Outlet_Location_Type,
       CAST(sum(Sales)As decimal(10,2)) As Total_sales,
	   CAST(Avg(Sales) AS decimal(10,0)) AS Average_sales,
	   CAST(Avg(Rating)AS decimal(10,2)) AS Average_rating,
	   count (*) As total_no_items
	   from [Blinkit data ]
	   GROUP by Outlet_Location_Type
	   order by Outlet_Location_Type Desc

Select Outlet_Type,
       CAST(sum(Sales)As decimal(10,2)) As Total_sales,
	   CAST(Avg(Sales) AS decimal(10,0)) AS Average_sales,
	   CAST(Avg(Rating)AS decimal(10,2)) AS Average_rating,
	   count (*) As total_no_items
	   from [Blinkit data ]
	   GROUP by Outlet_Type
	   order by Outlet_Type Desc
	   
