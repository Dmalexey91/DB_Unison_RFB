CREATE OR ALTER procedure dbo.spJBPPlanningGlobalPartner
    -- exec dbo.spJBPPlanningGlobalPartner @PartnerID = 'GP-12', @Fyear = 2025, @ProgramTypes = 'PC'
@SessionAppId nvarchar(50) = null
, @SessionUserName nvarchar(250) = null
, @where nvarchar(max) = null
, @order nvarchar(1000) = null
, @take int = null
, @skip int = null
, @total int = null out
, @PartnerId varchar(255)
, @FYear int
, @FYearFrom int = null
, @ProgramTypes varchar(255) = null
, @Category varchar(255) = null
, @L3Category varchar(255) = null
, @isRegionalDistributor int = 0
, @Type int = null --1 - actuals,2 - plans
as
begin
    set nocount, xact_abort on;

    declare @LogParams varchar(max) = (select @SessionAppId          as SessionAppId
                                            , @SessionUserName       as SessionUserName
                                            , @where                 as [where]
                                            , @order                 as [order]
                                            , @take                  as take
                                            , @skip                  as skip
                                            , @total                 as total
                                            , @PartnerId             as PartnerId
                                            , @FYear                 as FYear
                                            , @FYearFrom             as FYearFrom
                                            , @ProgramTypes          as ProgramTypes
                                            , @Category              as Category
                                            , @isRegionalDistributor as isRegionalDistributor
                                            , @Type                  as Type
                                       for json path);

    drop table if exists #Sales;

    begin try
        if @FYearFrom is null
            select @FYearFrom = @FYear;

        declare @NetNdp varchar(255) = 'Ndp';

        select @NetNdp = vl.NetNdp
        from dbo.FORM_DATA_TABLE_621 as dt
                 cross apply
             openjson(dt.SectionSettings)
                      with ( NetNdp varchar(255)) as vl
        where dt.FYear = @FYear
          and dt.PartnerId = @PartnerId
          and isjson(dt.SectionSettings) = 1
          and vl.NetNdp is not null;

        create table #Sales
        (
            SalesId                int identity (1, 1) not null,
            PartnerId              nvarchar(255)       null,
            ProgramTypes           nvarchar(255)       null,
            BusinessUnit           nvarchar(255)       null,
            Category               nvarchar(255)       null,
            SubCategory            nvarchar(255)       null,
            L3Category             nvarchar(255)       null,
            FYear                  float               null,
            FQuarter               float               null,
            IsTarget               int                 not null,
            IsQuota                float               not null,
            IsActuals              int                 not null,
            Currency               nvarchar(255)       null,
            TotalSum               float               null,
            TotalSumNdp            float               null,
            ContractualSumUSDNet   float               null,
            ContractualSumUSDNdp   float               null,
            TotalSumLC             float               null,
            TotalSumNdpLC          float               null,
            ContractualSumUSDNetLC float               null,
            ContractualSumUSDNdpLC float               null,
            ContractualUnits       float               null,
            ContractualUnitsNdp    float               null,
            TotalUnits             float               null,
            TotalUnitsNdp          float               null,
            Sob                    float               null,
            IsCollapsed            float               not null,
            Comment                nvarchar(1000)      null,
            TableFrom              varchar(255)        null,
            IsNoPlan               float               null default 0,
            IsNoPlanContractual    float               null default 0,
            IsRollUp               float               null default 0,
            NetNdp                 varchar(255)        null,
            Modified               datetime            null,
            IsTotal                int                 null default 0,
            GlobalCategory         varchar(255)        null,
            IsEmpty                as
                                       iif(
                                               isnull(TotalSum, 0) <> 0 or isnull(TotalSumNdp, 0) <> 0 or
                                               isnull(ContractualSumUSDNet, 0) <> 0 or
                                               isnull(ContractualSumUSDNdp, 0) <> 0
                                           , 0
                                           , 1)
        );

        if @FYear = 2025
            begin
                insert into #Sales
                ( PartnerId
                , ProgramTypes
                , BusinessUnit
                , Category
                , SubCategory
                , L3Category
                , FYear
                , FQuarter
                , IsTarget
                , IsQuota
                , IsActuals
                , Currency
                , TotalSum
                , TotalSumNdp
                , ContractualSumUSDNet
                , ContractualSumUSDNdp
                , TotalSumLC
                , TotalSumNdpLC
                , ContractualSumUSDNetLC
                , ContractualSumUSDNdpLC
                , ContractualUnits
                , ContractualUnitsNdp
                , TotalUnits
                , TotalUnitsNdp
                , Sob
                , IsCollapsed
                , Comment
                , TableFrom
                , IsNoPlan
                , IsNoPlanContractual
                , NetNdp
                , Modified
                , IsRollUp
                , GlobalCategory)
                -- All products except AI PC
                select fy.PartnerID
                     , fy.Offering
                     , 'jbp-print'
                     , fy.Category
                     , fy.SubCategory
                     , fy.L3Category
                     , fy.FYear
                     , fy.FQuarter
                     , fy.IsTarget
                     , fy.IsQuota
                     , fy.IsActuals
                     , 'USD'
                     , fy.TotalSumNet
                     , fy.TotalSumNdp
                     , fy.ContractualSumUSDNet
                     , fy.ContractualSumUSDNdp
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , fy.Sob
                     , fy.IsCollapsed
                     , null
                     , 'store' as TableFrom
                     , 0
                     , 0
                     , 'Ndp'
                     , getdate()
                     , fy.IsRollup
                     , GlobalCategory
                from dbo.JBPFinancialAndSoBStoreGlobalPartnerPivot_25 as fy
                where fy.PartnerID = @PartnerId
                  and fy.FYear >= @FYearFrom
                  and fy.FYear <= @FYear + 2
                  and (fy.Offering = @ProgramTypes or @ProgramTypes is null)
                  and (fy.Category = @Category or @Category is null)
                  and (fy.L3Category = @L3Category or @L3Category is null);

                -- AI PC
                ;with cte_filtered
                    as (select max(dt.Modified)                        as Modified
                             , dt.FYear
                             , dt.FQuarter
                             , @ProgramTypes                           as Offering
                             , dt.Category                             as GlobalCategory
                             , sum(dt.TotalSum)                        as TotalSum
                             , sum(dt.TotalSumNdp)                     as TotalSumNdp
                             , sum(dt.TotalUnits)                      as TotalUnits
                             , sum(dt.TotalSumLC)                      as TotalSumLC
                             , sum(dt.TotalSumNdpLC)                   as TotalSumNdpLC
                             , ct.Category
                             , ct.SubCategory
                             , ct.L3Category
                             , gp.GlobalPartnerId                      as PartnerID
                             , iif(dt.ValueType like '%Plans', 1, 0)   as IsTarget
                             , iif(dt.ValueType like '%Actuals', 1, 0) as IsActual
                        from dbo.FORM_DATA_TABLE_1380 as gp
                                 join dbo.FORM_DATA_TABLE_1434 as ct on ct.CountryCode = gp.Country
                                 join dbo.FORM_DATA_TABLE_1848 as dt on dt.PartnerID = gp.PartnerId
                        where gp.GlobalPartnerId = @PartnerId
                          and dt.FYear >= @FYearFrom
                          and dt.FYear <= @FYear + 2
                          and (@ProgramTypes is null or @ProgramTypes in ('Personal Systems', 'PC'))
                          and (dt.Category = @Category or @Category is null)
                          and (dt.L3Category = @L3Category or @L3Category is null)
                          and dt.ValueType not like 'Sob%'
                        group by dt.FYear
                               , dt.ValueType
                               , dt.FQuarter
                               , dt.Category
                               , ct.Category
                               , ct.SubCategory
                               , ct.L3Category
                               , gp.GlobalPartnerId)
                   , cte_filtered_sob as (select max(dt.Modified)                        as Modified
                                               , dt.FYear
                                               , dt.FQuarter
                                               , @ProgramTypes                           as Offering
                                               , dt.Category                             as GlobalCategory
                                               , avg(dt.TotalSum)                        as Sob
                                               , ct.Category
                                               , ct.SubCategory
                                               , ct.L3Category
                                               , gp.GlobalPartnerId                      as PartnerID
                                               , iif(dt.ValueType like '%Plans', 1, 0)   as IsTarget
                                               , iif(dt.ValueType like '%Actuals', 1, 0) as IsActual
                                          from dbo.FORM_DATA_TABLE_1380 as gp
                                                   join dbo.FORM_DATA_TABLE_1434 as ct on ct.CountryCode = gp.Country
                                                   join dbo.FORM_DATA_TABLE_1848 as dt on dt.PartnerID = gp.PartnerId
                                          where gp.GlobalPartnerId = @PartnerId
                                            and dt.FYear >= @FYearFrom
                                            and dt.FYear <= @FYear + 2
                                            and (@ProgramTypes is null or @ProgramTypes in ('Personal Systems', 'PC'))
                                            and (dt.Category = @Category or @Category is null)
                                            and (dt.L3Category = @L3Category or @L3Category is null)
                                            and dt.ValueType like 'Sob%'
                                            and dt.SubCategory in ('jbp-overall', '')
                                          group by dt.FYear
                                                 , dt.ValueType
                                                 , dt.FQuarter
                                                 , dt.Category
                                                 , ct.Category
                                                 , ct.SubCategory
                                                 , ct.L3Category
                                                 , gp.GlobalPartnerId)
                insert
                into #Sales
                ( PartnerId
                , ProgramTypes
                , BusinessUnit
                , Category
                , SubCategory
                , L3Category
                , FYear
                , FQuarter
                , IsTarget
                , IsQuota
                , IsActuals
                , Currency
                , TotalSum
                , TotalSumNdp
                , ContractualSumUSDNet
                , ContractualSumUSDNdp
                , TotalSumLC
                , TotalSumNdpLC
                , ContractualSumUSDNetLC
                , ContractualSumUSDNdpLC
                , ContractualUnits
                , ContractualUnitsNdp
                , TotalUnits
                , TotalUnitsNdp
                , Sob
                , IsCollapsed
                , Comment
                , TableFrom
                , IsNoPlan
                , IsNoPlanContractual
                , NetNdp
                , Modified
                , IsRollUp
                , GlobalCategory)
                select isnull(fi.PartnerID, fisob.PartnerID)
                     , isnull(fi.Offering, fisob.Offering)
                     , 'jbp-print'
                     , isnull(fi.Category, fisob.Category)
                     , isnull(fi.SubCategory, fisob.SubCategory)
                     , isnull(fi.L3Category, fisob.L3Category)
                     , isnull(fi.FYear, fisob.FYear)
                     , isnull(fi.FQuarter, fisob.FQuarter)
                     , isnull(fi.IsTarget, fisob.IsTarget)
                     , 0
                     , isnull(fi.IsActual, fisob.IsActual)
                     , 'USD'
                     , fi.TotalSum
                     , fi.TotalSumNdp
                     , 0
                     , 0
                     , fi.TotalSumLC
                     , fi.TotalSumNdpLC
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , fisob.Sob
                     , 0
                     , null
                     , 'AIPC'
                     , 0
                     , 0
                     , 'Ndp'
                     , isnull(fi.Modified, fisob.Modified)
                     , iif(isnull(fi.IsActual, fisob.IsActual) = 1, 0, 1)
                     , isnull(fi.GlobalCategory, fisob.GlobalCategory)
                from cte_filtered as fi
                         full join cte_filtered_sob as fisob on fisob.Category = fi.Category
                    and fisob.SubCategory = fi.SubCategory
                    and fisob.L3Category = fi.L3Category
                    and fisob.GlobalCategory = fi.GlobalCategory
                    and fisob.FYear = fi.FYear
                    and fisob.FQuarter = fi.FQuarter
                    and fisob.IsTarget = fi.IsTarget
                    and fisob.IsActual = fi.IsActual
            end;
        else
            begin
                insert into #Sales
                ( PartnerId
                , ProgramTypes
                , BusinessUnit
                , Category
                , SubCategory
                , L3Category
                , FYear
                , FQuarter
                , IsTarget
                , IsQuota
                , IsActuals
                , Currency
                , TotalSum
                , TotalSumNdp
                , ContractualSumUSDNet
                , ContractualSumUSDNdp
                , TotalSumLC
                , TotalSumNdpLC
                , ContractualSumUSDNetLC
                , ContractualSumUSDNdpLC
                , ContractualUnits
                , ContractualUnitsNdp
                , TotalUnits
                , TotalUnitsNdp
                , Sob
                , IsCollapsed
                , Comment
                , TableFrom
                , IsNoPlan
                , IsNoPlanContractual
                , NetNdp
                , Modified
                , IsRollUp
                , GlobalCategory)
                select fy.PartnerID
                     , fy.Offering
                     , 'jbp-print'
                     , fy.Category
                     , fy.SubCategory
                     , fy.L3Category
                     , fy.FYear
                     , fy.FQuarter
                     , fy.IsTarget
                     , fy.IsQuota
                     , fy.IsActuals
                     , 'USD'
                     , fy.TotalSumNet
                     , fy.TotalSumNdp
                     , fy.ContractualSumUSDNet
                     , fy.ContractualSumUSDNdp
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , 0
                     , fy.Sob
                     , fy.IsCollapsed
                     , null
                     , iif(fy.PartnerID is null, 'generated', 'store')
                     , 0
                     , 0
                     , 'Ndp'
                     , getdate()
                     , fy.IsRollup
                     , GlobalCategory
                from dbo.JBPFinancialAndSoBStoreGlobalPartnerPivot as fy
                where fy.PartnerID = @PartnerId
                  and fy.FYear >= @FYearFrom
                  and fy.FYear <= @FYear + 2
                  and (fy.Offering = @ProgramTypes or @ProgramTypes is null)
                  and (fy.Category = @Category or @Category is null)
                  and (fy.L3Category = @L3Category or @L3Category is null);
            end;

        insert into #Sales
        ( PartnerId
        , ProgramTypes
        , BusinessUnit
        , Category
        , SubCategory
        , L3Category
        , FYear
        , FQuarter
        , IsTarget
        , IsQuota
        , IsActuals
        , Currency
        , TotalUnits
        , TotalUnitsNdp
        , IsCollapsed
        , TableFrom
        , NetNdp
        , Modified
        , IsRollUp
        , GlobalCategory)
        select @PartnerId
             , fr.ProgramType
             , 'jbp-print'
             , sl.Category
             , sl.SubCategory
             , sl.L3Category
             , dt.FYear
             , vl.FQuarter
             , vl.IsTarger
             , 0
             , vl.IsActuals
             , 'USD'
             , sum(vl.Units)
             , sum(vl.Units)
             , 1
             , 'mps'
             , 'Ndp'
             , getdate()
             , 1
             , fr.GlobalCategory
        from dbo.FORM_DATA_TABLE_1380 as pt
                 join dbo.FORM_DATA_TABLE_1434 as sl on sl.CountryCode = pt.Country
                 join dbo.FORM_DATA_TABLE_1798 as dt on pt.PartnerId = dt.PartnerID
                 left join dbo.FORM_DATA_TABLE_951 as sl2 on sl2.Section = 'jbp-mps'
            and sl2.FYear = @FYear
                 outer apply (values (dt.ActualUnitsQ1, 1, 1, 0)
                                   , (dt.ActualUnitsQ2, 2, 1, 0)
                                   , (dt.ActualUnitsQ3, 3, 1, 0)
                                   , (dt.ActualUnitsQ4, 4, 1, 0)
                                   -- , ( dt.ActualUnitsFY, 5, 1, 0 )
                                   , (dt.TargetUnitsQ1, 1, 0, 1)
                                   , (dt.TargetUnitsQ2, 2, 0, 1)
                                   , (dt.TargetUnitsQ3, 3, 0, 1)
                                   , (dt.TargetUnitsQ4, 4, 0, 1)
            --  , ( dt.TargetUnitsFY, 5, 0, 1 )
        ) as vl (Units, FQuarter, IsActuals, IsTarger)
                 cross apply (select distinct ct.ProgramType
                                            , ct.Category as GlobalCategory
                              from dbo.FORM_DATA_TABLE_951 as ct
                              where ct.FYear = @FYear --vl.FYear
                                and ct.Section in ('jbp-mps')) as fr
        where dt.FYear >= @FYearFrom
          and dt.FYear <= @FYear + 2
          and pt.GlobalPartnerId = @PartnerId
        group by sl.Category
               , sl.SubCategory
               , sl.L3Category
               , dt.FYear
               , vl.FQuarter
               , vl.IsTarger
               , vl.IsActuals
               , fr.ProgramType
               , fr.GlobalCategory;
        insert into #Sales
        ( PartnerId
        , ProgramTypes
        , BusinessUnit
        , Category
        , SubCategory
        , L3Category
        , FYear
        , FQuarter
        , IsTarget
        , IsQuota
        , IsActuals
        , IsRollUp
        , IsCollapsed
        , Sob
        , Currency
        , TotalSumNdp
        , TotalSum
        , ContractualSumUSDNdp
        , ContractualSumUSDNet
        , TotalSumNdpLC
        , TotalSumLC
        , ContractualSumUSDNdpLC
        , ContractualSumUSDNetLC
        , TotalUnits
        , TotalUnitsNdp
        , ContractualUnits
        , ContractualUnitsNdp
        , TableFrom
        , GlobalCategory)
        select d.PartnerId
             , d.ProgramTypes
             , d.BusinessUnit
             , d.Category
             , d.SubCategory                          as SubCategory
             , 'jbp-overall'                          as L3Categpry
             , d.FYear
             , d.FQuarter
             , d.IsTarget
             , d.IsQuota
             , d.IsActuals
             , d.IsRollUp
             , 0
             , 0                                      as Sob
             , 'USD'                                  as Currency
             , sum(isnull(TotalSumNdp, 0))            as TotalSumNdp
             , sum(isnull(TotalSum, 0))               as TotalSum
             , sum(isnull(ContractualSumUSDNdp, 0))   as ContractualSumUSDNdp
             , sum(isnull(ContractualSumUSDNet, 0))   as ContractualSumUSDNet
             , sum(isnull(TotalSumNdpLC, 0))          as TotalSumNdpLC
             , sum(isnull(TotalSumLC, 0))             as TotalSumLC
             , sum(isnull(ContractualSumUSDNdpLC, 0)) as ContractualSumUSDNdpLC
             , sum(isnull(ContractualSumUSDNetLC, 0)) as ContractualSumUSDNetLC
             , sum(isnull(TotalUnits, 0))             as TotalUnits
             , sum(isnull(TotalUnitsNdp, 0))          as TotalUnitsNdp
             , sum(isnull(ContractualUnits, 0))       as ContractualUnits
             , sum(isnull(ContractualUnitsNdp, 0))    as ContractualUnitsNdp
             , concat(max(d.TableFrom), 'overall1')
             , GlobalCategory
        from #Sales as d
        where d.L3Category not in ('jbp-overall', '')
          and not exists (select 0
                          from #Sales as sl2
                          where sl2.Category = d.Category
                            and sl2.SubCategory = sl2.SubCategory
                            and sl2.L3Category = 'jbp-overall'
                            and sl2.FYear = d.FYear
                            and sl2.FQuarter = d.FQuarter
                            and sl2.IsTarget = d.IsTarget
                            and sl2.IsActuals = d.IsActuals
                            and sl2.ProgramTypes = d.ProgramTypes
                            and sl2.PartnerId = d.PartnerId
                            and sl2.IsRollUp = d.IsRollUp
                            and sl2.GlobalCategory = d.GlobalCategory)
        group by d.PartnerId
               , d.ProgramTypes
               , d.BusinessUnit
               , d.Category
               , d.SubCategory
               , d.FYear
               , d.FQuarter
               , d.IsTarget
               , d.IsQuota
               , d.IsActuals
               , d.IsRollUp
               , d.GlobalCategory;

        insert into #Sales
        ( PartnerId
        , ProgramTypes
        , BusinessUnit
        , Category
        , SubCategory
        , L3Category
        , FYear
        , FQuarter
        , IsTarget
        , IsQuota
        , IsActuals
        , IsRollUp
        , IsCollapsed
        , Sob
        , Currency
        , TotalSumNdp
        , TotalSum
        , ContractualSumUSDNdp
        , ContractualSumUSDNet
        , TotalSumNdpLC
        , TotalSumLC
        , ContractualSumUSDNdpLC
        , ContractualSumUSDNetLC
        , TotalUnits
        , TotalUnitsNdp
        , ContractualUnits
        , ContractualUnitsNdp
        , TableFrom
        , GlobalCategory)
        select d.PartnerId
             , d.ProgramTypes
             , d.BusinessUnit
             , d.Category
             , 'jbp-overall'                          as SubCategory
             , ''                                     as L3Categpry
             , d.FYear
             , d.FQuarter
             , d.IsTarget
             , d.IsQuota
             , d.IsActuals
             , d.IsRollUp
             , 0
             , 0                                      as Sob
             , 'USD'                                  as Currency
             , sum(isnull(TotalSumNdp, 0))            as TotalSumNdp
             , sum(isnull(TotalSum, 0))               as TotalSum
             , sum(isnull(ContractualSumUSDNdp, 0))   as ContractualSumUSDNdp
             , sum(isnull(ContractualSumUSDNet, 0))   as ContractualSumUSDNet
             , sum(isnull(TotalSumNdpLC, 0))          as TotalSumNdpLC
             , sum(isnull(TotalSumLC, 0))             as TotalSumLC
             , sum(isnull(ContractualSumUSDNdpLC, 0)) as ContractualSumUSDNdpLC
             , sum(isnull(ContractualSumUSDNetLC, 0)) as ContractualSumUSDNetLC
             , sum(isnull(TotalUnits, 0))             as TotalUnits
             , sum(isnull(TotalUnitsNdp, 0))          as TotalUnitsNdp
             , sum(isnull(ContractualUnits, 0))       as ContractualUnits
             , sum(isnull(ContractualUnitsNdp, 0))    as ContractualUnitsNdp
             , concat(max(d.TableFrom), 'overall12')
             , GlobalCategory
        from #Sales as d
        where d.SubCategory <> ''
          and d.L3Category in ('', 'jbp-overall')
          and not exists (select 0
                          from #Sales as sl2
                          where sl2.Category = d.Category
                            and sl2.SubCategory = 'jbp-overall'
                            and sl2.FYear = d.FYear
                            and sl2.FQuarter = d.FQuarter
                            and sl2.IsTarget = d.IsTarget
                            and sl2.IsActuals = d.IsActuals
                            and sl2.ProgramTypes = d.ProgramTypes
                            and sl2.PartnerId = d.PartnerId
                            and sl2.IsRollUp = d.IsRollUp
                            and sl2.GlobalCategory = d.GlobalCategory)
        group by d.PartnerId
               , d.ProgramTypes
               , d.BusinessUnit
               , d.Category
               , d.FYear
               , d.FQuarter
               , d.IsTarget
               , d.IsQuota
               , d.IsActuals
               , d.IsRollUp
               , GlobalCategory;

        insert into #Sales
        ( PartnerId
        , ProgramTypes
        , BusinessUnit
        , Category
        , SubCategory
        , L3Category
        , FYear
        , FQuarter
        , IsTarget
        , IsQuota
        , IsActuals
        , Currency
        , TotalSum
        , TotalSumNdp
        , ContractualSumUSDNet
        , ContractualSumUSDNdp
        , TotalSumLC
        , TotalSumNdpLC
        , ContractualSumUSDNetLC
        , ContractualSumUSDNdpLC
        , ContractualUnits
        , ContractualUnitsNdp
        , TotalUnits
        , TotalUnitsNdp
        , Sob
        , IsCollapsed
        , Comment
        , TableFrom
        , IsNoPlan
        , IsNoPlanContractual
        , NetNdp
        , Modified
        , GlobalCategory)
        select @PartnerId
             , fr.ProgramType
             , 'jbp-print'
             , sl.Category
             , sl.SubCategory
             , sl.L3Category
             , @FYear
             , vl.FQuarter
             , 1
             , 0
             , 0
             , 'USD'
             , 0
             , 0
             , 0
             , 0
             , 0
             , 0
             , 0
             , 0
             , 0
             , 0
             , 0
             , 0
             , 0
             , 0
             , null
             , 'generated 0'
             , 0
             , 0
             , 'Ndp'
             , getdate()
             , fr.GlobalCategory
        from dbo.FORM_DATA_TABLE_1434 as sl
                 outer apply (values (1), (2), (3), (4), (5)) as vl (FQuarter)
                 cross apply (select distinct ct.ProgramType
                                            , ct.Category as GlobalCategory
                              from dbo.FORM_DATA_TABLE_951 as ct
                              where ct.FYear = @FYear --vl.FYear
                                and ct.Section in ('jbp-planning', 'jbp-mps', 'jbp-aipc')
                              union all
                              select distinct ProgramType
                                            , 'jbp-total' as GlobalCategory
                              from dbo.FORM_DATA_TABLE_951 as ct
                              where ct.FYear = @FYear
                                and ct.Section in ('jbp-planning', 'jbp-mps')) as fr
        where sl.L3Category in ('', 'jbp-overall')
          and not exists (select 0
                          from #Sales as sl2
                          where sl2.Category = sl.Category
                            and sl2.SubCategory = sl.SubCategory
                            and sl2.L3Category = sl.L3Category
                            and sl2.FYear = @FYear
                            and sl2.FQuarter = vl.FQuarter
                            and sl2.IsTarget = 1
                            and sl2.IsRollUp = 0)
          and exists (select 0
                      from string_split(sl.CountryCode, ',') as cr
                               join dbo.FORM_DATA_TABLE_1380 as dt on dt.Country = cr.value
                          and dt.GlobalPartnerId = @PartnerId);

        with GroupedSum
                 as (select d.PartnerId
                          , d.ProgramTypes
                          , d.BusinessUnit
                          , d.Category
                          , d.SubCategory                             as SubCategory
                          , 'jbp-overall'                             as L3Category
                          , d.FYear
                          , d.FQuarter
                          , d.IsTarget
                          , d.IsQuota
                          , d.IsActuals
                          , d.IsRollUp
                          , 0                                         as Sob
                          , 'USD'                                     as Currency
                          , sum(isnull(sm.TotalSumNdp, 0))            as TotalSumNdp
                          , sum(isnull(sm.TotalSum, 0))               as TotalSum
                          , sum(isnull(sm.ContractualSumUSDNet, 0))   as ContractualSumUSDNet
                          , sum(isnull(sm.ContractualSumUSDNdp, 0))   as ContractualSumUSDNdp
                          , sum(isnull(sm.TotalSumNdpLC, 0))          as TotalSumNdpLC
                          , sum(isnull(sm.TotalSumLC, 0))             as TotalSumLC
                          , sum(isnull(sm.ContractualSumUSDNetLC, 0)) as ContractualSumUSDNetLC
                          , sum(isnull(sm.ContractualSumUSDNdpLC, 0)) as ContractualSumUSDNdpLC
                          , sum(isnull(sm.TotalUnits, 0))             as TotalUnits
                          , sum(isnull(sm.TotalUnitsNdp, 0))          as TotalUnitsNdp
                          , sum(isnull(sm.ContractualUnits, 0))       as ContractualUnits
                          , sum(isnull(sm.ContractualUnitsNdp, 0))    as ContractualUnitsNdp
                          , GlobalCategory
                     from #Sales as d
                              outer apply (select TotalSumNdp
                                                , TotalSum
                                                , ContractualSumUSDNet
                                                , ContractualSumUSDNdp
                                                , TotalSumNdpLC
                                                , TotalSumLC
                                                , ContractualSumUSDNetLC
                                                , ContractualSumUSDNdpLC
                                                , TotalUnits
                                                , TotalUnitsNdp
                                                , ContractualUnits
                                                , ContractualUnitsNdp
                                           where d.L3Category not in ('', 'jbp-overall')) as sm
                     group by d.PartnerId
                            , d.ProgramTypes
                            , d.BusinessUnit
                            , d.Category
                            , d.SubCategory
                            , d.FYear
                            , d.FQuarter
                            , d.IsTarget
                            , d.IsQuota
                            , d.IsActuals
                            , d.IsRollUp
                            , GlobalCategory)
        update
            sl
        set sl.TotalSum               = isnull(nullif(sl.TotalSum, 0), sl2.TotalSum)
          , sl.TotalSumNdp            = isnull(nullif(sl.TotalSumNdp, 0), sl2.TotalSumNdp)
          , sl.ContractualSumUSDNet   = isnull(nullif(sl.ContractualSumUSDNet, 0), sl2.ContractualSumUSDNet)
          , sl.ContractualSumUSDNdp   = isnull(nullif(sl.ContractualSumUSDNdp, 0), sl2.ContractualSumUSDNdp)
          , sl.TotalSumLC             = isnull(nullif(sl.TotalSumLC, 0), sl2.TotalSumLC)
          , sl.TotalSumNdpLC          = isnull(nullif(sl.TotalSumNdpLC, 0), sl2.TotalSumNdpLC)
          , sl.ContractualSumUSDNetLC = isnull(nullif(sl.ContractualSumUSDNetLC, 0), sl2.ContractualSumUSDNetLC)
          , sl.ContractualSumUSDNdpLC = isnull(nullif(sl.ContractualSumUSDNdpLC, 0), sl2.ContractualSumUSDNdpLC)
          , sl.TotalUnits             = isnull(nullif(sl.TotalUnits, 0), sl2.TotalUnits)
          , sl.TotalUnitsNdp          = isnull(nullif(sl.TotalUnitsNdp, 0), sl2.TotalUnitsNdp)
          , sl.ContractualUnits       = isnull(nullif(sl.ContractualUnits, 0), sl2.ContractualUnits)
          , sl.ContractualUnitsNdp    = isnull(nullif(sl.ContractualUnitsNdp, 0), sl2.ContractualUnitsNdp)
          , sl.TableFrom              = concat(sl.TableFrom, ' overallL32')
        from #Sales as sl
                 join GroupedSum as sl2 on sl2.Category = sl.Category
            and sl2.SubCategory = sl.SubCategory
            and sl2.L3Category = sl.L3Category
            and sl2.FYear = sl.FYear
            and sl2.FQuarter = sl.FQuarter
            and sl2.IsTarget = sl.IsTarget
            and sl2.IsActuals = sl.IsActuals
            and sl2.ProgramTypes = sl.ProgramTypes
            and sl2.PartnerId = sl.PartnerId
            and sl2.IsRollUp = sl.IsRollUp
            and sl2.GlobalCategory = sl.GlobalCategory
        where sl.L3Category = 'jbp-overall';

        with GroupedSum
                 as (select d.PartnerId
                          , d.ProgramTypes
                          , d.BusinessUnit
                          , d.Category
                          , 'jbp-overall'                             as SubCategory
                          , d.FYear
                          , d.FQuarter
                          , d.IsTarget
                          , d.IsQuota
                          , d.IsActuals
                          , d.IsRollUp
                          , 0                                         as Sob
                          , 'USD'                                     as Currency
                          , sum(isnull(sm.TotalSumNdp, 0))            as TotalSumNdp
                          , sum(isnull(sm.TotalSum, 0))               as TotalSum
                          , sum(isnull(sm.ContractualSumUSDNet, 0))   as ContractualSumUSDNet
                          , sum(isnull(sm.ContractualSumUSDNdp, 0))   as ContractualSumUSDNdp
                          , sum(isnull(sm.TotalSumNdpLC, 0))          as TotalSumNdpLC
                          , sum(isnull(sm.TotalSumLC, 0))             as TotalSumLC
                          , sum(isnull(sm.ContractualSumUSDNetLC, 0)) as ContractualSumUSDNetLC
                          , sum(isnull(sm.ContractualSumUSDNdpLC, 0)) as ContractualSumUSDNdpLC
                          , sum(isnull(sm.TotalUnits, 0))             as TotalUnits
                          , sum(isnull(sm.TotalUnitsNdp, 0))          as TotalUnitsNdp
                          , sum(isnull(sm.ContractualUnits, 0))       as ContractualUnits
                          , sum(isnull(sm.ContractualUnitsNdp, 0))    as ContractualUnitsNdp
                          , GlobalCategory
                     from #Sales as d
                              outer apply (select TotalSumNdp
                                                , TotalSum
                                                , ContractualSumUSDNet
                                                , ContractualSumUSDNdp
                                                , TotalSumNdpLC
                                                , TotalSumLC
                                                , ContractualSumUSDNetLC
                                                , ContractualSumUSDNdpLC
                                                , TotalUnits
                                                , TotalUnitsNdp
                                                , ContractualUnits
                                                , ContractualUnitsNdp
                                           where d.SubCategory not in ('', 'jbp-overall')
                                             and d.L3Category in ('', 'jbp-overall')) as sm
                     group by d.PartnerId
                            , d.ProgramTypes
                            , d.BusinessUnit
                            , d.Category
                            , d.FYear
                            , d.FQuarter
                            , d.IsTarget
                            , d.IsQuota
                            , d.IsActuals
                            , d.IsRollUp
                            , d.GlobalCategory)
        update
            sl
        set sl.TotalSum               = isnull(nullif(sl.TotalSum, 0), sl2.TotalSum)
          , sl.TotalSumNdp            = isnull(nullif(sl.TotalSumNdp, 0), sl2.TotalSumNdp)
          , sl.ContractualSumUSDNet   = isnull(nullif(sl.ContractualSumUSDNet, 0), sl2.ContractualSumUSDNet)
          , sl.ContractualSumUSDNdp   = isnull(nullif(sl.ContractualSumUSDNdp, 0), sl2.ContractualSumUSDNdp)
          , sl.TotalSumLC             = isnull(nullif(sl.TotalSumLC, 0), sl2.TotalSumLC)
          , sl.TotalSumNdpLC          = isnull(nullif(sl.TotalSumNdpLC, 0), sl2.TotalSumNdpLC)
          , sl.ContractualSumUSDNetLC = isnull(nullif(sl.ContractualSumUSDNetLC, 0), sl2.ContractualSumUSDNetLC)
          , sl.ContractualSumUSDNdpLC = isnull(nullif(sl.ContractualSumUSDNdpLC, 0), sl2.ContractualSumUSDNdpLC)
          , sl.TotalUnits             = isnull(nullif(sl.TotalUnits, 0), sl2.TotalUnits)
          , sl.TotalUnitsNdp          = isnull(nullif(sl.TotalUnitsNdp, 0), sl2.TotalUnitsNdp)
          , sl.ContractualUnits       = isnull(nullif(sl.ContractualUnits, 0), sl2.ContractualUnits)
          , sl.ContractualUnitsNdp    = isnull(nullif(sl.ContractualUnitsNdp, 0), sl2.ContractualUnitsNdp)
          , sl.TableFrom              = concat(sl.TableFrom, ' overall2')
        from #Sales as sl
                 join GroupedSum as sl2 on sl2.Category = sl.Category
            and sl2.SubCategory = sl.SubCategory
            and sl2.FYear = sl.FYear
            and sl2.FQuarter = sl.FQuarter
            and sl2.IsTarget = sl.IsTarget
            and sl2.IsActuals = sl.IsActuals
            and sl2.ProgramTypes = sl.ProgramTypes
            and sl2.PartnerId = sl.PartnerId
            and sl2.IsRollUp = sl.IsRollUp
            and sl2.GlobalCategory = sl.GlobalCategory
        where sl.SubCategory = 'jbp-overall';

        insert into #Sales
        ( PartnerId
        , ProgramTypes
        , BusinessUnit
        , Category
        , SubCategory
        , L3Category
        , FYear
        , FQuarter
        , IsTarget
        , IsQuota
        , IsActuals
        , Currency
        , TotalSum
        , TotalSumNdp
        , ContractualSumUSDNet
        , ContractualSumUSDNdp
        , TotalSumLC
        , TotalSumNdpLC
        , ContractualSumUSDNetLC
        , ContractualSumUSDNdpLC
        , ContractualUnits
        , ContractualUnitsNdp
        , TotalUnits
        , TotalUnitsNdp
        , Sob
        , IsCollapsed
        , Comment
        , TableFrom
        , IsNoPlan
        , IsNoPlanContractual
        , NetNdp
        , Modified
        , IsTotal
        , IsRollUp
        , GlobalCategory)
        select PartnerId
             , ProgramTypes
             , BusinessUnit
             , ProgramTypeKey
             , 'jbp-overall'
             , ''
             , FYear
             , FQuarter
             , IsTarget
             , IsQuota
             , IsActuals
             , 'USD'
             , sum(TotalSum)               as TotalSum
             , sum(TotalSumNdp)            as TotalSumNdp
             , sum(ContractualSumUSDNet)   as ContractualSumUSDNet
             , sum(ContractualSumUSDNdp)   as ContractualSumUSDNdp
             , sum(TotalSumLC)             as TotalSumLC
             , sum(TotalSumNdpLC)          as TotalSumNdpLC
             , sum(ContractualSumUSDNetLC) as ContractualSumUSDNetLC
             , sum(ContractualSumUSDNdpLC) as ContractualSumUSDNdpLC
             , sum(ContractualUnits)       as ContractualUnits
             , sum(ContractualUnitsNdp)    as ContractualUnitsNdp
             , sum(TotalUnits)             as TotalUnits
             , sum(TotalUnitsNdp)          as TotalUnitsNdp
             , round(
                isnull(sum(iif(IsSoBTotalCalc = 1 and Sob > 0, isnull(TotalSumNdp, TotalSum), 0)), null) * 1.0
                    / sum(iif(IsSoBTotalCalc = 1 and Sob > 0, isnull(TotalSumNdp, TotalSum) / (nullif(sl.Sob, 0) / 100),
                              null)) * 100
            , 1
               )                           as Sob
             , 1
             , null
             , ' total'
             , 0
             , 0
             , 'Ndp'                       as NetNdp
             , getdate()
             , 1
             , IsRollUp
             , sl.GlobalCategory
        from #Sales as sl
                 outer apply (select top 1 dt.IsSoBTotalCalc
                              from dbo.FORM_DATA_TABLE_951 as dt
                              where dt.Category = sl.Category
                                and dt.SubCategory = 'jbp-overall'
                                and dt.ProgramType = sl.ProgramTypes
                                and (dt.FYear = @FYear or (@FYear < 2023 and dt.FYear = 2023))
                                and dt.IsSoBTotalCalc = 1) as tc
                 outer apply (select top 1 dt.TranslationKey as ProgramTypeKey
                              from dbo.JBPOfferingsList as dt
                              where dt.Offering = sl.ProgramTypes
                              order by FYear desc) as pt
        where sl.SubCategory in ('jbp-overall', '')
        --and sl.GlobalCategory <> 'jbp-pc-aipc'
        group by sl.PartnerId
               , sl.ProgramTypes
               , pt.ProgramTypeKey
               , sl.BusinessUnit
               , sl.FYear
               , sl.FQuarter
               , sl.IsTarget
               , sl.IsQuota
               , sl.IsActuals
               , sl.GlobalCategory
               , sl.IsRollUp;

        drop table if exists #ForResult;

        select distinct d.PartnerId
                      , d.FYear
                      , d.ProgramTypes
                      , d.BusinessUnit
                      , d.Category
                      , d.SubCategory
                      , d.L3Category
                      , d.FQuarter
                      , d.IsTarget
                      , d.IsQuota
                      , isnull(d.IsActuals, 0)                        as IsActuals
                      , isnull(round(d.TotalSum, 0), 0)               as SellThruSumUSDNet
                      , isnull(round(d.TotalSumNdp, 0), 0)            as SellThruSumUSDNdp
                      , isnull(round(d.TotalSumLC, 0), 0)             as SellThruSumLCNet
                      , isnull(round(d.TotalSumNdpLC, 0), 0)          as SellThruSumLCNdp
                      , isnull(d.TotalUnits, 0)                       as SellThruUnits
                      , isnull(d.TotalUnitsNdp, 0)                    as SellThruUnitsNdp
                      , isnull(round(d.ContractualSumUSDNet, 0), 0)   as ContractualSumUSDNet
                      , isnull(d.ContractualUnits, 0)                 as ContractualUnits
                      , isnull(round(d.ContractualSumUSDNdp, 0), 0)   as ContractualSumUSDNdp
                      , isnull(d.ContractualUnitsNdp, 0)              as ContractualUnitsNdp
                      , isnull(round(d.ContractualSumUSDNetLC, 0), 0) as ContractualSumLCNet
                      , isnull(round(d.ContractualSumUSDNdpLC, 0), 0) as ContractualSumLCNdp
                      , isnull(round(d.Sob, 1), 0)                    as SoB
                      , but.Translation                               as BusinessUnitTranslation
                      , d.Category                                    as CategoryTranslation
                      , d.SubCategory                                 as SubCategoryTranslation
                      , d.IsCollapsed                                 as IsCollapsed
                      , d.Comment
                      , isnull(d.IsNoPlan, 0)                         as IsNoPlan
                      , isnull(d.IsNoPlanContractual, 0)              as IsNoPlanContractual
                      , d.TableFrom
                      , 'USD'                                         as Currency
                      , @NetNdp                                       as NetNdp
                      , d.IsRollUp
                      , d.GlobalCategory
                      , d.IsTotal
        into #ForResult
        from #Sales as d
                 outer apply dbo.udfJBPTranslationWithDict(d.BusinessUnit, 1443, 1) as but
                 outer apply dbo.udfJBPTranslationWithDict(d.Category, 1443, 1) as ct
                 outer apply dbo.udfJBPTranslationWithDict(d.SubCategory, 1443, 1) as sct
        where (
                  @Type is null
                      or (@Type = 1 and d.IsActuals = 1)
                      or (@Type = 2 and d.IsTarget = 1)
                  );

        select *
        from #ForResult as d
        order by d.IsRollUp
               , d.PartnerId
               , d.FYear
               , d.ProgramTypes
               , d.BusinessUnit
               , d.IsActuals
               , d.IsTarget
               , d.IsQuota
               , d.Category
               , d.SubCategory
               , d.L3Category
               , d.FQuarter;

        set @total = @@rowcount;
    end try
    begin catch
        if @@trancount > 0
            rollback;

        declare @ErrorMessage varchar(max) = error_message();

        exec dbo.spJBPProcedureExecuteLogAdd
             @ProcId = @@procid
            , @Params = @LogParams
            , @PartnerID = @PartnerId
            , @ErrorMessage = @ErrorMessage;

        throw;
    end catch;
end;
go

