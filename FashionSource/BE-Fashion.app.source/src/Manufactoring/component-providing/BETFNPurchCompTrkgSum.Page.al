page 5407843 "BET FN Purch.Comp. Trkg. Sum"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Item Tracking Lines';
    PageType = List;
    SourceTable = "Tracking Specification";
    SourceTableTemporary = true;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Extensible = false;

    layout
    {
        area(Content)
        {
            group(Overview)
            {
                Caption = 'Overview';

                field(ItemNo_G; ItemNo_G)
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item number of the summarized purchase component line.';
                }
                field(Description_G; Description_G)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the summarized purchase component line.';
                }
                field(ProvidedQty_G; ProvidedQty_G)
                {
                    Caption = 'Provided Quantity';
                    ToolTip = 'Specifies the provided quantity of the summarized purchase component line.';
                }
                field(AdditionalProvQty_G; AdditionalProvQty_G)
                {
                    Caption = 'Additional Prov. Qty.';
                    ToolTip = 'Specifies the additional provided quantity of the summarized purchase component line.';
                }
                field(TrackedQty_G; TrackedQty_G)
                {
                    Caption = 'Tracked Quantity';
                    ToolTip = 'Specifies the total tracked quantity shown in the temporary item tracking overview.';
                }
            }
            repeater(Lines)
            {
                field("Lot No."; Rec."Lot No.")
                {
                }
                field("Serial No."; Rec."Serial No.")
                {
                }
                field("Package No."; Rec."Package No.")
                {
                }
                field("Expiration Date"; Rec."Expiration Date")
                {
                }
                field("Warranty Date"; Rec."Warranty Date")
                {
                }
                field("Qty. to Handle"; Rec."Qty. to Handle")
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the tracked quantity for the lot, serial number, or package line.';
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    ToolTip = 'Specifies the tracked quantity in base unit for the lot, serial number, or package line.';
                }
            }
        }
    }

    var
        ItemNo_G: Code[20];
        Description_G: Text[100];
        ProvidedQty_G: Decimal;
        AdditionalProvQty_G: Decimal;
        TrackedQty_G: Decimal;

    procedure SetTrackingSpecification(var TempTrackingSpecification: Record "Tracking Specification" temporary; ItemNo: Code[20]; Description: Text[100]; ProvidedQty: Decimal; AdditionalProvQty: Decimal)
    begin
        ItemNo_G := ItemNo;
        Description_G := Description;
        ProvidedQty_G := ProvidedQty;
        AdditionalProvQty_G := AdditionalProvQty;

        TempTrackingSpecification.Reset();
        TempTrackingSpecification.CalcSums("Qty. to Handle");
        TrackedQty_G := TempTrackingSpecification."Qty. to Handle";

        Rec.Reset();
        Rec.DeleteAll();
        if TempTrackingSpecification.FindSet() then
            repeat
                Rec := TempTrackingSpecification;
                Rec.Insert();
            until TempTrackingSpecification.Next() = 0;
    end;
}