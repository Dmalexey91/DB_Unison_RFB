CREATE view dbo.JBPFinancialAndSoBGlobalPartnerStorePartnersCalc_25
as
with cte_JBPFYearView
    as (select FYear
        from (values (2023), (2024), (2025), (2026), (2027)) as vl (FYear))
   , ByCategory
    as (select gp.GlobalPartnerId                                                  as PartnerID
             , vl.FYear
             , dt.Category
             , dt.SubCategory
             , dt.L3Category
             , fr.ProgramType                                                      as Offering
             , fr.GlobalCategory
             , isnull(jp.IsCollapsed, 1)                                           as IsCollapsed
             , isnull(jp.IsNoPlan, 0)                                              as IsNoPlan
             , isnull(jp.IsNoPlanContractual, 0)                                   as IsNoPlanContractual
             , jp.PlansCY
             , jp.PlansCYQ1
             , jp.PlansCYQ2
             , jp.PlansCYQ3
             , jp.PlansCYQ4
             , jp.ContractualPlansCY
             , jp.ContractualPlansCYQ1
             , jp.ContractualPlansCYQ2
             , jp.ContractualPlansCYQ3
             , jp.ContractualPlansCYQ4
             , pt.ActualsCY                                                        as ActualsCY
             , pt.ActualsCYQ1                                                      as ActualsCYQ1
             , pt.ActualsCYQ2                                                      as ActualsCYQ2
             , pt.ActualsCYQ3                                                      as ActualsCYQ3
             , pt.ActualsCYQ4                                                      as ActualsCYQ4
             , pt.ContractualActualsCY                                             as ContractualActualsCY
             , pt.ContractualActualsCYQ1                                           as ContractualActualsCYQ1
             , pt.ContractualActualsCYQ2                                           as ContractualActualsCYQ2
             , pt.ContractualActualsCYQ3                                           as ContractualActualsCYQ3
             , pt.ContractualActualsCYQ4                                           as ContractualActualsCYQ4
             , pt.ActualsCY                                                        as PartnersActualsCY
             , pt.ActualsCYQ1                                                      as PartnersActualsCYQ1
             , pt.ActualsCYQ2                                                      as PartnersActualsCYQ2
             , pt.ActualsCYQ3                                                      as PartnersActualsCYQ3
             , pt.ActualsCYQ4                                                      as PartnersActualsCYQ4
             , pt.ContractualActualsCY                                             as PartnersContractualActualsCY
             , pt.ContractualActualsCYQ1                                           as PartnersContractualActualsCYQ1
             , pt.ContractualActualsCYQ2                                           as PartnersContractualActualsCYQ2
             , pt.ContractualActualsCYQ3                                           as PartnersContractualActualsCYQ3
             , pt.ContractualActualsCYQ4                                           as PartnersContractualActualsCYQ4
             , pt.PlansCY                                                          as PartnersPlansCY
             , pt.PlansCYQ1                                                        as PartnersPlansCYQ1
             , pt.PlansCYQ2                                                        as PartnersPlansCYQ2
             , pt.PlansCYQ3                                                        as PartnersPlansCYQ3
             , pt.PlansCYQ4                                                        as PartnersPlansCYQ4
             , pt.ContractualPlansCY                                               as PartnersContractualPlansCY
             , pt.ContractualPlansCYQ1                                             as PartnersContractualPlansCYQ1
             , pt.ContractualPlansCYQ2                                             as PartnersContractualPlansCYQ2
             , pt.ContractualPlansCYQ3                                             as PartnersContractualPlansCYQ3
             , pt.ContractualPlansCYQ4                                             as PartnersContractualPlansCYQ4
             , jp.PlansCYNet
             , jp.PlansCYQ1Net
             , jp.PlansCYQ2Net
             , jp.PlansCYQ3Net
             , jp.PlansCYQ4Net
             , jp.ContractualPlansCYNet
             , jp.ContractualPlansCYQ1Net
             , jp.ContractualPlansCYQ2Net
             , jp.ContractualPlansCYQ3Net
             , jp.ContractualPlansCYQ4Net
             , pt.ActualsCYNet                                                     as ActualsCYNet
             , pt.ActualsCYQ1Net                                                   as ActualsCYQ1Net
             , pt.ActualsCYQ2Net                                                   as ActualsCYQ2Net
             , pt.ActualsCYQ3Net                                                   as ActualsCYQ3Net
             , pt.ActualsCYQ4Net                                                   as ActualsCYQ4Net
             , pt.ContractualActualsCYNet                                          as ContractualActualsCYNet
             , pt.ContractualActualsCYQ1Net                                        as ContractualActualsCYQ1Net
             , pt.ContractualActualsCYQ2Net                                        as ContractualActualsCYQ2Net
             , pt.ContractualActualsCYQ3Net                                        as ContractualActualsCYQ3Net
             , pt.ContractualActualsCYQ4Net                                        as ContractualActualsCYQ4Net
             , pt.ActualsCYNet                                                     as PartnersActualsCYNet
             , pt.ActualsCYQ1Net                                                   as PartnersActualsCYQ1Net
             , pt.ActualsCYQ2Net                                                   as PartnersActualsCYQ2Net
             , pt.ActualsCYQ3Net                                                   as PartnersActualsCYQ3Net
             , pt.ActualsCYQ4Net                                                   as PartnersActualsCYQ4Net
             , pt.ContractualActualsCYNet                                          as PartnersContractualActualsCYNet
             , pt.ContractualActualsCYQ1Net                                        as PartnersContractualActualsCYQ1Net
             , pt.ContractualActualsCYQ2Net                                        as PartnersContractualActualsCYQ2Net
             , pt.ContractualActualsCYQ3Net                                        as PartnersContractualActualsCYQ3Net
             , pt.ContractualActualsCYQ4Net                                        as PartnersContractualActualsCYQ4Net
             , pt.PlansCYNet                                                       as PartnersPlansCYNet
             , pt.PlansCYQ1Net                                                     as PartnersPlansCYQ1Net
             , pt.PlansCYQ2Net                                                     as PartnersPlansCYQ2Net
             , pt.PlansCYQ3Net                                                     as PartnersPlansCYQ3Net
             , pt.PlansCYQ4Net                                                     as PartnersPlansCYQ4Net
             , pt.ContractualPlansCYNet                                            as PartnersContractualPlansCYNet
             , pt.ContractualPlansCYQ1Net                                          as PartnersContractualPlansCYQ1Net
             , pt.ContractualPlansCYQ2Net                                          as PartnersContractualPlansCYQ2Net
             , pt.ContractualPlansCYQ3Net                                          as PartnersContractualPlansCYQ3Net
             , pt.ContractualPlansCYQ4Net                                          as PartnersContractualPlansCYQ4Net
             , jp.QuotaCY
             , jp.QuotaCYQ1
             , jp.QuotaCYQ2
             , jp.QuotaCYQ3
             , jp.QuotaCYQ4
             , jp.ContractualQuotaCY
             , jp.ContractualQuotaCYQ1
             , jp.ContractualQuotaCYQ2
             , jp.ContractualQuotaCYQ3
             , jp.ContractualQuotaCYQ4
             , jp.PartnersQuotaCY
             , jp.PartnersQuotaCYQ1
             , jp.PartnersQuotaCYQ2
             , jp.PartnersQuotaCYQ3
             , jp.PartnersQuotaCYQ4
             , jp.ContractualPartnersQuotaCY
             , jp.ContractualPartnersQuotaCYQ1
             , jp.ContractualPartnersQuotaCYQ2
             , jp.ContractualPartnersQuotaCYQ3
             , jp.ContractualPartnersQuotaCYQ4
             , jp.SobPlanCY                                                        as SobPlansCY
             , jp.SobPlanCYQ1                                                      as SobPlansCYQ1
             , jp.SobPlanCYQ2                                                      as SobPlansCYQ2
             , jp.SobPlanCYQ3                                                      as SobPlansCYQ3
             , jp.SobPlanCYQ4                                                      as SobPlansCYQ4
             , jp.SobActualCY                                                      as SobActualsCY
             , jp.SobActualCYQ1                                                    as SobActualsCYQ1
             , jp.SobActualCYQ2                                                    as SobActualsCYQ2
             , jp.SobActualCYQ3                                                    as SobActualsCYQ3
             , jp.SobActualCYQ4                                                    as SobActualsCYQ4
             , (pt.SobSumActualsCY / nullif(pt.SobSumTotalActualsCY, 0)) * 100     as PartnersSobActualsCY
             , (pt.SobSumActualsCYQ1 / nullif(pt.SobSumTotalActualsCYQ1, 0)) * 100 as PartnersSobActualsCYQ1
             , (pt.SobSumActualsCYQ2 / nullif(pt.SobSumTotalActualsCYQ2, 0)) * 100 as PartnersSobActualsCYQ2
             , (pt.SobSumActualsCYQ3 / nullif(pt.SobSumTotalActualsCYQ3, 0)) * 100 as PartnersSobActualsCYQ3
             , (pt.SobSumActualsCYQ4 / nullif(pt.SobSumTotalActualsCYQ4, 0)) * 100 as PartnersSobActualsCYQ4
             , (pt.SobSumPlansCY / nullif(pt.SobSumTotalPlansCY, 0)) * 100         as PartnersSobPlansCY
             , (pt.SobSumPlansCYQ1 / nullif(pt.SobSumTotalPlansCYQ1, 0)) * 100     as PartnersSobPlansCYQ1
             , (pt.SobSumPlansCYQ2 / nullif(pt.SobSumTotalPlansCYQ2, 0)) * 100     as PartnersSobPlansCYQ2
             , (pt.SobSumPlansCYQ3 / nullif(pt.SobSumTotalPlansCYQ3, 0)) * 100     as PartnersSobPlansCYQ3
             , (pt.SobSumPlansCYQ4 / nullif(pt.SobSumTotalPlansCYQ4, 0)) * 100     as PartnersSobPlansCYQ4
             , pt.SobSumActualsCY
             , pt.SobSumActualsCYQ1
             , pt.SobSumActualsCYQ2
             , pt.SobSumActualsCYQ3
             , pt.SobSumActualsCYQ4
             , pt.SobSumPlansCY
             , pt.SobSumPlansCYQ1
             , pt.SobSumPlansCYQ2
             , pt.SobSumPlansCYQ3
             , pt.SobSumPlansCYQ4
             , pt.SobSumTotalActualsCY
             , pt.SobSumTotalActualsCYQ1
             , pt.SobSumTotalActualsCYQ2
             , pt.SobSumTotalActualsCYQ3
             , pt.SobSumTotalActualsCYQ4
             , pt.SobSumTotalPlansCY
             , pt.SobSumTotalPlansCYQ1
             , pt.SobSumTotalPlansCYQ2
             , pt.SobSumTotalPlansCYQ3
             , pt.SobSumTotalPlansCYQ4
        from dbo.FORM_DATA_TABLE_1379 as gp
                 cross apply dbo.FORM_DATA_TABLE_1434 as dt
                 cross apply cte_JBPFYearView as vl
                 outer apply (select distinct ProgramType
                                            , ct.Category as GlobalCategory
                              from dbo.FORM_DATA_TABLE_951 as ct
                              where ct.FYear = 2025
                                and (ct.Category <> 'jbp-pc-poly' or vl.FYear > 2024)
                                and ct.Section = 'jbp-planning') as fr
                 outer apply (select sum(js.ActualsCY)                                 as ActualsCY
                                   , sum(js.ActualsCYQ1)                               as ActualsCYQ1
                                   , sum(js.ActualsCYQ2)                               as ActualsCYQ2
                                   , sum(js.ActualsCYQ3)                               as ActualsCYQ3
                                   , sum(js.ActualsCYQ4)                               as ActualsCYQ4
                                   , sum(js.ContractualActualsCY)                      as ContractualActualsCY
                                   , sum(js.ContractualActualsCYQ1)                    as ContractualActualsCYQ1
                                   , sum(js.ContractualActualsCYQ2)                    as ContractualActualsCYQ2
                                   , sum(js.ContractualActualsCYQ3)                    as ContractualActualsCYQ3
                                   , sum(js.ContractualActualsCYQ4)                    as ContractualActualsCYQ4
                                   , sum(js.PlansCY)                                   as PlansCY
                                   , sum(js.PlansCYQ1)                                 as PlansCYQ1
                                   , sum(js.PlansCYQ2)                                 as PlansCYQ2
                                   , sum(js.PlansCYQ3)                                 as PlansCYQ3
                                   , sum(js.PlansCYQ4)                                 as PlansCYQ4
                                   , sum(js.ContractualPlansCY)                        as ContractualPlansCY
                                   , sum(js.ContractualPlansCYQ1)                      as ContractualPlansCYQ1
                                   , sum(js.ContractualPlansCYQ2)                      as ContractualPlansCYQ2
                                   , sum(js.ContractualPlansCYQ3)                      as ContractualPlansCYQ3
                                   , sum(js.ContractualPlansCYQ4)                      as ContractualPlansCYQ4
                                   , sum(js.ActualsCYNet)                              as ActualsCYNet
                                   , sum(js.ActualsCYQ1Net)                            as ActualsCYQ1Net
                                   , sum(js.ActualsCYQ2Net)                            as ActualsCYQ2Net
                                   , sum(js.ActualsCYQ3Net)                            as ActualsCYQ3Net
                                   , sum(js.ActualsCYQ4Net)                            as ActualsCYQ4Net
                                   , sum(js.ContractualActualsCYNet)                   as ContractualActualsCYNet
                                   , sum(js.ContractualActualsCYQ1Net)                 as ContractualActualsCYQ1Net
                                   , sum(js.ContractualActualsCYQ2Net)                 as ContractualActualsCYQ2Net
                                   , sum(js.ContractualActualsCYQ3Net)                 as ContractualActualsCYQ3Net
                                   , sum(js.ContractualActualsCYQ4Net)                 as ContractualActualsCYQ4Net
                                   , sum(js.PlansCYNet)                                as PlansCYNet
                                   , sum(js.PlansCYQ1Net)                              as PlansCYQ1Net
                                   , sum(js.PlansCYQ2Net)                              as PlansCYQ2Net
                                   , sum(js.PlansCYQ3Net)                              as PlansCYQ3Net
                                   , sum(js.PlansCYQ4Net)                              as PlansCYQ4Net
                                   , sum(js.ContractualPlansCYNet)                     as ContractualPlansCYNet
                                   , sum(js.ContractualPlansCYQ1Net)                   as ContractualPlansCYQ1Net
                                   , sum(js.ContractualPlansCYQ2Net)                   as ContractualPlansCYQ2Net
                                   , sum(js.ContractualPlansCYQ3Net)                   as ContractualPlansCYQ3Net
                                   , sum(js.ContractualPlansCYQ4Net)                   as ContractualPlansCYQ4Net
                                   , max(js.PartnerID)                                 as PartnerID
                                   , sum(isnull(js.ActualsCY, js.ActualsCYNet) /
                                         (nullif(js.SobActualCY, 0) / 100))            as SobSumTotalActualsCY
                                   , sum(isnull(js.ActualsCYQ1, js.ActualsCYQ1Net) /
                                         (nullif(js.SobActualCYQ1, 0) / 100))          as SobSumTotalActualsCYQ1
                                   , sum(isnull(js.ActualsCYQ2, js.ActualsCYQ2Net) /
                                         (nullif(js.SobActualCYQ2, 0) / 100))          as SobSumTotalActualsCYQ2
                                   , sum(isnull(js.ActualsCYQ3, js.ActualsCYQ3Net) /
                                         (nullif(js.SobActualCYQ3, 0) / 100))          as SobSumTotalActualsCYQ3
                                   , sum(isnull(js.ActualsCYQ4, js.ActualsCYQ4Net) /
                                         (nullif(js.SobActualCYQ4, 0) / 100))          as SobSumTotalActualsCYQ4
                                   , sum(isnull(js.PlansCY, js.PlansCYNet) /
                                         (nullif(js.SobPlanCY, 0) / 100))              as SobSumTotalPlansCY
                                   , sum(isnull(js.PlansCYQ1, js.PlansCYQ1Net) /
                                         (nullif(js.SobPlanCYQ1, 0) / 100))            as SobSumTotalPlansCYQ1
                                   , sum(isnull(js.PlansCYQ2, js.PlansCYQ2Net) /
                                         (nullif(js.SobPlanCYQ2, 0) / 100))            as SobSumTotalPlansCYQ2
                                   , sum(isnull(js.PlansCYQ3, js.PlansCYQ3Net) /
                                         (nullif(js.SobPlanCYQ3, 0) / 100))            as SobSumTotalPlansCYQ3
                                   , sum(isnull(js.PlansCYQ4, js.PlansCYQ4Net) /
                                         (nullif(js.SobPlanCYQ4, 0) / 100))            as SobSumTotalPlansCYQ4
                                   , sum(iif(js.SobActualCY > 0, js.ActualsCY, 0))     as SobSumActualsCY
                                   , sum(iif(js.SobActualCYQ1 > 0, js.ActualsCYQ1, 0)) as SobSumActualsCYQ1
                                   , sum(iif(js.SobActualCYQ2 > 0, js.ActualsCYQ2, 0)) as SobSumActualsCYQ2
                                   , sum(iif(js.SobActualCYQ3 > 0, js.ActualsCYQ3, 0)) as SobSumActualsCYQ3
                                   , sum(iif(js.SobActualCYQ4 > 0, js.ActualsCYQ4, 0)) as SobSumActualsCYQ4
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCY, 0))         as SobSumPlansCY
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCYQ1, 0))       as SobSumPlansCYQ1
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCYQ2, 0))       as SobSumPlansCYQ2
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCYQ3, 0))       as SobSumPlansCYQ3
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCYQ4, 0))       as SobSumPlansCYQ4
                              from (select sum(js.ActualsCY)                                             as ActualsCY
                                         , sum(js.ActualsCYQ1)                                           as ActualsCYQ1
                                         , sum(js.ActualsCYQ2)                                           as ActualsCYQ2
                                         , sum(js.ActualsCYQ3)                                           as ActualsCYQ3
                                         , sum(js.ActualsCYQ4)                                           as ActualsCYQ4
                                         , sum(js.ContractualActualsCY)                                  as ContractualActualsCY
                                         , sum(js.ContractualActualsCYQ1)                                as ContractualActualsCYQ1
                                         , sum(js.ContractualActualsCYQ2)                                as ContractualActualsCYQ2
                                         , sum(js.ContractualActualsCYQ3)                                as ContractualActualsCYQ3
                                         , sum(js.ContractualActualsCYQ4)                                as ContractualActualsCYQ4
                                         , sum(js.PlansCY)                                               as PlansCY
                                         , sum(js.PlansCYQ1)                                             as PlansCYQ1
                                         , sum(js.PlansCYQ2)                                             as PlansCYQ2
                                         , sum(js.PlansCYQ3)                                             as PlansCYQ3
                                         , sum(js.PlansCYQ4)                                             as PlansCYQ4
                                         , sum(js.ContractualPlansCY)                                    as ContractualPlansCY
                                         , sum(js.ContractualPlansCYQ1)                                  as ContractualPlansCYQ1
                                         , sum(js.ContractualPlansCYQ2)                                  as ContractualPlansCYQ2
                                         , sum(js.ContractualPlansCYQ3)                                  as ContractualPlansCYQ3
                                         , sum(js.ContractualPlansCYQ4)                                  as ContractualPlansCYQ4
                                         , sum(js.ActualsCYNet)                                          as ActualsCYNet
                                         , sum(js.ActualsCYQ1Net)                                        as ActualsCYQ1Net
                                         , sum(js.ActualsCYQ2Net)                                        as ActualsCYQ2Net
                                         , sum(js.ActualsCYQ3Net)                                        as ActualsCYQ3Net
                                         , sum(js.ActualsCYQ4Net)                                        as ActualsCYQ4Net
                                         , sum(js.ContractualActualsCYNet)                               as ContractualActualsCYNet
                                         , sum(js.ContractualActualsCYQ1Net)                             as ContractualActualsCYQ1Net
                                         , sum(js.ContractualActualsCYQ2Net)                             as ContractualActualsCYQ2Net
                                         , sum(js.ContractualActualsCYQ3Net)                             as ContractualActualsCYQ3Net
                                         , sum(js.ContractualActualsCYQ4Net)                             as ContractualActualsCYQ4Net
                                         , sum(js.PlansCYNet)                                            as PlansCYNet
                                         , sum(js.PlansCYQ1Net)                                          as PlansCYQ1Net
                                         , sum(js.PlansCYQ2Net)                                          as PlansCYQ2Net
                                         , sum(js.PlansCYQ3Net)                                          as PlansCYQ3Net
                                         , sum(js.PlansCYQ4Net)                                          as PlansCYQ4Net
                                         , sum(js.ContractualPlansCYNet)                                 as ContractualPlansCYNet
                                         , sum(js.ContractualPlansCYQ1Net)                               as ContractualPlansCYQ1Net
                                         , sum(js.ContractualPlansCYQ2Net)                               as ContractualPlansCYQ2Net
                                         , sum(js.ContractualPlansCYQ3Net)                               as ContractualPlansCYQ3Net
                                         , sum(js.ContractualPlansCYQ4Net)                               as ContractualPlansCYQ4Net
                                         , max(pr.PartnerId)                                             as PartnerID
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobActualCY, 0))   as SobActualCY
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobActualCYQ1, 0)) as SobActualCYQ1
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobActualCYQ2, 0)) as SobActualCYQ2
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobActualCYQ3, 0)) as SobActualCYQ3
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobActualCYQ4, 0)) as SobActualCYQ4
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobPlanCY, 0))     as SobPlanCY
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobPlanCYQ1, 0))   as SobPlanCYQ1
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobPlanCYQ2, 0))   as SobPlanCYQ2
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobPlanCYQ3, 0))   as SobPlanCYQ3
                                         , max(iif(js.SubCategory = 'jbp-overall', js.SobPlanCYQ4, 0))   as SobPlanCYQ4
                                    from string_split(dt.CountryCode, ',') as cr
                                             join dbo.FORM_DATA_TABLE_1380 as pr
                                                  on pr.GlobalPartnerId = gp.GlobalPartnerId
                                                      and pr.Country = cr.value
                                             outer apply (select *
                                                          from (select js.PartnerID
                                                                     , js.Offering
                                                                     , js.Category
                                                                     , js.SubCategory
                                                                     , js.FYear
                                                                     , js.ActualsCY
                                                                     , js.ActualsCYQ1
                                                                     , js.ActualsCYQ2
                                                                     , js.ActualsCYQ3
                                                                     , js.ActualsCYQ4
                                                                     , js.PlansCY
                                                                     , js.PlansCYQ1
                                                                     , js.PlansCYQ2
                                                                     , js.PlansCYQ3
                                                                     , js.PlansCYQ4
                                                                     , js.SobPlanCY
                                                                     , js.SobPlanCYQ1
                                                                     , js.SobPlanCYQ2
                                                                     , js.SobPlanCYQ3
                                                                     , js.SobPlanCYQ4
                                                                     , js.SobActualCY
                                                                     , js.SobActualCYQ1
                                                                     , js.SobActualCYQ2
                                                                     , js.SobActualCYQ3
                                                                     , js.SobActualCYQ4
                                                                     , js.ContractualActualsCY
                                                                     , js.ContractualActualsCYQ1
                                                                     , js.ContractualActualsCYQ2
                                                                     , js.ContractualActualsCYQ3
                                                                     , js.ContractualActualsCYQ4
                                                                     , js.ContractualPlansCY
                                                                     , js.ContractualPlansCYQ1
                                                                     , js.ContractualPlansCYQ2
                                                                     , js.ContractualPlansCYQ3
                                                                     , js.ContractualPlansCYQ4
                                                                     , js.ActualsCYNet
                                                                     , js.ActualsCYQ1Net
                                                                     , js.ActualsCYQ2Net
                                                                     , js.ActualsCYQ3Net
                                                                     , js.ActualsCYQ4Net
                                                                     , js.ContractualActualsCYNet
                                                                     , js.ContractualActualsCYQ1Net
                                                                     , js.ContractualActualsCYQ2Net
                                                                     , js.ContractualActualsCYQ3Net
                                                                     , js.ContractualActualsCYQ4Net
                                                                     , js.PlansCYNet
                                                                     , js.PlansCYQ1Net
                                                                     , js.PlansCYQ2Net
                                                                     , js.PlansCYQ3Net
                                                                     , js.PlansCYQ4Net
                                                                     , js.ContractualPlansCYNet
                                                                     , js.ContractualPlansCYQ1Net
                                                                     , js.ContractualPlansCYQ2Net
                                                                     , js.ContractualPlansCYQ3Net
                                                                     , js.ContractualPlansCYQ4Net
                                                                from dbo.JBPFinancialAndSoBStore as js
                                                                where js.FYear = vl.FYear
                                                                  and js.FYear = 2025
                                                                union all
                                                                select js.PartnerID
                                                                     , js.Offering
                                                                     , js.Category
                                                                     , js.SubCategory
                                                                     , 2024 as FYear
                                                                     , js.ActualsPY
                                                                     , js.ActualsPYQ1
                                                                     , js.ActualsPYQ2
                                                                     , js.ActualsPYQ3
                                                                     , js.ActualsPYQ4
                                                                     , js.PlansPY
                                                                     , js.PlansPYQ1
                                                                     , js.PlansPYQ2
                                                                     , js.PlansPYQ3
                                                                     , js.PlansPYQ4
                                                                     , js.SobPlanPY
                                                                     , js.SobPlanPYQ1
                                                                     , js.SobPlanPYQ2
                                                                     , js.SobPlanPYQ3
                                                                     , js.SobPlanPYQ4
                                                                     , js.SobActualPY
                                                                     , js.SobActualPYQ1
                                                                     , js.SobActualPYQ2
                                                                     , js.SobActualPYQ3
                                                                     , js.SobActualPYQ4
                                                                     , js.ContractualActualsPY
                                                                     , js.ContractualActualsPYQ1
                                                                     , js.ContractualActualsPYQ2
                                                                     , js.ContractualActualsPYQ3
                                                                     , js.ContractualActualsPYQ4
                                                                     , js.ContractualPlansPY
                                                                     , js.ContractualPlansPYQ1
                                                                     , js.ContractualPlansPYQ2
                                                                     , js.ContractualPlansPYQ3
                                                                     , js.ContractualPlansPYQ4
                                                                     , js.ActualsPYNet
                                                                     , js.ActualsPYQ1Net
                                                                     , js.ActualsPYQ2Net
                                                                     , js.ActualsPYQ3Net
                                                                     , js.ActualsPYQ4Net
                                                                     , js.ContractualActualsPYNet
                                                                     , js.ContractualActualsPYQ1Net
                                                                     , js.ContractualActualsPYQ2Net
                                                                     , js.ContractualActualsPYQ3Net
                                                                     , js.ContractualActualsPYQ4Net
                                                                     , js.PlansPYNet
                                                                     , js.PlansPYQ1Net
                                                                     , js.PlansPYQ2Net
                                                                     , js.PlansPYQ3Net
                                                                     , js.PlansPYQ4Net
                                                                     , js.ContractualPlansPYNet
                                                                     , js.ContractualPlansPYQ1Net
                                                                     , js.ContractualPlansPYQ2Net
                                                                     , js.ContractualPlansPYQ3Net
                                                                     , js.ContractualPlansPYQ4Net
                                                                from dbo.JBPFinancialAndSoBStore as js
                                                                where js.FYear = 2025
                                                                  and vl.FYear = 2024
                                                                union all
                                                                select js.PartnerID
                                                                     , js.Offering
                                                                     , js.Category
                                                                     , js.SubCategory
                                                                     , 2023 as FYear
                                                                     , js.ActualsPY
                                                                     , js.ActualsPYQ1
                                                                     , js.ActualsPYQ2
                                                                     , js.ActualsPYQ3
                                                                     , js.ActualsPYQ4
                                                                     , js.PlansPY
                                                                     , js.PlansPYQ1
                                                                     , js.PlansPYQ2
                                                                     , js.PlansPYQ3
                                                                     , js.PlansPYQ4
                                                                     , js.SobPlanPY
                                                                     , js.SobPlanPYQ1
                                                                     , js.SobPlanPYQ2
                                                                     , js.SobPlanPYQ3
                                                                     , js.SobPlanPYQ4
                                                                     , js.SobActualPY
                                                                     , js.SobActualPYQ1
                                                                     , js.SobActualPYQ2
                                                                     , js.SobActualPYQ3
                                                                     , js.SobActualPYQ4
                                                                     , js.ContractualActualsPY
                                                                     , js.ContractualActualsPYQ1
                                                                     , js.ContractualActualsPYQ2
                                                                     , js.ContractualActualsPYQ3
                                                                     , js.ContractualActualsPYQ4
                                                                     , js.ContractualPlansPY
                                                                     , js.ContractualPlansPYQ1
                                                                     , js.ContractualPlansPYQ2
                                                                     , js.ContractualPlansPYQ3
                                                                     , js.ContractualPlansPYQ4
                                                                     , js.ActualsPYNet
                                                                     , js.ActualsPYQ1Net
                                                                     , js.ActualsPYQ2Net
                                                                     , js.ActualsPYQ3Net
                                                                     , js.ActualsPYQ4Net
                                                                     , js.ContractualActualsPYNet
                                                                     , js.ContractualActualsPYQ1Net
                                                                     , js.ContractualActualsPYQ2Net
                                                                     , js.ContractualActualsPYQ3Net
                                                                     , js.ContractualActualsPYQ4Net
                                                                     , js.PlansPYNet
                                                                     , js.PlansPYQ1Net
                                                                     , js.PlansPYQ2Net
                                                                     , js.PlansPYQ3Net
                                                                     , js.PlansPYQ4Net
                                                                     , js.ContractualPlansPYNet
                                                                     , js.ContractualPlansPYQ1Net
                                                                     , js.ContractualPlansPYQ2Net
                                                                     , js.ContractualPlansPYQ3Net
                                                                     , js.ContractualPlansPYQ4Net
                                                                from dbo.JBPFinancialAndSoBStore as js
                                                                where js.FYear = 2024
                                                                  and vl.FYear = 2023) as js
                                                                   cross apply (select *
                                                                                from (select fr.GlobalCategory as CategoryFrom
                                                                                           , fr.GlobalCategory as CategoryTo
                                                                                           , js.SubCategory    as SubCategoryFrom
                                                                                           , js.SubCategory    as SubCategoryTo
                                                                                      where js.FYear >= 2024
                                                                                      union all
                                                                                      select distinct CategoryFrom
                                                                                                    , CategoryTo
                                                                                                    , SubCategoryFrom
                                                                                                    , SubCategoryTo
                                                                                      from dbo.FORM_DATA_TABLE_1438
                                                                                      where CategoryTo = fr.GlobalCategory
                                                                                        and MappingType = 'Sob24to25'
                                                                                        and js.FYear = 2023) as cv) as cv
                                                          where js.PartnerID = pr.PartnerId
                                                            and js.FYear = vl.FYear
                                                            and js.Offering = fr.ProgramType
                                                            and js.Category = cv.CategoryFrom
                                                            and js.SubCategory = cv.SubCategoryFrom
                                                            and (js.SubCategory <> 'jbp-pc-commercial-poly' or js.FYear > 2024)) as js
                                    group by js.PartnerID
                                           , js.CategoryTo) as js) as pt
                 left join dbo.JBPFinancialAndSoBGlobalPartnerStore as jp on jp.PartnerID = gp.GlobalPartnerId
            and jp.Category = dt.Category
            and jp.SubCategory = dt.SubCategory
            and jp.L3Category = dt.L3Category
            and jp.FYear = vl.FYear
            and jp.Offering = fr.ProgramType
            and jp.GlobalCategory = fr.GlobalCategory
        where pt.PartnerID is not null
        union all
        select gp.GlobalPartnerId                                                  as PartnerID
             , vl.FYear
             , dt.Category
             , dt.SubCategory
             , dt.L3Category
             , fr.ProgramType                                                      as Offering
             , fr.GlobalCategory
             , isnull(jp.IsCollapsed, 1)                                           as IsCollapsed
             , isnull(jp.IsNoPlan, 0)                                              as IsNoPlan
             , isnull(jp.IsNoPlanContractual, 0)                                   as IsNoPlanContractual
             , jp.PlansCY
             , jp.PlansCYQ1
             , jp.PlansCYQ2
             , jp.PlansCYQ3
             , jp.PlansCYQ4
             , jp.ContractualPlansCY
             , jp.ContractualPlansCYQ1
             , jp.ContractualPlansCYQ2
             , jp.ContractualPlansCYQ3
             , jp.ContractualPlansCYQ4
             , pt.ActualsCY                                                        as ActualsCY
             , pt.ActualsCYQ1                                                      as ActualsCYQ1
             , pt.ActualsCYQ2                                                      as ActualsCYQ2
             , pt.ActualsCYQ3                                                      as ActualsCYQ3
             , pt.ActualsCYQ4                                                      as ActualsCYQ4
             , pt.ContractualActualsCY                                             as ContractualActualsCY
             , pt.ContractualActualsCYQ1                                           as ContractualActualsCYQ1
             , pt.ContractualActualsCYQ2                                           as ContractualActualsCYQ2
             , pt.ContractualActualsCYQ3                                           as ContractualActualsCYQ3
             , pt.ContractualActualsCYQ4                                           as ContractualActualsCYQ4
             , pt.ActualsCY                                                        as PartnersActualsCY
             , pt.ActualsCYQ1                                                      as PartnersActualsCYQ1
             , pt.ActualsCYQ2                                                      as PartnersActualsCYQ2
             , pt.ActualsCYQ3                                                      as PartnersActualsCYQ3
             , pt.ActualsCYQ4                                                      as PartnersActualsCYQ4
             , pt.ContractualActualsCY                                             as PartnersContractualActualsCY
             , pt.ContractualActualsCYQ1                                           as PartnersContractualActualsCYQ1
             , pt.ContractualActualsCYQ2                                           as PartnersContractualActualsCYQ2
             , pt.ContractualActualsCYQ3                                           as PartnersContractualActualsCYQ3
             , pt.ContractualActualsCYQ4                                           as PartnersContractualActualsCYQ4
             , pt.PlansCY                                                          as PartnersPlansCY
             , pt.PlansCYQ1                                                        as PartnersPlansCYQ1
             , pt.PlansCYQ2                                                        as PartnersPlansCYQ2
             , pt.PlansCYQ3                                                        as PartnersPlansCYQ3
             , pt.PlansCYQ4                                                        as PartnersPlansCYQ4
             , pt.ContractualPlansCY                                               as PartnersContractualPlansCY
             , pt.ContractualPlansCYQ1                                             as PartnersContractualPlansCYQ1
             , pt.ContractualPlansCYQ2                                             as PartnersContractualPlansCYQ2
             , pt.ContractualPlansCYQ3                                             as PartnersContractualPlansCYQ3
             , pt.ContractualPlansCYQ4                                             as PartnersContractualPlansCYQ4
             , jp.PlansCYNet
             , jp.PlansCYQ1Net
             , jp.PlansCYQ2Net
             , jp.PlansCYQ3Net
             , jp.PlansCYQ4Net
             , jp.ContractualPlansCYNet
             , jp.ContractualPlansCYQ1Net
             , jp.ContractualPlansCYQ2Net
             , jp.ContractualPlansCYQ3Net
             , jp.ContractualPlansCYQ4Net
             , pt.ActualsCYNet                                                     as ActualsCYNet
             , pt.ActualsCYQ1Net                                                   as ActualsCYQ1Net
             , pt.ActualsCYQ2Net                                                   as ActualsCYQ2Net
             , pt.ActualsCYQ3Net                                                   as ActualsCYQ3Net
             , pt.ActualsCYQ4Net                                                   as ActualsCYQ4Net
             , pt.ContractualActualsCYNet                                          as ContractualActualsCYNet
             , pt.ContractualActualsCYQ1Net                                        as ContractualActualsCYQ1Net
             , pt.ContractualActualsCYQ2Net                                        as ContractualActualsCYQ2Net
             , pt.ContractualActualsCYQ3Net                                        as ContractualActualsCYQ3Net
             , pt.ContractualActualsCYQ4Net                                        as ContractualActualsCYQ4Net
             , pt.ActualsCYNet                                                     as PartnersActualsCYNet
             , pt.ActualsCYQ1Net                                                   as PartnersActualsCYQ1Net
             , pt.ActualsCYQ2Net                                                   as PartnersActualsCYQ2Net
             , pt.ActualsCYQ3Net                                                   as PartnersActualsCYQ3Net
             , pt.ActualsCYQ4Net                                                   as PartnersActualsCYQ4Net
             , pt.ContractualActualsCYNet                                          as PartnersContractualActualsCYNet
             , pt.ContractualActualsCYQ1Net                                        as PartnersContractualActualsCYQ1Net
             , pt.ContractualActualsCYQ2Net                                        as PartnersContractualActualsCYQ2Net
             , pt.ContractualActualsCYQ3Net                                        as PartnersContractualActualsCYQ3Net
             , pt.ContractualActualsCYQ4Net                                        as PartnersContractualActualsCYQ4Net
             , pt.PlansCYNet                                                       as PartnersPlansCYNet
             , pt.PlansCYQ1Net                                                     as PartnersPlansCYQ1Net
             , pt.PlansCYQ2Net                                                     as PartnersPlansCYQ2Net
             , pt.PlansCYQ3Net                                                     as PartnersPlansCYQ3Net
             , pt.PlansCYQ4Net                                                     as PartnersPlansCYQ4Net
             , pt.ContractualPlansCYNet                                            as PartnersContractualPlansCYNet
             , pt.ContractualPlansCYQ1Net                                          as PartnersContractualPlansCYQ1Net
             , pt.ContractualPlansCYQ2Net                                          as PartnersContractualPlansCYQ2Net
             , pt.ContractualPlansCYQ3Net                                          as PartnersContractualPlansCYQ3Net
             , pt.ContractualPlansCYQ4Net                                          as PartnersContractualPlansCYQ4Net
             , jp.QuotaCY
             , jp.QuotaCYQ1
             , jp.QuotaCYQ2
             , jp.QuotaCYQ3
             , jp.QuotaCYQ4
             , jp.ContractualQuotaCY
             , jp.ContractualQuotaCYQ1
             , jp.ContractualQuotaCYQ2
             , jp.ContractualQuotaCYQ3
             , jp.ContractualQuotaCYQ4
             , jp.PartnersQuotaCY
             , jp.PartnersQuotaCYQ1
             , jp.PartnersQuotaCYQ2
             , jp.PartnersQuotaCYQ3
             , jp.PartnersQuotaCYQ4
             , jp.ContractualPartnersQuotaCY
             , jp.ContractualPartnersQuotaCYQ1
             , jp.ContractualPartnersQuotaCYQ2
             , jp.ContractualPartnersQuotaCYQ3
             , jp.ContractualPartnersQuotaCYQ4
             , jp.SobPlanCY                                                        as SobPlansCY
             , jp.SobPlanCYQ1                                                      as SobPlansCYQ1
             , jp.SobPlanCYQ2                                                      as SobPlansCYQ2
             , jp.SobPlanCYQ3                                                      as SobPlansCYQ3
             , jp.SobPlanCYQ4                                                      as SobPlansCYQ4
             , jp.SobActualCY                                                      as SobActualsCY
             , jp.SobActualCYQ1                                                    as SobActualsCYQ1
             , jp.SobActualCYQ2                                                    as SobActualsCYQ2
             , jp.SobActualCYQ3                                                    as SobActualsCYQ3
             , jp.SobActualCYQ4                                                    as SobActualsCYQ4
             , (pt.SobSumActualsCY / nullif(pt.SobSumTotalActualsCY, 0)) * 100     as PartnersSobActualsCY
             , (pt.SobSumActualsCYQ1 / nullif(pt.SobSumTotalActualsCYQ1, 0)) * 100 as PartnersSobActualsCYQ1
             , (pt.SobSumActualsCYQ2 / nullif(pt.SobSumTotalActualsCYQ2, 0)) * 100 as PartnersSobActualsCYQ2
             , (pt.SobSumActualsCYQ3 / nullif(pt.SobSumTotalActualsCYQ3, 0)) * 100 as PartnersSobActualsCYQ3
             , (pt.SobSumActualsCYQ4 / nullif(pt.SobSumTotalActualsCYQ4, 0)) * 100 as PartnersSobActualsCYQ4
             , (pt.SobSumPlansCY / nullif(pt.SobSumTotalPlansCY, 0)) * 100         as PartnersSobPlansCY
             , (pt.SobSumPlansCYQ1 / nullif(pt.SobSumTotalPlansCYQ1, 0)) * 100     as PartnersSobPlansCYQ1
             , (pt.SobSumPlansCYQ2 / nullif(pt.SobSumTotalPlansCYQ2, 0)) * 100     as PartnersSobPlansCYQ2
             , (pt.SobSumPlansCYQ3 / nullif(pt.SobSumTotalPlansCYQ3, 0)) * 100     as PartnersSobPlansCYQ3
             , (pt.SobSumPlansCYQ4 / nullif(pt.SobSumTotalPlansCYQ4, 0)) * 100     as PartnersSobPlansCYQ4
             , pt.SobSumActualsCY
             , pt.SobSumActualsCYQ1
             , pt.SobSumActualsCYQ2
             , pt.SobSumActualsCYQ3
             , pt.SobSumActualsCYQ4
             , pt.SobSumPlansCY
             , pt.SobSumPlansCYQ1
             , pt.SobSumPlansCYQ2
             , pt.SobSumPlansCYQ3
             , pt.SobSumPlansCYQ4
             , pt.SobSumTotalActualsCY
             , pt.SobSumTotalActualsCYQ1
             , pt.SobSumTotalActualsCYQ2
             , pt.SobSumTotalActualsCYQ3
             , pt.SobSumTotalActualsCYQ4
             , pt.SobSumTotalPlansCY
             , pt.SobSumTotalPlansCYQ1
             , pt.SobSumTotalPlansCYQ2
             , pt.SobSumTotalPlansCYQ3
             , pt.SobSumTotalPlansCYQ4
        from dbo.FORM_DATA_TABLE_1379 as gp
                 cross apply dbo.FORM_DATA_TABLE_1434 as dt
                 join cte_JBPFYearView as vl on vl.FYear = 2024
                 outer apply (select ProgramType
                                   , ct.Category as GlobalCategory
                              from dbo.FORM_DATA_TABLE_951 as ct
                              where ct.FYear = 2025
                                and ct.Category = 'jbp-pc-poly'
                                and ct.SubCategory in ('jbp-overall', '')
                                and ct.Section = 'jbp-planning') as fr
                 outer apply (select sum(js.ActualsCY)                                 as ActualsCY
                                   , sum(js.ActualsCYQ1)                               as ActualsCYQ1
                                   , sum(js.ActualsCYQ2)                               as ActualsCYQ2
                                   , sum(js.ActualsCYQ3)                               as ActualsCYQ3
                                   , sum(js.ActualsCYQ4)                               as ActualsCYQ4
                                   , sum(js.ContractualActualsCY)                      as ContractualActualsCY
                                   , sum(js.ContractualActualsCYQ1)                    as ContractualActualsCYQ1
                                   , sum(js.ContractualActualsCYQ2)                    as ContractualActualsCYQ2
                                   , sum(js.ContractualActualsCYQ3)                    as ContractualActualsCYQ3
                                   , sum(js.ContractualActualsCYQ4)                    as ContractualActualsCYQ4
                                   , sum(js.PlansCY)                                   as PlansCY
                                   , sum(js.PlansCYQ1)                                 as PlansCYQ1
                                   , sum(js.PlansCYQ2)                                 as PlansCYQ2
                                   , sum(js.PlansCYQ3)                                 as PlansCYQ3
                                   , sum(js.PlansCYQ4)                                 as PlansCYQ4
                                   , sum(js.ContractualPlansCY)                        as ContractualPlansCY
                                   , sum(js.ContractualPlansCYQ1)                      as ContractualPlansCYQ1
                                   , sum(js.ContractualPlansCYQ2)                      as ContractualPlansCYQ2
                                   , sum(js.ContractualPlansCYQ3)                      as ContractualPlansCYQ3
                                   , sum(js.ContractualPlansCYQ4)                      as ContractualPlansCYQ4
                                   , sum(js.ActualsCYNet)                              as ActualsCYNet
                                   , sum(js.ActualsCYQ1Net)                            as ActualsCYQ1Net
                                   , sum(js.ActualsCYQ2Net)                            as ActualsCYQ2Net
                                   , sum(js.ActualsCYQ3Net)                            as ActualsCYQ3Net
                                   , sum(js.ActualsCYQ4Net)                            as ActualsCYQ4Net
                                   , sum(js.ContractualActualsCYNet)                   as ContractualActualsCYNet
                                   , sum(js.ContractualActualsCYQ1Net)                 as ContractualActualsCYQ1Net
                                   , sum(js.ContractualActualsCYQ2Net)                 as ContractualActualsCYQ2Net
                                   , sum(js.ContractualActualsCYQ3Net)                 as ContractualActualsCYQ3Net
                                   , sum(js.ContractualActualsCYQ4Net)                 as ContractualActualsCYQ4Net
                                   , sum(js.PlansCYNet)                                as PlansCYNet
                                   , sum(js.PlansCYQ1Net)                              as PlansCYQ1Net
                                   , sum(js.PlansCYQ2Net)                              as PlansCYQ2Net
                                   , sum(js.PlansCYQ3Net)                              as PlansCYQ3Net
                                   , sum(js.PlansCYQ4Net)                              as PlansCYQ4Net
                                   , sum(js.ContractualPlansCYNet)                     as ContractualPlansCYNet
                                   , sum(js.ContractualPlansCYQ1Net)                   as ContractualPlansCYQ1Net
                                   , sum(js.ContractualPlansCYQ2Net)                   as ContractualPlansCYQ2Net
                                   , sum(js.ContractualPlansCYQ3Net)                   as ContractualPlansCYQ3Net
                                   , sum(js.ContractualPlansCYQ4Net)                   as ContractualPlansCYQ4Net
                                   , max(js.PartnerID)                                 as PartnerID
                                   , sum(isnull(js.ActualsCY, js.ActualsCYNet) /
                                         (nullif(js.SobActualCY, 0) / 100))            as SobSumTotalActualsCY
                                   , sum(isnull(js.ActualsCYQ1, js.ActualsCYQ1Net) /
                                         (nullif(js.SobActualCYQ1, 0) / 100))          as SobSumTotalActualsCYQ1
                                   , sum(isnull(js.ActualsCYQ2, js.ActualsCYQ2Net) /
                                         (nullif(js.SobActualCYQ2, 0) / 100))          as SobSumTotalActualsCYQ2
                                   , sum(isnull(js.ActualsCYQ3, js.ActualsCYQ3Net) /
                                         (nullif(js.SobActualCYQ3, 0) / 100))          as SobSumTotalActualsCYQ3
                                   , sum(isnull(js.ActualsCYQ4, js.ActualsCYQ4Net) /
                                         (nullif(js.SobActualCYQ4, 0) / 100))          as SobSumTotalActualsCYQ4
                                   , sum(isnull(js.PlansCY, js.PlansCYNet) /
                                         (nullif(js.SobPlanCY, 0) / 100))              as SobSumTotalPlansCY
                                   , sum(isnull(js.PlansCYQ1, js.PlansCYQ1Net) /
                                         (nullif(js.SobPlanCYQ1, 0) / 100))            as SobSumTotalPlansCYQ1
                                   , sum(isnull(js.PlansCYQ2, js.PlansCYQ2Net) /
                                         (nullif(js.SobPlanCYQ2, 0) / 100))            as SobSumTotalPlansCYQ2
                                   , sum(isnull(js.PlansCYQ3, js.PlansCYQ3Net) /
                                         (nullif(js.SobPlanCYQ3, 0) / 100))            as SobSumTotalPlansCYQ3
                                   , sum(isnull(js.PlansCYQ4, js.PlansCYQ4Net) /
                                         (nullif(js.SobPlanCYQ4, 0) / 100))            as SobSumTotalPlansCYQ4
                                   , sum(iif(js.SobActualCY > 0, js.ActualsCY, 0))     as SobSumActualsCY
                                   , sum(iif(js.SobActualCYQ1 > 0, js.ActualsCYQ1, 0)) as SobSumActualsCYQ1
                                   , sum(iif(js.SobActualCYQ2 > 0, js.ActualsCYQ2, 0)) as SobSumActualsCYQ2
                                   , sum(iif(js.SobActualCYQ3 > 0, js.ActualsCYQ3, 0)) as SobSumActualsCYQ3
                                   , sum(iif(js.SobActualCYQ4 > 0, js.ActualsCYQ4, 0)) as SobSumActualsCYQ4
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCY, 0))         as SobSumPlansCY
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCYQ1, 0))       as SobSumPlansCYQ1
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCYQ2, 0))       as SobSumPlansCYQ2
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCYQ3, 0))       as SobSumPlansCYQ3
                                   , sum(iif(js.SobPlanCY > 0, js.PlansCYQ4, 0))       as SobSumPlansCYQ4
                              from (select sum(js.ActualsCY)                                            as ActualsCY
                                         , sum(js.ActualsCYQ1)                                          as ActualsCYQ1
                                         , sum(js.ActualsCYQ2)                                          as ActualsCYQ2
                                         , sum(js.ActualsCYQ3)                                          as ActualsCYQ3
                                         , sum(js.ActualsCYQ4)                                          as ActualsCYQ4
                                         , sum(js.ContractualActualsCY)                                 as ContractualActualsCY
                                         , sum(js.ContractualActualsCYQ1)                               as ContractualActualsCYQ1
                                         , sum(js.ContractualActualsCYQ2)                               as ContractualActualsCYQ2
                                         , sum(js.ContractualActualsCYQ3)                               as ContractualActualsCYQ3
                                         , sum(js.ContractualActualsCYQ4)                               as ContractualActualsCYQ4
                                         , sum(js.PlansCY)                                              as PlansCY
                                         , sum(js.PlansCYQ1)                                            as PlansCYQ1
                                         , sum(js.PlansCYQ2)                                            as PlansCYQ2
                                         , sum(js.PlansCYQ3)                                            as PlansCYQ3
                                         , sum(js.PlansCYQ4)                                            as PlansCYQ4
                                         , sum(js.ContractualPlansCY)                                   as ContractualPlansCY
                                         , sum(js.ContractualPlansCYQ1)                                 as ContractualPlansCYQ1
                                         , sum(js.ContractualPlansCYQ2)                                 as ContractualPlansCYQ2
                                         , sum(js.ContractualPlansCYQ3)                                 as ContractualPlansCYQ3
                                         , sum(js.ContractualPlansCYQ4)                                 as ContractualPlansCYQ4
                                         , sum(js.ActualsCYNet)                                         as ActualsCYNet
                                         , sum(js.ActualsCYQ1Net)                                       as ActualsCYQ1Net
                                         , sum(js.ActualsCYQ2Net)                                       as ActualsCYQ2Net
                                         , sum(js.ActualsCYQ3Net)                                       as ActualsCYQ3Net
                                         , sum(js.ActualsCYQ4Net)                                       as ActualsCYQ4Net
                                         , sum(js.ContractualActualsCYNet)                              as ContractualActualsCYNet
                                         , sum(js.ContractualActualsCYQ1Net)                            as ContractualActualsCYQ1Net
                                         , sum(js.ContractualActualsCYQ2Net)                            as ContractualActualsCYQ2Net
                                         , sum(js.ContractualActualsCYQ3Net)                            as ContractualActualsCYQ3Net
                                         , sum(js.ContractualActualsCYQ4Net)                            as ContractualActualsCYQ4Net
                                         , sum(js.PlansCYNet)                                           as PlansCYNet
                                         , sum(js.PlansCYQ1Net)                                         as PlansCYQ1Net
                                         , sum(js.PlansCYQ2Net)                                         as PlansCYQ2Net
                                         , sum(js.PlansCYQ3Net)                                         as PlansCYQ3Net
                                         , sum(js.PlansCYQ4Net)                                         as PlansCYQ4Net
                                         , sum(js.ContractualPlansCYNet)                                as ContractualPlansCYNet
                                         , sum(js.ContractualPlansCYQ1Net)                              as ContractualPlansCYQ1Net
                                         , sum(js.ContractualPlansCYQ2Net)                              as ContractualPlansCYQ2Net
                                         , sum(js.ContractualPlansCYQ3Net)                              as ContractualPlansCYQ3Net
                                         , sum(js.ContractualPlansCYQ4Net)                              as ContractualPlansCYQ4Net
                                         , max(pr.PartnerId)                                            as PartnerID
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobActualCY, 0))   as SobActualCY
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobActualCYQ1, 0)) as SobActualCYQ1
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobActualCYQ2, 0)) as SobActualCYQ2
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobActualCYQ3, 0)) as SobActualCYQ3
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobActualCYQ4, 0)) as SobActualCYQ4
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobPlanCY, 0))     as SobPlanCY
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobPlanCYQ1, 0))   as SobPlanCYQ1
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobPlanCYQ2, 0))   as SobPlanCYQ2
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobPlanCYQ3, 0))   as SobPlanCYQ3
                                         , max(iif(js.L3Category = 'jbp-overall', js.SobPlanCYQ4, 0))   as SobPlanCYQ4
                                    from string_split(dt.CountryCode, ',') as cr
                                             join dbo.FORM_DATA_TABLE_1380 as pr
                                                  on pr.GlobalPartnerId = gp.GlobalPartnerId
                                                      and pr.Country = cr.value
                                             outer apply (select *
                                                          from (select js.PartnerID
                                                                     , js.Offering
                                                                     , js.Category
                                                                     , js.SubCategory
                                                                     , js.L3Category
                                                                     , 2024                         as FYear
                                                                     , js.ActualsPY                 as ActualsCY
                                                                     , js.ActualsPYQ1               as ActualsCYQ1
                                                                     , js.ActualsPYQ2               as ActualsCYQ2
                                                                     , js.ActualsPYQ3               as ActualsCYQ3
                                                                     , js.ActualsPYQ4               as ActualsCYQ4
                                                                     , js.PlansPY                   as PlansCY
                                                                     , js.PlansPYQ1                 as PlansCYQ1
                                                                     , js.PlansPYQ2                 as PlansCYQ2
                                                                     , js.PlansPYQ3                 as PlansCYQ3
                                                                     , js.PlansPYQ4                 as PlansCYQ4
                                                                     , js.SobPlanPY                 as SobPlanCY
                                                                     , js.SobPlanPYQ1               as SobPlanCYQ1
                                                                     , js.SobPlanPYQ2               as SobPlanCYQ2
                                                                     , js.SobPlanPYQ3               as SobPlanCYQ3
                                                                     , js.SobPlanPYQ4               as SobPlanCYQ4
                                                                     , js.SobActualPY               as SobActualCY
                                                                     , js.SobActualPYQ1             as SobActualCYQ1
                                                                     , js.SobActualPYQ2             as SobActualCYQ2
                                                                     , js.SobActualPYQ3             as SobActualCYQ3
                                                                     , js.SobActualPYQ4             as SobActualCYQ4
                                                                     , js.ContractualActualsPY      as ContractualActualsCY
                                                                     , js.ContractualActualsPYQ1    as ContractualActualsCYQ1
                                                                     , js.ContractualActualsPYQ2    as ContractualActualsCYQ2
                                                                     , js.ContractualActualsPYQ3    as ContractualActualsCYQ3
                                                                     , js.ContractualActualsPYQ4    as ContractualActualsCYQ4
                                                                     , js.ContractualPlansPY        as ContractualPlansCY
                                                                     , js.ContractualPlansPYQ1      as ContractualPlansCYQ1
                                                                     , js.ContractualPlansPYQ2      as ContractualPlansCYQ2
                                                                     , js.ContractualPlansPYQ3      as ContractualPlansCYQ3
                                                                     , js.ContractualPlansPYQ4      as ContractualPlansCYQ4
                                                                     , js.ActualsPYNet              as ActualsCYNet
                                                                     , js.ActualsPYQ1Net            as ActualsCYQ1Net
                                                                     , js.ActualsPYQ2Net            as ActualsCYQ2Net
                                                                     , js.ActualsPYQ3Net            as ActualsCYQ3Net
                                                                     , js.ActualsPYQ4Net            as ActualsCYQ4Net
                                                                     , js.ContractualActualsPYNet   as ContractualActualsCYNet
                                                                     , js.ContractualActualsPYQ1Net as ContractualActualsCYQ1Net
                                                                     , js.ContractualActualsPYQ2Net as ContractualActualsCYQ2Net
                                                                     , js.ContractualActualsPYQ3Net as ContractualActualsCYQ3Net
                                                                     , js.ContractualActualsPYQ4Net as ContractualActualsCYQ4Net
                                                                     , js.PlansPYNet                as PlansCYNet
                                                                     , js.PlansPYQ1Net              as PlansCYQ1Net
                                                                     , js.PlansPYQ2Net              as PlansCYQ2Net
                                                                     , js.PlansPYQ3Net              as PlansCYQ3Net
                                                                     , js.PlansPYQ4Net              as PlansCYQ4Net
                                                                     , js.ContractualPlansPYNet     as ContractualPlansCYNet
                                                                     , js.ContractualPlansPYQ1Net   as ContractualPlansCYQ1Net
                                                                     , js.ContractualPlansPYQ2Net   as ContractualPlansCYQ2Net
                                                                     , js.ContractualPlansPYQ3Net   as ContractualPlansCYQ3Net
                                                                     , js.ContractualPlansPYQ4Net   as ContractualPlansCYQ4Net
                                                                from dbo.JBPFinancialAndSoBStore as js
                                                                where js.FYear = 2025
                                                                  and js.Category = 'jbp-pc-poly'
                                                                union all
                                                                select js.PartnerID
                                                                     , js.Offering
                                                                     , 'jbp-poly'
                                                                     , ''
                                                                     , ''
                                                                     , 2023 as FYear
                                                                     , js.ActualsPY
                                                                     , js.ActualsPYQ1
                                                                     , js.ActualsPYQ2
                                                                     , js.ActualsPYQ3
                                                                     , js.ActualsPYQ4
                                                                     , js.PlansPY
                                                                     , js.PlansPYQ1
                                                                     , js.PlansPYQ2
                                                                     , js.PlansPYQ3
                                                                     , js.PlansPYQ4
                                                                     , js.SobPlanPY
                                                                     , js.SobPlanPYQ1
                                                                     , js.SobPlanPYQ2
                                                                     , js.SobPlanPYQ3
                                                                     , js.SobPlanPYQ4
                                                                     , js.SobActualPY
                                                                     , js.SobActualPYQ1
                                                                     , js.SobActualPYQ2
                                                                     , js.SobActualPYQ3
                                                                     , js.SobActualPYQ4
                                                                     , js.ContractualActualsPY
                                                                     , js.ContractualActualsPYQ1
                                                                     , js.ContractualActualsPYQ2
                                                                     , js.ContractualActualsPYQ3
                                                                     , js.ContractualActualsPYQ4
                                                                     , js.ContractualPlansPY
                                                                     , js.ContractualPlansPYQ1
                                                                     , js.ContractualPlansPYQ2
                                                                     , js.ContractualPlansPYQ3
                                                                     , js.ContractualPlansPYQ4
                                                                     , js.ActualsPYNet
                                                                     , js.ActualsPYQ1Net
                                                                     , js.ActualsPYQ2Net
                                                                     , js.ActualsPYQ3Net
                                                                     , js.ActualsPYQ4Net
                                                                     , js.ContractualActualsPYNet
                                                                     , js.ContractualActualsPYQ1Net
                                                                     , js.ContractualActualsPYQ2Net
                                                                     , js.ContractualActualsPYQ3Net
                                                                     , js.ContractualActualsPYQ4Net
                                                                     , js.PlansPYNet
                                                                     , js.PlansPYQ1Net
                                                                     , js.PlansPYQ2Net
                                                                     , js.PlansPYQ3Net
                                                                     , js.PlansPYQ4Net
                                                                     , js.ContractualPlansPYNet
                                                                     , js.ContractualPlansPYQ1Net
                                                                     , js.ContractualPlansPYQ2Net
                                                                     , js.ContractualPlansPYQ3Net
                                                                     , js.ContractualPlansPYQ4Net
                                                                from dbo.JBPFinancialAndSoBStore as js
                                                                where js.FYear = 2024
                                                                  and js.SubCategory = 'jbp-pc-commercial-poly') as js
                                                          where js.PartnerID = pr.PartnerId
                                                            and js.FYear = vl.FYear
                                                            and js.Offering = fr.ProgramType
                                                            and js.Category = fr.GlobalCategory) as js
                                    group by js.PartnerID
                                           , js.Category) as js) as pt
                 left join dbo.JBPFinancialAndSoBGlobalPartnerStore as jp on jp.PartnerID = gp.GlobalPartnerId
            and jp.Category = dt.Category
            and jp.SubCategory = dt.SubCategory
            and jp.L3Category = dt.L3Category
            and vl.FYear = jp.FYear
            and jp.Offering = fr.ProgramType
            and jp.GlobalCategory = fr.GlobalCategory
        where pt.PartnerID is not null)
select bc.PartnerID
     , bc.FYear
     , bc.Category
     , bc.SubCategory
     , bc.L3Category
     , bc.Offering
     , bc.GlobalCategory
     , bc.IsCollapsed
     , bc.IsNoPlan
     , bc.IsNoPlanContractual
     , bc.PlansCY
     , bc.PlansCYQ1
     , bc.PlansCYQ2
     , bc.PlansCYQ3
     , bc.PlansCYQ4
     , bc.ContractualPlansCY
     , bc.ContractualPlansCYQ1
     , bc.ContractualPlansCYQ2
     , bc.ContractualPlansCYQ3
     , bc.ContractualPlansCYQ4
     , bc.ActualsCY
     , bc.ActualsCYQ1
     , bc.ActualsCYQ2
     , bc.ActualsCYQ3
     , bc.ActualsCYQ4
     , bc.ContractualActualsCY
     , bc.ContractualActualsCYQ1
     , bc.ContractualActualsCYQ2
     , bc.ContractualActualsCYQ3
     , bc.ContractualActualsCYQ4
     , bc.PartnersActualsCY
     , bc.PartnersActualsCYQ1
     , bc.PartnersActualsCYQ2
     , bc.PartnersActualsCYQ3
     , bc.PartnersActualsCYQ4
     , bc.PartnersContractualActualsCY
     , bc.PartnersContractualActualsCYQ1
     , bc.PartnersContractualActualsCYQ2
     , bc.PartnersContractualActualsCYQ3
     , bc.PartnersContractualActualsCYQ4
     , bc.PartnersPlansCY
     , bc.PartnersPlansCYQ1
     , bc.PartnersPlansCYQ2
     , bc.PartnersPlansCYQ3
     , bc.PartnersPlansCYQ4
     , bc.PartnersContractualPlansCY
     , bc.PartnersContractualPlansCYQ1
     , bc.PartnersContractualPlansCYQ2
     , bc.PartnersContractualPlansCYQ3
     , bc.PartnersContractualPlansCYQ4
     , bc.PlansCYNet
     , bc.PlansCYQ1Net
     , bc.PlansCYQ2Net
     , bc.PlansCYQ3Net
     , bc.PlansCYQ4Net
     , bc.ContractualPlansCYNet
     , bc.ContractualPlansCYQ1Net
     , bc.ContractualPlansCYQ2Net
     , bc.ContractualPlansCYQ3Net
     , bc.ContractualPlansCYQ4Net
     , bc.ActualsCYNet
     , bc.ActualsCYQ1Net
     , bc.ActualsCYQ2Net
     , bc.ActualsCYQ3Net
     , bc.ActualsCYQ4Net
     , bc.ContractualActualsCYNet
     , bc.ContractualActualsCYQ1Net
     , bc.ContractualActualsCYQ2Net
     , bc.ContractualActualsCYQ3Net
     , bc.ContractualActualsCYQ4Net
     , bc.PartnersActualsCYNet
     , bc.PartnersActualsCYQ1Net
     , bc.PartnersActualsCYQ2Net
     , bc.PartnersActualsCYQ3Net
     , bc.PartnersActualsCYQ4Net
     , bc.PartnersContractualActualsCYNet
     , bc.PartnersContractualActualsCYQ1Net
     , bc.PartnersContractualActualsCYQ2Net
     , bc.PartnersContractualActualsCYQ3Net
     , bc.PartnersContractualActualsCYQ4Net
     , bc.PartnersPlansCYNet
     , bc.PartnersPlansCYQ1Net
     , bc.PartnersPlansCYQ2Net
     , bc.PartnersPlansCYQ3Net
     , bc.PartnersPlansCYQ4Net
     , bc.PartnersContractualPlansCYNet
     , bc.PartnersContractualPlansCYQ1Net
     , bc.PartnersContractualPlansCYQ2Net
     , bc.PartnersContractualPlansCYQ3Net
     , bc.PartnersContractualPlansCYQ4Net
     , bc.QuotaCY
     , bc.QuotaCYQ1
     , bc.QuotaCYQ2
     , bc.QuotaCYQ3
     , bc.QuotaCYQ4
     , bc.ContractualQuotaCY
     , bc.ContractualQuotaCYQ1
     , bc.ContractualQuotaCYQ2
     , bc.ContractualQuotaCYQ3
     , bc.ContractualQuotaCYQ4
     , bc.PartnersQuotaCY
     , bc.PartnersQuotaCYQ1
     , bc.PartnersQuotaCYQ2
     , bc.PartnersQuotaCYQ3
     , bc.PartnersQuotaCYQ4
     , bc.ContractualPartnersQuotaCY
     , bc.ContractualPartnersQuotaCYQ1
     , bc.ContractualPartnersQuotaCYQ2
     , bc.ContractualPartnersQuotaCYQ3
     , bc.ContractualPartnersQuotaCYQ4
     , bc.SobPlansCY
     , bc.SobPlansCYQ1
     , bc.SobPlansCYQ2
     , bc.SobPlansCYQ3
     , bc.SobPlansCYQ4
     , bc.SobActualsCY
     , bc.SobActualsCYQ1
     , bc.SobActualsCYQ2
     , bc.SobActualsCYQ3
     , bc.SobActualsCYQ4
     , bc.PartnersSobActualsCY
     , bc.PartnersSobActualsCYQ1
     , bc.PartnersSobActualsCYQ2
     , bc.PartnersSobActualsCYQ3
     , bc.PartnersSobActualsCYQ4
     , bc.PartnersSobPlansCY
     , bc.PartnersSobPlansCYQ1
     , bc.PartnersSobPlansCYQ2
     , bc.PartnersSobPlansCYQ3
     , bc.PartnersSobPlansCYQ4
     , bc.SobSumActualsCY
     , bc.SobSumActualsCYQ1
     , bc.SobSumActualsCYQ2
     , bc.SobSumActualsCYQ3
     , bc.SobSumActualsCYQ4
     , bc.SobSumPlansCY
     , bc.SobSumPlansCYQ1
     , bc.SobSumPlansCYQ2
     , bc.SobSumPlansCYQ3
     , bc.SobSumPlansCYQ4
     , bc.SobSumTotalActualsCY
     , bc.SobSumTotalActualsCYQ1
     , bc.SobSumTotalActualsCYQ2
     , bc.SobSumTotalActualsCYQ3
     , bc.SobSumTotalActualsCYQ4
     , bc.SobSumTotalPlansCY
     , bc.SobSumTotalPlansCYQ1
     , bc.SobSumTotalPlansCYQ2
     , bc.SobSumTotalPlansCYQ3
     , bc.SobSumTotalPlansCYQ4
from ByCategory as bc
union all
select bc.PartnerID
     , bc.FYear
     , bc.Category
     , bc.SubCategory
     , bc.L3Category
     , bc.Offering
     , 'jbp-total'
     , 1                                                                                      as IsCollapsed
     , 0                                                                                      as IsNoPlan
     , 0                                                                                      as sNoPlanContractual
     , sum(bc.PlansCY)                                                                        as PlansCY
     , sum(bc.PlansCYQ1)                                                                      as PlansCYQ1
     , sum(bc.PlansCYQ2)                                                                      as PlansCYQ2
     , sum(bc.PlansCYQ3)                                                                      as PlansCYQ3
     , sum(bc.PlansCYQ4)                                                                      as PlansCYQ4
     , sum(bc.ContractualPlansCY)                                                             as ContractualPlansCY
     , sum(bc.ContractualPlansCYQ1)                                                           as ContractualPlansCYQ1
     , sum(bc.ContractualPlansCYQ2)                                                           as ContractualPlansCYQ2
     , sum(bc.ContractualPlansCYQ3)                                                           as ContractualPlansCYQ3
     , sum(bc.ContractualPlansCYQ4)                                                           as ContractualPlansCYQ4
     , sum(bc.ActualsCY)                                                                      as ActualsCY
     , sum(bc.ActualsCYQ1)                                                                    as ActualsCYQ1
     , sum(bc.ActualsCYQ2)                                                                    as ActualsCYQ2
     , sum(bc.ActualsCYQ3)                                                                    as ActualsCYQ3
     , sum(bc.ActualsCYQ4)                                                                    as ActualsCYQ4
     , sum(bc.ContractualActualsCY)                                                           as ContractualActualsCY
     , sum(bc.ContractualActualsCYQ1)                                                         as ContractualActualsCYQ1
     , sum(bc.ContractualActualsCYQ2)                                                         as ContractualActualsCYQ2
     , sum(bc.ContractualActualsCYQ3)                                                         as ContractualActualsCYQ3
     , sum(bc.ContractualActualsCYQ4)                                                         as ContractualActualsCYQ4
     , sum(bc.PartnersActualsCY)                                                              as PartnersActualsCY
     , sum(bc.PartnersActualsCYQ1)                                                            as PartnersActualsCYQ1
     , sum(bc.PartnersActualsCYQ2)                                                            as PartnersActualsCYQ2
     , sum(bc.PartnersActualsCYQ3)                                                            as PartnersActualsCYQ3
     , sum(bc.PartnersActualsCYQ4)                                                            as PartnersActualsCYQ4
     , sum(bc.PartnersContractualActualsCY)                                                   as PartnersContractualActualsCY
     , sum(bc.PartnersContractualActualsCYQ1)                                                 as PartnersContractualActualsCYQ1
     , sum(bc.PartnersContractualActualsCYQ2)                                                 as PartnersContractualActualsCYQ2
     , sum(bc.PartnersContractualActualsCYQ3)                                                 as PartnersContractualActualsCYQ3
     , sum(bc.PartnersContractualActualsCYQ4)                                                 as PartnersContractualActualsCYQ4
     , sum(bc.PartnersPlansCY)                                                                as PartnersPlansCY
     , sum(bc.PartnersPlansCYQ1)                                                              as PartnersPlansCYQ1
     , sum(bc.PartnersPlansCYQ2)                                                              as PartnersPlansCYQ2
     , sum(bc.PartnersPlansCYQ3)                                                              as PartnersPlansCYQ3
     , sum(bc.PartnersPlansCYQ4)                                                              as PartnersPlansCYQ4
     , sum(bc.PartnersContractualPlansCY)                                                     as PartnersContractualPlansCY
     , sum(bc.PartnersContractualPlansCYQ1)                                                   as PartnersContractualPlansCYQ1
     , sum(bc.PartnersContractualPlansCYQ2)                                                   as PartnersContractualPlansCYQ2
     , sum(bc.PartnersContractualPlansCYQ3)                                                   as PartnersContractualPlansCYQ3
     , sum(bc.PartnersContractualPlansCYQ4)                                                   as PartnersContractualPlansCYQ4
     , sum(bc.PlansCYNet)                                                                     as PlansCYNet
     , sum(bc.PlansCYQ1Net)                                                                   as PlansCYQ1Net
     , sum(bc.PlansCYQ2Net)                                                                   as PlansCYQ2Net
     , sum(bc.PlansCYQ3Net)                                                                   as PlansCYQ3Net
     , sum(bc.PlansCYQ4Net)                                                                   as PlansCYQ4Net
     , sum(bc.ContractualPlansCY)                                                             as ContractualPlansCYNet
     , sum(bc.ContractualPlansCYQ1Net)                                                        as ContractualPlansCYQ1Net
     , sum(bc.ContractualPlansCYQ2Net)                                                        as ContractualPlansCYQ2Net
     , sum(bc.ContractualPlansCYQ3Net)                                                        as ContractualPlansCYQ3Net
     , sum(bc.ContractualPlansCYQ4Net)                                                        as ContractualPlansCYQ4Net
     , sum(bc.ActualsCYNet)                                                                   as ActualsCYNet
     , sum(bc.ActualsCYQ1Net)                                                                 as ActualsCYQ1Net
     , sum(bc.ActualsCYQ2Net)                                                                 as ActualsCYQ2Net
     , sum(bc.ActualsCYQ3Net)                                                                 as ActualsCYQ3Net
     , sum(bc.ActualsCYQ4Net)                                                                 as ActualsCYQ4Net
     , sum(bc.ContractualActualsCYNet)                                                        as ContractualActualsCYNet
     , sum(bc.ContractualActualsCYQ1Net)                                                      as ContractualActualsCYQ1Net
     , sum(bc.ContractualActualsCYQ2Net)                                                      as ContractualActualsCYQ2Net
     , sum(bc.ContractualActualsCYQ3Net)                                                      as ContractualActualsCYQ3Net
     , sum(bc.ContractualActualsCYQ4Net)                                                      as ContractualActualsCYQ4Net
     , sum(bc.PartnersActualsCYNet)                                                           as PartnersActualsCYNet
     , sum(bc.PartnersActualsCYQ1Net)                                                         as PartnersActualsCYQ1Net
     , sum(bc.PartnersActualsCYQ2Net)                                                         as PartnersActualsCYQ2Net
     , sum(bc.PartnersActualsCYQ3Net)                                                         as PartnersActualsCYQ3Net
     , sum(bc.PartnersActualsCYQ4Net)                                                         as PartnersActualsCYQ4Net
     , sum(bc.PartnersContractualActualsCYNet)                                                as PartnersContractualActualsCYNet
     , sum(bc.PartnersContractualActualsCYQ1Net)                                              as PartnersContractualActualsCYQ1Net
     , sum(bc.PartnersContractualActualsCYQ2Net)                                              as PartnersContractualActualsCYQ2Net
     , sum(bc.PartnersContractualActualsCYQ3Net)                                              as PartnersContractualActualsCYQ3Net
     , sum(bc.PartnersContractualActualsCYQ4Net)                                              as PartnersContractualActualsCYQ4Net
     , sum(bc.PartnersPlansCYNet)                                                             as PartnersPlansCYNet
     , sum(bc.PartnersPlansCYQ1Net)                                                           as PartnersPlansCYQ1Net
     , sum(bc.PartnersPlansCYQ2Net)                                                           as PartnersPlansCYQ2Net
     , sum(bc.PartnersPlansCYQ3Net)                                                           as PartnersPlansCYQ3Net
     , sum(bc.PartnersPlansCYQ4Net)                                                           as PartnersPlansCYQ4Net
     , sum(bc.PartnersContractualPlansCYNet)                                                  as PartnersContractualPlansCYNet
     , sum(bc.PartnersContractualPlansCYQ1Net)                                                as PartnersContractualPlansCYQ1Net
     , sum(bc.PartnersContractualPlansCYQ2Net)                                                as PartnersContractualPlansCYQ2Net
     , sum(bc.PartnersContractualPlansCYQ3Net)                                                as PartnersContractualPlansCYQ3Net
     , sum(bc.PartnersContractualPlansCYQ4Net)                                                as PartnersContractualPlansCYQ4Net
     , sum(bc.QuotaCY)                                                                        as QuotaCY
     , sum(bc.QuotaCYQ1)                                                                      as QuotaCYQ1
     , sum(bc.QuotaCYQ2)                                                                      as QuotaCYQ2
     , sum(bc.QuotaCYQ3)                                                                      as QuotaCYQ3
     , sum(bc.QuotaCYQ4)                                                                      as QuotaCYQ4
     , sum(bc.ContractualQuotaCY)                                                             as ContractualQuotaCY
     , sum(bc.ContractualQuotaCYQ1)                                                           as ContractualQuotaCYQ1
     , sum(bc.ContractualQuotaCYQ2)                                                           as ContractualQuotaCYQ2
     , sum(bc.ContractualQuotaCYQ3)                                                           as ContractualQuotaCYQ3
     , sum(bc.ContractualQuotaCYQ4)                                                           as ContractualQuotaCYQ4
     , sum(bc.PartnersQuotaCY)                                                                as PartnersQuotaCY
     , sum(bc.PartnersQuotaCYQ1)                                                              as PartnersQuotaCYQ1
     , sum(bc.PartnersQuotaCYQ2)                                                              as PartnersQuotaCYQ2
     , sum(bc.PartnersQuotaCYQ3)                                                              as PartnersQuotaCYQ3
     , sum(bc.PartnersQuotaCYQ4)                                                              as PartnersQuotaCYQ4
     , sum(bc.ContractualPartnersQuotaCY)                                                     as ContractualPartnersQuotaCY
     , sum(bc.ContractualPartnersQuotaCYQ1)                                                   as ContractualPartnersQuotaCYQ1
     , sum(bc.ContractualPartnersQuotaCYQ2)                                                   as ContractualPartnersQuotaCYQ2
     , sum(bc.ContractualPartnersQuotaCYQ3)                                                   as ContractualPartnersQuotaCYQ3
     , sum(bc.ContractualPartnersQuotaCYQ4)                                                   as ContractualPartnersQuotaCYQ4
     , sum(bc.PlansCY) / nullif(sum(bc.PlansCY / nullif(bc.SobPlansCY, 0)), 0)                as SobPlansCY
     , sum(bc.PlansCYQ1) / nullif(sum(bc.PlansCYQ1 / nullif(bc.SobPlansCYQ1, 0)), 0)          as SobPlansCYQ1
     , sum(bc.PlansCYQ2) / nullif(sum(bc.PlansCYQ2 / nullif(bc.SobPlansCYQ2, 0)), 0)          as SobPlansCYQ2
     , sum(bc.PlansCYQ3) / nullif(sum(bc.PlansCYQ3 / nullif(bc.SobPlansCYQ3, 0)), 0)          as SobPlansCYQ3
     , sum(bc.PlansCYQ4) / nullif(sum(bc.PlansCYQ4 / nullif(bc.SobPlansCYQ4, 0)), 0)          as SobPlansCYQ4
     , isnull(nullif(sum(bc.ActualsCY) / nullif(sum(bc.ActualsCY / nullif(bc.SobActualsCY, 0)), 0), 0),
              avg(bc.SobActualsCY))                                                           as SobActualsCY
     , isnull(nullif(sum(bc.ActualsCYQ1) / nullif(sum(bc.ActualsCYQ1 / nullif(bc.SobActualsCYQ1, 0)), 0), 0),
              avg(bc.SobActualsCYQ1))                                                         as SobActualsCYQ1
     , isnull(nullif(sum(bc.ActualsCYQ2) / nullif(sum(bc.ActualsCYQ2 / nullif(bc.SobActualsCYQ2, 0)), 0), 0),
              avg(bc.SobActualsCYQ2))                                                         as SobActualsCYQ2
     , isnull(nullif(sum(bc.ActualsCYQ3) / nullif(sum(bc.ActualsCYQ3 / nullif(bc.SobActualsCYQ3, 0)), 0), 0),
              avg(bc.SobActualsCYQ3))                                                         as SobActualsCYQ3
     , isnull(nullif(sum(bc.ActualsCYQ4) / nullif(sum(bc.ActualsCYQ4 / nullif(bc.SobActualsCYQ4, 0)), 0), 0),
              avg(bc.SobActualsCYQ4))                                                         as SobActualsCYQ4
     , sum(bc.SobSumActualsCY) * 100 / nullif(sum(nullif(bc.SobSumTotalActualsCY, 0)), 0)     as PartnersSobActualsCY
     , sum(bc.SobSumActualsCYQ1) * 100 / nullif(sum(nullif(bc.SobSumTotalActualsCYQ1, 0)), 0) as PartnersSobActualsCYQ1
     , sum(bc.SobSumActualsCYQ2) * 100 / nullif(sum(nullif(bc.SobSumTotalActualsCYQ2, 0)), 0) as PartnersSobActualsCYQ2
     , sum(bc.SobSumActualsCYQ3) * 100 / nullif(sum(nullif(bc.SobSumTotalActualsCYQ3, 0)), 0) as PartnersSobActualsCYQ3
     , sum(bc.SobSumActualsCYQ4) * 100 / nullif(sum(nullif(bc.SobSumTotalActualsCYQ4, 0)), 0) as PartnersSobActualsCYQ4
     , sum(bc.SobSumPlansCY) * 100 / nullif(sum(nullif(bc.SobSumTotalPlansCY, 0)), 0)         as PartnersSobPlansCY
     , sum(bc.SobSumPlansCYQ1) * 100 / nullif(sum(nullif(bc.SobSumTotalPlansCYQ1, 0)), 0)     as PartnersSobPlansCYQ1
     , sum(bc.SobSumPlansCYQ2) * 100 / nullif(sum(nullif(bc.SobSumTotalPlansCYQ2, 0)), 0)     as PartnersSobPlansCYQ2
     , sum(bc.SobSumPlansCYQ3) * 100 / nullif(sum(nullif(bc.SobSumTotalPlansCYQ3, 0)), 0)     as PartnersSobPlansCYQ3
     , sum(bc.SobSumPlansCYQ4) * 100 / nullif(sum(nullif(bc.SobSumTotalPlansCYQ4, 0)), 0)     as PartnersSobPlansCYQ4
     , sum(bc.SobSumActualsCY)                                                                as SobSumActualsCY
     , sum(bc.SobSumActualsCYQ1)                                                              as SobSumActualsCYQ1
     , sum(bc.SobSumActualsCYQ2)                                                              as SobSumActualsCYQ2
     , sum(bc.SobSumActualsCYQ3)                                                              as SobSumActualsCYQ3
     , sum(bc.SobSumActualsCYQ4)                                                              as SobSumActualsCYQ4
     , sum(bc.SobSumPlansCY)                                                                  as SobSumPlansCY
     , sum(bc.SobSumPlansCYQ1)                                                                as SobSumPlansCYQ1
     , sum(bc.SobSumPlansCYQ2)                                                                as SobSumPlansCYQ2
     , sum(bc.SobSumPlansCYQ3)                                                                as SobSumPlansCYQ3
     , sum(bc.SobSumPlansCYQ4)                                                                as SobSumPlansCYQ4
     , sum(bc.SobSumTotalActualsCY)                                                           as SobSumTotalActualsCY
     , sum(bc.SobSumTotalActualsCYQ1)                                                         as SobSumTotalActualsCYQ1
     , sum(bc.SobSumTotalActualsCYQ2)                                                         as SobSumTotalActualsCYQ2
     , sum(bc.SobSumTotalActualsCYQ3)                                                         as SobSumTotalActualsCYQ3
     , sum(bc.SobSumTotalActualsCYQ4)                                                         as SobSumTotalActualsCYQ4
     , sum(bc.SobSumTotalPlansCY)                                                             as SobSumTotalPlansCY
     , sum(bc.SobSumTotalPlansCYQ1)                                                           as SobSumTotalPlansCYQ1
     , sum(bc.SobSumTotalPlansCYQ2)                                                           as SobSumTotalPlansCYQ2
     , sum(bc.SobSumTotalPlansCYQ3)                                                           as SobSumTotalPlansCYQ3
     , sum(bc.SobSumTotalPlansCYQ4)
from ByCategory as bc
group by bc.PartnerID
       , bc.FYear
       , bc.Category
       , bc.SubCategory
       , bc.L3Category
       , bc.Offering
go

