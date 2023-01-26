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
                    Editable = FieldsEditable;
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
                    Editable = FieldsEditable;
                }
                field("Margin incl. VAT"; Rec."Margin incl. VAT")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Margin including VAT field.';
                    Editable = FieldsEditable;
                }
                field("Exclude Discounts"; Rec."Exclude Discounts")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Exclude Discounts field.';
                    Editable = FieldsEditable;
                }
                field("Process End Cust. Returns as"; Rec."Process End Cust. Returns as")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Process End Customer Returns as field.';
                    Editable = FieldsEditable;
                }
            }
        }
    }

    var
        FieldsEditable: Boolean;

    trigger OnAfterGetCurrRecord()
    begin
        if (Rec."Starting Date" <= WorkDate()) and (Rec."Starting Date" <> 0D) and (WorkDate() <= Rec."Ending Date") and (Rec."Ending Date" <> 0D) then
            FieldsEditable := false
        else
            FieldsEditable := true;
    end;
}
