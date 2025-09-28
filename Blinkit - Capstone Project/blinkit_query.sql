select * from blinkit_data
select distinct Item_Fat_Content from blinkit_data

update blinkit_data
set Item_Fat_Content = 
case
    when Item_Fat_Content in ('LF', 'low fat') then 'Low Fat'
    when Item_Fat_Content = 'reg' then 'Regular'
    else Item_Fat_Content
end

-- Total Sales
select cast(sum(Total_Sales)/ 1000000 as decimal(10,2))  as Total_Sales_Million from blinkit_data

-- 2. AVERAGE SALES
select * from blinkit_data
select cast(avg(Total_Sales) as int) as avg_sales_million from blinkit_data

-- 3. NO OF ITEMS
SELECT COUNT(*) AS No_of_Orders
FROM blinkit_data

-- 4. AVG RATING
SELECT CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Rating
FROM blinkit_data

--B. Total Sales by Fat Content:
select * from blinkit_data

select Item_Fat_Content, cast(sum(Total_Sales) as decimal(10,2)) as Total_Sales 
from blinkit_data
group by Item_Fat_Content

--C. Total Sales by Item Type
select Item_Type, cast(sum(Total_Sales) as decimal(10,2)) as Total_Sales 
from blinkit_data
group by Item_Type
order by Total_Sales desc

--D. Fat Content by Outlet for Total Sales
SELECT Outlet_Location_Type, 
       ISNULL([Low Fat], 0) AS Low_Fat, 
       ISNULL([Regular], 0) AS Regular
FROM 
(
    SELECT Outlet_Location_Type, Item_Fat_Content, 
           CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
    FROM blinkit_data
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT 
(
    SUM(Total_Sales) 
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;

-- E. Total Sales by Outlet Establishment
select * from blinkit_data

select Outlet_Establishment_Year, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
from blinkit_data
group by Outlet_Establishment_Year
order by Outlet_Establishment_Year

-- F. Percentage of Sales by Outlet Size
SELECT 
    Outlet_Size, 
    CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;

-- G. Sales by Outlet Location
SELECT Outlet_Location_Type, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC

-- H. All Metrics by Outlet Type:
select * from blinkit_data
SELECT Outlet_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Avg_Sales,
		COUNT(*) AS No_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
		CAST(AVG(Item_Visibility) AS DECIMAL(10,2)) AS Item_Visibility
FROM blinkit_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC
