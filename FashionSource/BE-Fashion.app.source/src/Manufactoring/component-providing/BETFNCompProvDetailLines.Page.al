page 5407612 "BET FN Comp.Prov.Detail.Lines"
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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document Line No."; Rec."Document Line No.")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Purch. Comp. Document Line No."; Rec."Purch. Comp. Document Line No.")
                {
                }
                field("Purch. Comp. Document No."; Rec."Purch. Comp. Document No.")
                {
                }
                field("Purch. Comp. Document Type"; Rec."Purch. Comp. Document Type")
                {
                }
                field("Purch. Comp. Line No."; Rec."Purch. Comp. Line No.")
                {
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                }
                field("Direct Provided Qty."; Rec."Direct Provided Qty.")
                {
                }
                field("Transfer Qty. Planned"; Rec."Transfer Qty. Planned")
                {
                }
                field("Transfer Qty. Posted"; Rec."Transfer Qty. Posted")
                {
                }
                field("Posted Quantity"; Rec."Posted Quantity")
                {
                }
                field("Additional Prov. Qty."; Rec."Additional Prov. Qty.")
                {
                }
            }
        }
    }
}