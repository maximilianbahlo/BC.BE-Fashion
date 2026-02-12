namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using BeTerna.Fashion.Inventory.ItemFastEntry.Setup;
pageextension 5079313 "P5232602 Purchase Role Center" extends "BET FN Purchaser Role Center"
{

    actions
    {
        addafter("New Item")
        {
            action("BET FN Item Fast Entry")
            {
                ApplicationArea = All;
                Caption = 'Item Fast Entry';
                Image = NewItem;
                RunObject = page "Item Fast Entry";
                RunPageMode = Edit;
                ToolTip = 'Create multiple items quickly by entering only the essential information.';
            }
        }

        addafter("Fashion Setup")
        {
            action("BET FN Item Fast Entry Setup")
            {
                ApplicationArea = All;
                Caption = 'Item Fast Entry Setup';
                Image = Setup;
                RunObject = page "Item Fast Entry Setup";
                ToolTip = 'Set up the Item Fast Entry functionality.';
            }
        }
    }
}