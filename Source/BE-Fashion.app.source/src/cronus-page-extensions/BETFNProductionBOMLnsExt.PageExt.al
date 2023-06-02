/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407868 "BET FN Production BOM Lns Ext" extends "Production BOM Lines"
{
    layout
    {
        addafter(Type)
        {
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
        }

        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter(Weight)
        {
            field("BET FN Will Be Provided"; Rec."BET FN Will Be Provided")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Will Be Provided.';
            }
            field("BET FN Ingredient Vendor No"; Rec."BET FN Ingredient Vendor No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ingredient Vendor No.';
            }
            field("BET FN Ingredient Vend Item No"; Rec."BET FN Ingredient Vend Item No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ingredient Vendor Item No.';
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."BET FN Base BOM" := true;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."BET FN Base BOM" := true;
    end;

    trigger OnOpenPage()
    begin
        Rec.FilterGroup(6);
        Rec.SetRange("BET FN Base BOM", true);
    end;
}
