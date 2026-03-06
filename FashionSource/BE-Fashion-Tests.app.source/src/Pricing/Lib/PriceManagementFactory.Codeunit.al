namespace BeTerna.Fashion.Test.Pricing;

codeunit 92131 PriceManagementFactory
{
    Access = Public;

    /// <summary>
    /// Create Price Management Header
    /// </summary>
    /// <param name="BETFNPriceMgtHeader"></param>
    /// <param name="RedDate"></param>
    /// <param name="CustPriceGroupCode"></param>
    procedure CreatePriceManagementHeader(var BETFNPriceMgtHeader: Record "BET FN Price Mgt Header"; RedDate: Date; CustPriceGroupCode: Code[10])
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNPriceMgtHeader.Init();
        BETFNPriceMgtHeader."No." := '';
        BETFNPriceMgtHeader.Insert(true);
        if RedDate <> 0D then
            BETFNPriceMgtHeader.Validate("Reduction Date", RedDate)
        else
            BETFNPriceMgtHeader.Validate("Reduction Date", WorkDate());
        if CustPriceGroupCode <> '' then
            BETFNPriceMgtHeader.Validate("Customer Price Group", CustPriceGroupCode)
        else
            BETFNPriceMgtHeader.Validate("Customer Price Group", BETFNHelpersSetup.GetRetailPriceGroup());
        BETFNPriceMgtHeader.Modify();
    end;

    /// <summary>
    /// Create price management line
    /// </summary>
    /// <param name="BETFNPriceMgtHeader"></param>
    /// <param name="BETFNPriceMgtLine"></param>
    /// <param name="ItemNo"></param>
    procedure CreatePriceManagementLine(BETFNPriceMgtHeader: Record "BET FN Price Mgt Header"; var BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; ItemNo: Code[20])
    var
        ExistPriceManagementLine: Record "BET FN Price Mgt Line";
        NextLineNo: Integer;
    begin
        ExistPriceManagementLine.Reset();
        ExistPriceManagementLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
        if ExistPriceManagementLine.FindLast() then
            NextLineNo := ExistPriceManagementLine."Line No." + 10000
        else
            NextLineNo := 10000;

        BETFNPriceMgtLine.Init();
        BETFNPriceMgtLine."Document No." := BETFNPriceMgtHeader."No.";
        BETFNPriceMgtLine."Line No." := NextLineNo;
        BETFNPriceMgtLine.Validate("Item No.", ItemNo);
        BETFNPriceMgtLine.Insert(true);
    end;
}
