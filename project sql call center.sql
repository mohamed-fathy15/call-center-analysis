select * from dbo.[Sallah Call Center Data Base]
--• 1. Retrieve all records related to the agent named "Rania".--
select*from [dbo].[Sallah Call Center Data Base]
where [Agent_Name]='Rania'
----------------------------------------------------------------------
--• 2. Display the number of calls offered for each day.--
select [Calls_Offered],[Date] from [dbo].[Sallah Call Center Data Base]
--------------------------------------------------------------------
--• 3. List all unique agent names--
select distinct Agent_Name from [dbo].[Sallah Call Center Data Base]
----------------------------------
--• 4. Calculate the average ASA (Average Speed of Answer).-
 select AVG(ASA)as avg_ASA from [Sallah Call Center Data Base]
 --------------------------------------------------------------------
 --• 5. Sort the data by the number of abandoned calls in descending order.--
 SELECT * from [Sallah Call Center Data Base]order by Calls_Abandon desc
--6. Calculate the total forecasted calls and total offered calls for the month of February--
select month,SUM(Forecasted_Calls)as Forecasted_Calls ,sum(Calls_Offered) as Calls_Offered from [Sallah Call Center Data Base]
WHERE Month like '%-02-%'  group by (Month)
----------------------------------------------------------------------------------------------
-- 7. For each agent, calculate the call handling rate as a percentage of handled calls to --
select Agent_Name,SUM(Calls_Handled)*100/SUM (Calls_Offered) as  percentage_of_handled from [Sallah Call Center Data Base]
group by Agent_Name
--------------------------------------------------------------
--8. Using a CASE statement, classify each day's ASA as:
select ASA,Date,
case

when ASA between 5 and 10 then 'good'
when ASA<5 then  'Excellent'
when ASA >10 then 'poor'
end as classify_each_days_ASA
from [Sallah Call Center Data Base]
--------------------------------------------------------------
--•9 Show the records where the number of abandoned calls is above the average number of abandoned calls

select Calls_Abandon  from [Sallah Call Center Data Base]
where Calls_Abandon>(select avg (Calls_Abandon)from [Sallah Call Center Data Base])
------------------------------------------------------------------------------
--• 10. Create a SQL View that shows, for each agent, the total number of handled and abandoned calls.--
create view view_each_agent_total_number_handled_and_abondoncalls as
select Agent_Name,sum(Calls_Handled)as calls_handled,sum(Calls_Abandon)as calls_abandon
from [Sallah Call Center Data Base] group by (Agent_Name)  