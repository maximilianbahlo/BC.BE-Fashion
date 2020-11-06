/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407868 "Production BOM Lines Ext" extends "Production BOM Lines"
{
    layout
    {
        addafter(Type)
        {
            field("Item Category Code"; "Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
        }

        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter(Weight)
        {
            field("Will Be Provided"; "Will Be Provided")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Will Be Provided.';
            }
            field("Ingredient Vendor No."; "Ingredient Vendor No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ingredient Vendor No.';
            }
            field("Ingredient Vendor Item No."; "Ingredient Vendor Item No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ingredient Vendor Item No.';
            }
        }
    }
}
