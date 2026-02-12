page 5407549 "BET FN Vendor Consgt Condition"
{
    ApplicationArea = All;
    Caption = 'Vendor Consignment Condition';
    PageType = List;
    SourceTable = "BET FN Vendor Consgt Condition";
    DelayedInsert = true;
    UsageCategory = None;
    AutoSplitKey = true;
    Extensible = true;
    SourceTableView = sorting("Vendor No.", "Starting Date", "Ending Date");

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Starting Date"; Rec."Starting Date")
                {
                }
                field("Ending Date"; Rec."Ending Date")
                {
                }
                field("Margin  %"; Rec."Margin  %")
                {
                }
                field("Calc Method Fixed Price"; Rec."Calc Method Fixed Price")
                {
                }
                field("Margin incl. VAT"; Rec."Margin incl. VAT")
                {
                }
                field("Exclude Discounts"; Rec."Exclude Discounts")
                {
                }
                field("Process End Cust. Returns as"; Rec."Process End Cust. Returns as")
                {
                }
            }
        }
    }
}
