page 5407549 "BET FN Vendor Consgt Condition"
{
    ApplicationArea = All;
    Caption = 'Vendor Consignment Condition';
    PageType = List;
    SourceTable = "BET FN Vendor Consgt Condition";
    DelayedInsert = true;
    UsageCategory = None;
    AutoSplitKey = true;
    SourceTableView = sorting("Vendor No.", "Starting Date", "Ending Date");

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the value of the Starting Date field.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the value of the Ending Date field.';
                }
                field("Margin  %"; Rec."Margin  %")
                {
                    ToolTip = 'Specifies the value of the Margin % field.';
                }
                field("Calc Method Fixed Price"; Rec."Calc Method Fixed Price")
                {
                    ToolTip = 'Specifies the value of the Calc Method Fixed Price field.';
                }
                field("Margin incl. VAT"; Rec."Margin incl. VAT")
                {
                    ToolTip = 'Specifies the value of the Margin including VAT field.';
                }
                field("Exclude Discounts"; Rec."Exclude Discounts")
                {
                    ToolTip = 'Specifies the value of the Exclude Discounts field.';
                }
                field("Process End Cust. Returns as"; Rec."Process End Cust. Returns as")
                {
                    ToolTip = 'Specifies the value of the Process End Customer Returns as field.';
                }
            }
        }
    }
}
