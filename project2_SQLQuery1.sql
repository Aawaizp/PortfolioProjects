select * from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]


--Standardize Date Format
select SaleDate, CONVERT(Date,SaleDate) from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]

update [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]
set SaleDate =  CONVERT(Date,SaleDate)


-- Populate PropertyAddress Col

select a.ParcelID,a.PropertyAddress,b.ParcelID,b.PropertyAddress,isnull(a.PropertyAddress,b.PropertyAddress)
from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] a
join [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] b
	on a.ParcelID = b.ParcelID
	and a.UniqueID != b.UniqueID
where  a.PropertyAddress is null


update a
set PropertyAddress = isnull(a.PropertyAddress,b.PropertyAddress)
from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] a
join [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] b
	on a.ParcelID = b.ParcelID
	and a.UniqueID != b.UniqueID
where  a.PropertyAddress is null


-- Address / City / State

select PropertyAddress 
from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]

select SUBSTRING(PropertyAddress,1,CHARINDEX(',',PropertyAddress)-1) as Address,
SUBSTRING(PropertyAddress,CHARINDEX(',',PropertyAddress)+1,len(PropertyAddress)) as State
from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]


-- changing col by splithing Address / State (PropertyAddres)

alter table [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]
add PropertyAddres varchar(255)
update [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]
set PropertyAddress = SUBSTRING(PropertyAddress,1,CHARINDEX(',',PropertyAddress)-1)

alter table [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]
add PropertyState varchar(255)
update [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]
set PropertyState = SUBSTRING(PropertyAddress,CHARINDEX(',',PropertyAddress)+1,len(PropertyAddress))

select PropertyAddress,PropertyState from  [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]


-- Now (OwnerAddress)

select OwnerAddress from  [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]

select PARSENAME(REPLACE(OwnerAddress,',','.'),3),
PARSENAME(REPLACE(OwnerAddress,',','.'),2),
PARSENAME(REPLACE(OwnerAddress,',','.'),1)

from[dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 



alter table [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 
add OwnerAddres varchar(255)
update [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 
set OwnerAddres = PARSENAME(REPLACE(OwnerAddress,',','.'),3)


alter table [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 
add Ownercity varchar(255)
update [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 
set Ownercity = PARSENAME(REPLACE(OwnerAddress,',','.'),2)

alter table [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 
add Ownerstate varchar(255)
update [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 
set Ownerstate = PARSENAME(REPLACE(OwnerAddress,',','.'),1)

select OwnerAddres,Ownercity,Ownerstate from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 


-- Change Yes or No in Sold as Vacant Col
select SoldAsVacant from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 



select distinct (SoldAsVacant)
from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 



select SoldAsVacant,
case 
when SoldAsVacant = 1 then 'Yes'
when SoldAsVacant = 0 then 'No'
else cast (SoldAsVacant as varchar(255))
end 
from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]


alter table [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]
alter column SoldAsVacant varchar (255)
update [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)]
set SoldAsVacant = case 
when SoldAsVacant = 1 then 'Yes'
when SoldAsVacant = 0 then 'No'
else cast (SoldAsVacant as varchar(255))
end 

select distinct (SoldAsVacant)
from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 



-- remove duplicates 
-- finding duplicate 
with rownum_cte as (
select *,ROW_NUMBER () over	(partition by parcelid,saleprice,saledate,legalreference order by uniqueid)	row_num
from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 
)
select * from rownum_cte
where row_num > 1



-- deleting Duplicate 

with rownum_cte as (
select *,ROW_NUMBER () over	(partition by parcelid,saleprice,saledate,legalreference order by uniqueid)	row_num
from [dbo].[Nashville Housing Data for Data Cleaning (reuploaded)] 
)
delete 
from rownum_cte
where row_num > 1

















