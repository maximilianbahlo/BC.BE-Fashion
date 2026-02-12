namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using Microsoft.Foundation.NoSeries;

codeunit 5079395 "IFE Create GTIN Default"
{
    Access = Internal;

    procedure CreateInternalGTINsForItemFastEntryColourSizeRun(var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
        TempItemFastEntryVariant3: Record "Item Fast Entry Variant" temporary;
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NoGTINsToCreateMsg: Label 'There are no GTINs to create.';
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup."GTIN Codes" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("GTIN Codes"));

        TempItemFastEntryVariant.TestField("Colour Code");
        TempItemFastEntryVariant.TestField("Size Run");

        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);
        TempItemFastEntryVariant3.Copy(TempItemFastEntryVariant, true);

        TempItemFastEntryVariant2.Reset();
        TempItemFastEntryVariant2.SetCurrentKey("Primary Key", "Colour Code", "Size Run", "Sequence Size");
        TempItemFastEntryVariant2.SetRange("Primary Key", TempItemFastEntryVariant."Primary Key");
        TempItemFastEntryVariant2.SetRange("Colour Code", TempItemFastEntryVariant."Colour Code");
        TempItemFastEntryVariant2.SetRange("Size Run", TempItemFastEntryVariant."Size Run");
        TempItemFastEntryVariant2.SetRange("GTIN", '');

        if not TempItemFastEntryVariant2.Find('-') then begin
            if GuiAllowed() then
                Message(NoGTINsToCreateMsg);

            exit;
        end;

        repeat
            TempItemFastEntryVariant3 := TempItemFastEntryVariant2;
            TempItemFastEntryVariant3.GTIN := BETFNCreateVrntsAndMore.CreateNewGTIN(CopyStr(NoSeries.GetNextNo(BETFNFashionSetup."GTIN Codes"), 1, 12));
            TempItemFastEntryVariant3."Internal GTIN Created" := true;
            TempItemFastEntryVariant3.Modify();
        until TempItemFastEntryVariant2.Next() = 0;
    end;
}