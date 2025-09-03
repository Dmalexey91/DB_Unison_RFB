-- dbo.JBPFinancialAndSoBStoreGlobalPartnerPivot_25 source

CREATE       view dbo.JBPFinancialAndSoBStoreGlobalPartnerPivot_25            
as            
    select            
                st.PartnerID            
              , st.FYear            
              , st.Category            
              , st.SubCategory            
              , st.L3Category            
              , st.Offering            
              , vl.TotalSumNdp            
              , vl.ContractualSumUSDNdp       
              , vl.TotalSumNet            
              , vl.ContractualSumUSDNet        
              , vl.Sob          
              , vl.FQuarter            
              , vl.IsActuals            
              , vl.IsTarget            
              , st.IsCollapsed            
              , st.IsNoPlan            
              , st.IsNoPlanContractual            
              , vl.IsRollup            
              , vl.IsQuota            
              , st.GlobalCategory       
    from        dbo.JBPFinancialAndSoBGlobalPartnerStorePartnersCalc_25 as st            
    cross apply (            
        values ( st.ActualsCYQ1, st.ContractualActualsCYQ1,st.ActualsCYQ1Net, st.ContractualActualsCYQ1Net, st.SobActualsCYQ1, 1, 1, 0, 0, 0 )            
             , ( st.ActualsCYQ2, st.ContractualActualsCYQ2,st.ActualsCYQ2Net, st.ContractualActualsCYQ2Net, st.SobActualsCYQ2, 2, 1, 0, 0, 0 )            
             , ( st.ActualsCYQ3, st.ContractualActualsCYQ3,st.ActualsCYQ3Net, st.ContractualActualsCYQ3Net, st.SobActualsCYQ3, 3, 1, 0, 0, 0 )            
             , ( st.ActualsCYQ4, st.ContractualActualsCYQ4,st.ActualsCYQ4Net, st.ContractualActualsCYQ4Net, st.SobActualsCYQ4, 4, 1, 0, 0, 0 )            
             , ( st.ActualsCY, st.ContractualActualsCY,st.ActualsCYNet, st.ContractualActualsCYNet,st.SobActualsCY, 5, 1, 0, 0, 0 )            
             , ( st.PlansCYQ1, st.ContractualPlansCYQ1,st.PlansCYQ1Net, st.ContractualPlansCYQ1Net,st.SobPlansCYQ1, 1, 0, 1, 0, 0 )            
             , ( st.PlansCYQ2, st.ContractualPlansCYQ2,st.PlansCYQ2Net, st.ContractualPlansCYQ2Net,st.SobPlansCYQ2, 2, 0, 1, 0, 0 )            
             , ( st.PlansCYQ3, st.ContractualPlansCYQ3,st.PlansCYQ3Net, st.ContractualPlansCYQ3Net,st.SobPlansCYQ3, 3, 0, 1, 0, 0 )            
             , ( st.PlansCYQ4, st.ContractualPlansCYQ4,st.PlansCYQ4Net, st.ContractualPlansCYQ4Net,st.SobPlansCYQ4, 4, 0, 1, 0, 0 )            
             , ( st.PlansCY, st.ContractualPlansCY,st.PlansCYNet, st.ContractualPlansCYNet,st.SobPlansCY, 5, 0, 1, 0, 0 )            
             , ( st.PartnersPlansCYQ1, st.PartnersContractualPlansCYQ1,st.PartnersPlansCYQ1Net, st.PartnersContractualPlansCYQ1Net,st.PartnersSobPlansCYQ1, 1, 0, 1, 0, 1 )            
             , ( st.PartnersPlansCYQ2, st.PartnersContractualPlansCYQ2,st.PartnersPlansCYQ2Net, st.PartnersContractualPlansCYQ2Net,st.PartnersSobPlansCYQ2, 2, 0, 1, 0, 1 )            
             , ( st.PartnersPlansCYQ3, st.PartnersContractualPlansCYQ3,st.PartnersPlansCYQ3Net, st.PartnersContractualPlansCYQ3Net,st.PartnersSobPlansCYQ3, 3, 0, 1, 0, 1 )            
             , ( st.PartnersPlansCYQ4, st.PartnersContractualPlansCYQ4,st.PartnersPlansCYQ4Net, st.PartnersContractualPlansCYQ4Net,st.PartnersSobPlansCYQ4, 4, 0, 1, 0, 1 )            
             , ( st.PartnersPlansCY, st.PartnersContractualPlansCY,st.PartnersPlansCYNet, st.PartnersContractualPlansCYNet,st.PartnersSobPlansCY, 5, 0, 1, 0, 1 )            
             , ( st.QuotaCYQ1, st.ContractualQuotaCYQ1,null,null, null, 1, 0, 0, 1, 0 )            
             , ( st.QuotaCYQ2, st.ContractualQuotaCYQ2,null,null, null, 2, 0, 0, 1, 0 )            
             , ( st.QuotaCYQ3, st.ContractualQuotaCYQ3,null,null, null, 3, 0, 0, 1, 0 )            
             , ( st.QuotaCYQ4, st.ContractualQuotaCYQ4,null,null, null, 4, 0, 0, 1, 0 )            
             , ( st.QuotaCY, st.ContractualQuotaCY, null,null, null, 5, 0, 0, 1, 0 )            
)                                                                as vl ( TotalSumNdp, ContractualSumUSDNdp, TotalSumNet, ContractualSumUSDNet,Sob, FQuarter, IsActuals, IsTarget, IsQuota, IsRollup );
go

