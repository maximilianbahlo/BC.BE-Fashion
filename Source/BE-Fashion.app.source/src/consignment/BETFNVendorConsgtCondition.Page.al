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
        area(content)
        {
            repeater(General)
            {
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Starting Date field.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ending Date field.';
                }
                field("Margin  %"; Rec."Margin  %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Margin % field.';
                }
                field("Margin incl. VAT"; Rec."Margin incl. VAT")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Margin including VAT field.';
                }
                field("Exclude Discounts"; Rec."Exclude Discounts")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Exclude Discounts field.';
                }
                field("Process End Cust. Returns as"; Rec."Process End Cust. Returns as")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Process End Customer Returns as field.';
                }
            }
        }
    }
}
