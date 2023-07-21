page 5407585 "BET FN Comp.Prov.Detail.Lines"
{
    ApplicationArea = All;
    Caption = 'Comp.Prov.Detail.Lines';
    PageType = List;
    SourceTable = "BET FN Component Prov Dtl Ln";
    Editable = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document Line No."; Rec."Document Line No.")
                {
                    ToolTip = 'Specifies the value of the Document Line No. field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field("Purch. Comp. Document Line No."; Rec."Purch. Comp. Document Line No.")
                {
                    ToolTip = 'Specifies the value of the Purch. Comp. Document Line No. field.';
                }
                field("Purch. Comp. Document No."; Rec."Purch. Comp. Document No.")
                {
                    ToolTip = 'Specifies the value of the Purch. Comp. Document No. field.';
                }
                field("Purch. Comp. Document Type"; Rec."Purch. Comp. Document Type")
                {
                    ToolTip = 'Specifies the value of the Purch. Comp. Document Type field.';
                }
                field("Purch. Comp. Line No."; Rec."Purch. Comp. Line No.")
                {
                    ToolTip = 'Specifies the value of the Purch. Comp. Line No. field.';
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    ToolTip = 'Specifies the value of the Quantity Provided field.';
                }
            }
        }
    }
}