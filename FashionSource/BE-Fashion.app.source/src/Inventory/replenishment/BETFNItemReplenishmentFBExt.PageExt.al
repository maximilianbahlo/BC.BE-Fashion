pageextension 5079318 "BET FN ItemReplenishmentFB Ext" extends "Item Replenishment FactBox"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN No. 2"; Rec."No. 2")
            {
                ApplicationArea = Planning;
                Caption = 'Item No. 2';
                ToolTip = 'Specifies the number 2 of the item.';
                Visible = false;

                trigger OnDrillDown()
                begin
                    ShowDetails();
                end;
            }
        }
    }

    internal procedure ShowDetails()
    begin
        Page.Run(Page::"Item Card", Rec);
    end;
}