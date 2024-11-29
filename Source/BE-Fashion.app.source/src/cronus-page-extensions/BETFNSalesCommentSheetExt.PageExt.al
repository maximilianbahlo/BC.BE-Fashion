/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407893 "BET FN Sales Comment Sheet Ext" extends "Sales Comment Sheet"
{
    layout
    {
        addafter(Comment)
        {
            field("BET FN Source Document Type"; Rec."BET FN Source Document Type")
            {
                ApplicationArea = All;
                Visible = ControlVisible_G;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Visible = ControlVisible_G;
            }
            field("BET FN Order Confirmation"; Rec."BET FN Order Confirmation")
            {
                ApplicationArea = All;
            }
            field("BET FN Picking Document"; Rec."BET FN Picking Document")
            {
                ApplicationArea = All;
            }
            field("BET FN Delivery Note"; Rec."BET FN Delivery Note")
            {
                ApplicationArea = All;
            }
            field("BET FN Invoice"; Rec."BET FN Invoice")
            {
                ApplicationArea = All;
            }
            field("BET FN Credit Memo"; Rec."BET FN Credit Memo")
            {
                ApplicationArea = All;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."Document Type" in [Rec."Document Type"::Invoice, Rec."Document Type"::"Credit Memo"] then
            ControlVisible_G := true
        else
            ControlVisible_G := false;
    end;

    trigger OnOpenPage()
    begin
        // beterna KWE 02.12.19 OnInit() Trigger not available
        ControlVisible_G := true;
    end;

    var
        ControlVisible_G: Boolean;
}
