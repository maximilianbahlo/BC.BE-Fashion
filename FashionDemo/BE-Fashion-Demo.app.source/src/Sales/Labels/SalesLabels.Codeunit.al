namespace BeTerna.Fashion.Demo.Sales;

codeunit 5240954 "Sales Labels"
{
    Access = Internal;
    SingleInstance = true;

    var

        // ========================================
        // AGENT CODES
        // ========================================
        Agent001Tok: Label '001', Locked = true, MaxLength = 20;
        Agent002Tok: Label '002', Locked = true, MaxLength = 20;
        Agent003Tok: Label '003', Locked = true, MaxLength = 20;
        Agent004Tok: Label '004', Locked = true, MaxLength = 20;
        Agent005Tok: Label '005', Locked = true, MaxLength = 20;
        Agent006Tok: Label '006', Locked = true, MaxLength = 20;
        Agent010Tok: Label '010', Locked = true, MaxLength = 20;
        Agent020Tok: Label '020', Locked = true, MaxLength = 20;
        Agent666Tok: Label '666', Locked = true, MaxLength = 20;
        Agent999Tok: Label '999', Locked = true, MaxLength = 20;

        // ========================================
        // AGENT NAMES
        // ========================================
        EsbjergSkindLbl: Label 'Esbjerg Skind', MaxLength = 50;
        JeanDrescherLbl: Label 'Jean Drescher', MaxLength = 50;
        MaximilianBahloLbl: Label 'Maximilian Bahlo', MaxLength = 50;
        MaxMusterLbl: Label 'Max Muster', MaxLength = 50;
        MeyerRolandLbl: Label 'Meyer Roland', MaxLength = 50;
        NikolaNikolicLbl: Label 'Nikola Nikolic', MaxLength = 50;
        OrfanidisVasiliosLbl: Label 'Orfanidis Vasilios', MaxLength = 50;
        RolandGrafnerLbl: Label 'Roland Grafner', MaxLength = 50;
        SiegmarJunghansLbl: Label 'Siegmar Junghans', MaxLength = 50;
        ZentralbearbeitungLbl: Label 'Zentralbearbeitung', MaxLength = 50;

        // ========================================
        // COMMISSION CODES
        // ========================================
        CommissionE1Tok: Label 'E1', Locked = true, MaxLength = 10;
        CommissionF1Tok: Label 'F1', Locked = true, MaxLength = 10;
        CommissionN1Tok: Label 'N1', Locked = true, MaxLength = 10;
        CommissionN3Tok: Label 'N3', Locked = true, MaxLength = 10;
        CommissionN4Tok: Label 'N4', Locked = true, MaxLength = 10;
        CommissionN5Tok: Label 'N5', Locked = true, MaxLength = 10;

        // ========================================
        // COMMISSION DESCRIPTIONS
        // ========================================
        AmountLbl: Label 'Amount', MaxLength = 50;
        FormulaLbl: Label 'Formula', MaxLength = 50;
        GrossLbl: Label 'Gross', MaxLength = 50;
        NetTurnover1PctLbl: Label 'Net turnover 1%', MaxLength = 50;
        NetTurnover3PctLbl: Label 'Net turnover 3%', MaxLength = 50;
        NetTurnover4PctLbl: Label 'Net turnover 4%', MaxLength = 50;

        // ========================================
        // CUSTOMER BLOCK REASON CODES
        // ========================================
        BlockReason000Tok: Label '000_NO', Locked = true, MaxLength = 10;
        BlockReason001Tok: Label '001', Locked = true, MaxLength = 10;
        BlockReason002Tok: Label '002', Locked = true, MaxLength = 10;
        BlockReason003Tok: Label '003', Locked = true, MaxLength = 10;
        BlockReason004Tok: Label '004', Locked = true, MaxLength = 10;
        BlockReason006ORDTok: Label '006_ORD', Locked = true, MaxLength = 10;
        BlockReason007PPPTok: Label '007_PPP', Locked = true, MaxLength = 10;
        BlockReason008SHIPTok: Label '008_SHIP', Locked = true, MaxLength = 10;
        BlockReason999TOTALTok: Label '999_TOTAL', Locked = true, MaxLength = 10;
        BlockReasonDFTok: Label 'DF', Locked = true, MaxLength = 10;
        BlockReasonKKTok: Label 'KK', Locked = true, MaxLength = 10;
        BlockReasonLUTok: Label 'LU', Locked = true, MaxLength = 10;
        BlockReasonSZTok: Label 'SZ', Locked = true, MaxLength = 10;

        // ========================================
        // CUSTOMER BLOCK REASON DESCRIPTIONS
        // ========================================
        AllBlockedLbl: Label 'All blocked', MaxLength = 50;
        AllocationAndDeliveryBlockLbl: Label 'Allocation and delivery block', MaxLength = 50;
        DeliveryBlockLbl: Label 'Delivery block', MaxLength = 50;
        LogisticsChangeLbl: Label 'Logistics change', MaxLength = 50;
        NewApplicationLbl: Label 'New application', MaxLength = 50;
        NoBlockLbl: Label 'No Block', MaxLength = 50;
        OrderEntryBlockLbl: Label 'Order entry block', MaxLength = 50;
        PickingProposalBlockedLbl: Label 'Picking proposal blocked', MaxLength = 50;
        PoorPayerLbl: Label 'Poor payer', MaxLength = 50;
        SalesOrderBlockedLbl: Label 'Sales order blocked', MaxLength = 50;
        ShipmentBlockedLbl: Label 'Shipment blocked', MaxLength = 50;
        SmallCustomerLbl: Label 'Small customer', MaxLength = 50;

        // ========================================
        // SALES BONUS CODES
        // ========================================
        SalesBonusAMT1Tok: Label 'AMT1', Locked = true, MaxLength = 10;
        SalesBonusAMT2Tok: Label 'AMT2', Locked = true, MaxLength = 10;
        SalesBonusAMT3Tok: Label 'AMT3', Locked = true, MaxLength = 10;
        SalesBonusPCTG1Tok: Label 'PCTG1', Locked = true, MaxLength = 10;
        SalesBonusPCTG2Tok: Label 'PCTG2', Locked = true, MaxLength = 10;
        SalesBonusPCTG3Tok: Label 'PCTG3', Locked = true, MaxLength = 10;
        SalesBonusPCTG4Tok: Label 'PCTG4', Locked = true, MaxLength = 10;

        // ========================================
        // SALES BONUS DESCRIPTIONS
        // ========================================
        AmountEquals1Lbl: Label 'Amount = 1,00', MaxLength = 30;
        AmountEquals2Lbl: Label 'Amount = 2,00', MaxLength = 30;
        AmountEquals3Lbl: Label 'Amount = 3,00', MaxLength = 30;
        PercentEquals1Lbl: Label 'Percent = 1,00', MaxLength = 30;
        PercentEquals1Point5Lbl: Label 'Percent = 1,50', MaxLength = 30;
        PercentEquals2Lbl: Label 'Percent = 2,00', MaxLength = 30;
        PercentEquals2Point75Lbl: Label 'Percent = 2,75', MaxLength = 30;

        // ========================================
        // SALES ORDER & SHIPMENT
        // ========================================
        LOGTok: Label 'LOG-AUSG', Locked = true, MaxLength = 20;

        // ========================================
        // SHIP-TO ADDRESS CODES
        // ========================================
        ShipToAddr01Tok: Label '01', Locked = true, MaxLength = 10;
        ShipToAddr1Tok: Label '1', Locked = true, MaxLength = 10;

    // ========================================
    // GETTERS: AGENT CODES
    // ========================================

    procedure GetAgent001Tok(): Code[20]
    begin
        exit(Agent001Tok);
    end;

    procedure GetAgent002Tok(): Code[20]
    begin
        exit(Agent002Tok);
    end;

    procedure GetAgent003Tok(): Code[20]
    begin
        exit(Agent003Tok);
    end;

    procedure GetAgent004Tok(): Code[20]
    begin
        exit(Agent004Tok);
    end;

    procedure GetAgent005Tok(): Code[20]
    begin
        exit(Agent005Tok);
    end;

    procedure GetAgent006Tok(): Code[20]
    begin
        exit(Agent006Tok);
    end;

    procedure GetAgent010Tok(): Code[20]
    begin
        exit(Agent010Tok);
    end;

    procedure GetAgent020Tok(): Code[20]
    begin
        exit(Agent020Tok);
    end;

    procedure GetAgent666Tok(): Code[20]
    begin
        exit(Agent666Tok);
    end;

    procedure GetAgent999Tok(): Code[20]
    begin
        exit(Agent999Tok);
    end;

    // ========================================
    // GETTERS: AGENT NAMES
    // ========================================

    procedure GetEsbjergSkindLbl(): Text[50]
    begin
        exit(EsbjergSkindLbl);
    end;

    procedure GetJeanDrescherLbl(): Text[50]
    begin
        exit(JeanDrescherLbl);
    end;

    procedure GetMaximilianBahloLbl(): Text[50]
    begin
        exit(MaximilianBahloLbl);
    end;

    procedure GetMaxMusterLbl(): Text[50]
    begin
        exit(MaxMusterLbl);
    end;

    procedure GetMeyerRolandLbl(): Text[50]
    begin
        exit(MeyerRolandLbl);
    end;

    procedure GetNikolaNikolicLbl(): Text[50]
    begin
        exit(NikolaNikolicLbl);
    end;

    procedure GetOrfanidisVasiliosLbl(): Text[50]
    begin
        exit(OrfanidisVasiliosLbl);
    end;

    procedure GetRolandGrafnerLbl(): Text[50]
    begin
        exit(RolandGrafnerLbl);
    end;

    procedure GetSiegmarJunghansLbl(): Text[50]
    begin
        exit(SiegmarJunghansLbl);
    end;

    procedure GetZentralbearbeitungLbl(): Text[50]
    begin
        exit(ZentralbearbeitungLbl);
    end;

    // ========================================
    // GETTERS: COMMISSION CODES
    // ========================================
    procedure GetCommissionE1Tok(): Code[10]
    begin
        exit(CommissionE1Tok);
    end;

    procedure GetCommissionF1Tok(): Code[10]
    begin
        exit(CommissionF1Tok);
    end;

    procedure GetCommissionN1Tok(): Code[10]
    begin
        exit(CommissionN1Tok);
    end;

    procedure GetCommissionN3Tok(): Code[10]
    begin
        exit(CommissionN3Tok);
    end;

    procedure GetCommissionN4Tok(): Code[10]
    begin
        exit(CommissionN4Tok);
    end;

    procedure GetCommissionN5Tok(): Code[10]
    begin
        exit(CommissionN5Tok);
    end;

    // ========================================
    // GETTERS: COMMISSION DESCRIPTIONS
    // ========================================
    procedure GetAmountLbl(): Text[50]
    begin
        exit(AmountLbl);
    end;

    procedure GetFormulaLbl(): Text[50]
    begin
        exit(FormulaLbl);
    end;

    procedure GetNetTurnover1PctLbl(): Text[50]
    begin
        exit(NetTurnover1PctLbl);
    end;

    procedure GetNetTurnover3PctLbl(): Text[50]
    begin
        exit(NetTurnover3PctLbl);
    end;

    procedure GetNetTurnover4PctLbl(): Text[50]
    begin
        exit(NetTurnover4PctLbl);
    end;

    procedure GetGrossLbl(): Text[50]
    begin
        exit(GrossLbl);
    end;

    // ========================================
    // GETTERS: CUSTOMER BLOCK REASON CODES
    // ===============================================
    // GETTERS: CUSTOMER BLOCK REASON CODES
    // ========================================
    procedure GetBlockReason000Tok(): Code[10]
    begin
        exit(BlockReason000Tok);
    end;

    procedure GetBlockReason001Tok(): Code[10]
    begin
        exit(BlockReason001Tok);
    end;

    procedure GetBlockReason002Tok(): Code[10]
    begin
        exit(BlockReason002Tok);
    end;

    procedure GetBlockReason003Tok(): Code[10]
    begin
        exit(BlockReason003Tok);
    end;

    procedure GetBlockReason004Tok(): Code[10]
    begin
        exit(BlockReason004Tok);
    end;

    procedure GetBlockReason006ORDTok(): Code[10]
    begin
        exit(BlockReason006ORDTok);
    end;

    procedure GetBlockReason007PPPTok(): Code[10]
    begin
        exit(BlockReason007PPPTok);
    end;

    procedure GetBlockReason008SHIPTok(): Code[10]
    begin
        exit(BlockReason008SHIPTok);
    end;

    procedure GetBlockReason999TOTALTok(): Code[10]
    begin
        exit(BlockReason999TOTALTok);
    end;

    procedure GetBlockReasonDFTok(): Code[10]
    begin
        exit(BlockReasonDFTok);
    end;

    procedure GetBlockReasonKKTok(): Code[10]
    begin
        exit(BlockReasonKKTok);
    end;

    procedure GetBlockReasonLUTok(): Code[10]
    begin
        exit(BlockReasonLUTok);
    end;

    procedure GetBlockReasonSZTok(): Code[10]
    begin
        exit(BlockReasonSZTok);
    end;

    // ========================================
    // GETTERS: CUSTOMER BLOCK REASON DESCRIPTIONS
    // ========================================
    procedure GetNoBlockLbl(): Text[50]
    begin
        exit(NoBlockLbl);
    end;

    procedure GetNewApplicationLbl(): Text[50]
    begin
        exit(NewApplicationLbl);
    end;

    procedure GetOrderEntryBlockLbl(): Text[50]
    begin
        exit(OrderEntryBlockLbl);
    end;

    procedure GetAllocationAndDeliveryBlockLbl(): Text[50]
    begin
        exit(AllocationAndDeliveryBlockLbl);
    end;

    procedure GetDeliveryBlockLbl(): Text[50]
    begin
        exit(DeliveryBlockLbl);
    end;

    procedure GetSmallCustomerLbl(): Text[50]
    begin
        exit(SmallCustomerLbl);
    end;

    procedure GetLogisticsChangeLbl(): Text[50]
    begin
        exit(LogisticsChangeLbl);
    end;

    procedure GetPoorPayerLbl(): Text[50]
    begin
        exit(PoorPayerLbl);
    end;

    procedure GetSalesOrderBlockedLbl(): Text[50]
    begin
        exit(SalesOrderBlockedLbl);
    end;

    procedure GetPickingProposalBlockedLbl(): Text[50]
    begin
        exit(PickingProposalBlockedLbl);
    end;

    procedure GetShipmentBlockedLbl(): Text[50]
    begin
        exit(ShipmentBlockedLbl);
    end;

    procedure GetAllBlockedLbl(): Text[50]
    begin
        exit(AllBlockedLbl);
    end;

    // ========================================
    // GETTERS: SALES BONUS CODES
    // ========================================
    procedure GetSalesBonusAMT1Tok(): Code[10]
    begin
        exit(SalesBonusAMT1Tok);
    end;

    procedure GetSalesBonusAMT2Tok(): Code[10]
    begin
        exit(SalesBonusAMT2Tok);
    end;

    procedure GetSalesBonusAMT3Tok(): Code[10]
    begin
        exit(SalesBonusAMT3Tok);
    end;

    procedure GetSalesBonusPCTG1Tok(): Code[10]
    begin
        exit(SalesBonusPCTG1Tok);
    end;

    procedure GetSalesBonusPCTG2Tok(): Code[10]
    begin
        exit(SalesBonusPCTG2Tok);
    end;

    procedure GetSalesBonusPCTG3Tok(): Code[10]
    begin
        exit(SalesBonusPCTG3Tok);
    end;

    procedure GetSalesBonusPCTG4Tok(): Code[10]
    begin
        exit(SalesBonusPCTG4Tok);
    end;

    // ========================================
    // GETTERS: SALES BONUS DESCRIPTIONS
    // ========================================
    procedure GetAmountEquals1Lbl(): Text[30]
    begin
        exit(AmountEquals1Lbl);
    end;

    procedure GetAmountEquals2Lbl(): Text[30]
    begin
        exit(AmountEquals2Lbl);
    end;

    procedure GetAmountEquals3Lbl(): Text[30]
    begin
        exit(AmountEquals3Lbl);
    end;

    procedure GetPercentEquals1Lbl(): Text[30]
    begin
        exit(PercentEquals1Lbl);
    end;

    procedure GetPercentEquals1Point5Lbl(): Text[30]
    begin
        exit(PercentEquals1Point5Lbl);
    end;

    procedure GetPercentEquals2Lbl(): Text[30]
    begin
        exit(PercentEquals2Lbl);
    end;

    procedure GetPercentEquals2Point75Lbl(): Text[30]
    begin
        exit(PercentEquals2Point75Lbl);
    end;

    // ========================================
    // GETTERS: SALES ORDER & SHIPMENT
    // ========================================
    procedure GetLogTok(): Code[20]
    begin
        exit(LOGTok);
    end;

    // ========================================
    // GETTERS: SHIP-TO ADDRESS CODES
    // ========================================
    procedure GetShipToAddr01Tok(): Code[10]
    begin
        exit(ShipToAddr01Tok);
    end;

    procedure GetShipToAddr1Tok(): Code[10]
    begin
        exit(ShipToAddr1Tok);
    end;
}

