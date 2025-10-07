--select * from [dbo].[CovidDeaths]


select location,date,total_cases,new_cases,total_deaths,population
from [dbo].[CovidDeaths]
order by location,date

-- Total Cases Vs Total Deaths.
select location,date,total_cases,total_deaths, cast(total_deaths as float )/cast (total_cases as float) * 100 as [Deaths%]
from [dbo].[CovidDeaths]
where location like '%Ind%'
order by location,date 

-- Total cases Vs Population .
-- % of Population got COVID .
select location,date,total_cases,population, cast(total_cases as float )/cast (population as float) * 100 as [+VE Covid %]
from [dbo].[CovidDeaths]
where location like '%India%'
order by location,date


-- Contry Higest +ve Compare to Populatio .
select location,population,Max(total_cases ) as [Higest CNT], Max(cast(total_cases as float )/cast (population as float)) * 100 as [ MAX%]
from [dbo].[CovidDeaths]
group by location ,population
order by location

-- Contry Higest Death Compare to Populatio .
select location,population,Max(total_deaths ) as [Higest Death CNT]
from [dbo].[CovidDeaths]
group by location ,population
order by [Higest Death CNT] desc

--continate with higest deth count
select continent,Max(total_deaths ) as [Higest Death Continent]
from [dbo].[CovidDeaths]
group by continent
order by [Higest Death Continent] desc

--select * from [dbo].[CovidVacci]


-- total population and vaccination	                                                 
select det.Date,det.continent,det.location,det.total_cases,det.population,vac.new_vaccinations,
sum(vac.new_vaccinations) over(partition by det.location order by det.Date) 
from [dbo].[CovidDeaths] as [det]													 
join [dbo].[CovidVacci] as [vac]													 
on det.location=vac.location														 
and det.date=vac.date																 
where det.continent is not null														 
order by det.location	,det.Date	





