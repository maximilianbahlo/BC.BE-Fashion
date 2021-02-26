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
            field("Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
        }

        addafter("No.")
        {
            field("No. 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter(Weight)
        {
            field("Will Be Provided"; Rec."BET FN Will Be Provided")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Will Be Provided.';
            }
            field("Ingredient Vendor No."; Rec."BET FN Ingredient Vendor No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ingredient Vendor No.';
            }
            field("Ingredient Vendor Item No."; Rec."BET FN Ingredient Vend Item No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ingredient Vendor Item No.';
            }
        }
    }
}
