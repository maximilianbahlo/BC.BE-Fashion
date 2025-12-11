namespace BeTerna.Fashion.Demo.Sales;

codeunit 5240954 "Sales Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // ACCOUNT CODES
        // ========================================
        Account8508Tok: Label '8508', Locked = true;
        Account10001Tok: Label '10001', Locked = true;
        Account10200Tok: Label '10200', Locked = true;
        Account10300Tok: Label '10300', Locked = true;
        Account20001Tok: Label '20001', Locked = true;
        Account90000Tok: Label '90000', Locked = true;

        // ========================================
        // AGENT CODES
        // ========================================
        Agent001Tok: Label '001', Locked = true;
        Agent002Tok: Label '002', Locked = true;
        Agent003Tok: Label '003', Locked = true;
        Agent004Tok: Label '004', Locked = true;
        Agent005Tok: Label '005', Locked = true;
        Agent006Tok: Label '006', Locked = true;
        Agent010Tok: Label '010', Locked = true;
        Agent020Tok: Label '020', Locked = true;
        Agent666Tok: Label '666', Locked = true;
        Agent999Tok: Label '999', Locked = true;

        // ========================================
        // AGENT NAMES
        // ========================================
        EsbjergSkindLbl: Label 'Esbjerg Skind';
        JeanDrescherLbl: Label 'Jean Drescher';
        KatarinaCvetkovicLbl: Label 'Katarina Cvetkovic';
        MaxMusterLbl: Label 'Max Muster';
        MeyerRolandLbl: Label 'Meyer Roland';
        NikolaNikolicLbl: Label 'Nikola Nikolic';
        OrfanidisVasiliosLbl: Label 'Orfanidis Vasilios';
        RolandGrafnerLbl: Label 'Roland Grafner';
        SiegmarJunghansLbl: Label 'Siegmar Junghans';
        ZentralbearbeitungLbl: Label 'Zentralbearbeitung';

        // ========================================
        // COMMISSION CODES
        // ========================================
        CommissionE1Tok: Label 'E1', Locked = true;
        CommissionF1Tok: Label 'F1', Locked = true;
        CommissionN1Tok: Label 'N1', Locked = true;
        CommissionN3Tok: Label 'N3', Locked = true;
        CommissionN4Tok: Label 'N4', Locked = true;
        CommissionN5Tok: Label 'N5', Locked = true;

        // ========================================
        // COMMISSION DESCRIPTIONS
        // ========================================
        AmountLbl: Label 'Amount';
        FormulaLbl: Label 'Formula';
        GrossLbl: Label 'Gross';
        NetTurnover1PctLbl: Label 'Net turnover 1%';
        NetTurnover3PctLbl: Label 'Net turnover 3%';
        NetTurnover4PctLbl: Label 'Net turnover 4%';

        // ========================================
        // CUSTOMER BLOCK REASON CODES
        // ========================================
        BlockReason000Tok: Label '000', Locked = true;
        BlockReason001Tok: Label '001', Locked = true;
        BlockReason002Tok: Label '002', Locked = true;
        BlockReason003Tok: Label '003', Locked = true;
        BlockReason004Tok: Label '004', Locked = true;
        BlockReasonDFTok: Label 'DF', Locked = true;
        BlockReasonKKTok: Label 'KK', Locked = true;
        BlockReasonLUTok: Label 'LU', Locked = true;
        BlockReasonSZTok: Label 'SZ', Locked = true;

        // ========================================
        // CUSTOMER BLOCK REASON DESCRIPTIONS
        // ========================================
        AllocationAndDeliveryBlockLbl: Label 'Allocation and delivery block';
        DeliveryBlockLbl: Label 'Delivery block';
        LogisticsChangeLbl: Label 'Logistics change';
        NewApplicationLbl: Label 'New application';
        NoBlockLbl: Label 'No Block';
        OrderEntryBlockLbl: Label 'Order entry block';
        PoorPayerLbl: Label 'Poor payer';
        SmallCustomerLbl: Label 'Small customer';

        // ========================================
        // SALES BONUS CODES
        // ========================================
        SalesBonusAMT1Tok: Label 'AMT1', Locked = true;
        SalesBonusAMT2Tok: Label 'AMT2', Locked = true;
        SalesBonusAMT3Tok: Label 'AMT3', Locked = true;
        SalesBonusPCTG1Tok: Label 'PCTG1', Locked = true;
        SalesBonusPCTG2Tok: Label 'PCTG2', Locked = true;
        SalesBonusPCTG3Tok: Label 'PCTG3', Locked = true;
        SalesBonusPCTG4Tok: Label 'PCTG4', Locked = true;

        // ========================================
        // SALES BONUS DESCRIPTIONS
        // ========================================
        AmountEquals1Lbl: Label 'Amount = 1,00';
        AmountEquals2Lbl: Label 'Amount = 2,00';
        AmountEquals3Lbl: Label 'Amount = 3,00';
        PercentEquals1Lbl: Label 'Percent = 1,00';
        PercentEquals1Point5Lbl: Label 'Percent = 1,50';
        PercentEquals2Lbl: Label 'Percent = 2,00';
        PercentEquals2Point75Lbl: Label 'Percent = 2,75';

        // ========================================
        // SALES ORDER & SHIPMENT
        // ========================================
        LOGTok: Label 'LOG-AUSG', Locked = true;

        // ========================================
        // SHIP-TO ADDRESS CODES
        // ========================================
        ShipToAddr01Tok: Label '01', Locked = true;
        ShipToAddr1Tok: Label '1', Locked = true;


    // ========================================
    // GETTERS: ACCOUNT CODES
    // ========================================

    procedure GetAccount8508Tok(): Code[20]
    begin
        exit(Account8508Tok);
    end;

    procedure GetAccount10001Tok(): Code[20]
    begin
        exit(Account10001Tok);
    end;

    procedure GetAccount10200Tok(): Code[20]
    begin
        exit(Account10200Tok);
    end;

    procedure GetAccount10300Tok(): Code[20]
    begin
        exit(Account10300Tok);
    end;

    procedure GetAccount20001Tok(): Code[20]
    begin
        exit(Account20001Tok);
    end;

    procedure GetAccount90000Tok(): Code[20]
    begin
        exit(Account90000Tok);
    end;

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

    procedure GetKatarinaCvetkovicLbl(): Text[50]
    begin
        exit(KatarinaCvetkovicLbl);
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

