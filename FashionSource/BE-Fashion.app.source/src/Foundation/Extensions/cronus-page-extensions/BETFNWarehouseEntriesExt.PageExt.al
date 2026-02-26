/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079228 "BET FN Warehouse Entries Ext" extends "Warehouse Entries"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
        }

        addafter("Qty. (Base)")
        {
            field("BET FN Remaining Quantity"; Rec."BET FN Remaining Quantity")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#47924 - Not useful anymore since BC14';
                ObsoleteTag = '27.4';
                Visible = false;
            }
            field("BET FN Remaining Quantity Base"; Rec."BET FN Remaining Quantity Base")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#47924 - Not useful anymore since BC14';
                ObsoleteTag = '27.4';
                Visible = false;
            }
            field("BET FN Open"; Rec."BET FN Open")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#47924 - Not useful anymore since BC14';
                ObsoleteTag = '27.4';
                Visible = false;
            }
            field("BET FN Positive"; Rec."BET FN Positive")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#47924 - Not useful anymore since BC14';
                ObsoleteTag = '27.4';
                Visible = false;
            }
        }

        addafter("User ID")
        {
            field("BET FN Source Type Name"; Rec."BET FN Source Type Name")
            {
                ApplicationArea = All;
            }
            field("BET FN To Location Code"; Rec."BET FN To Location Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Registering Time"; Rec."BET FN Registering Time")
            {
                ApplicationArea = All;
            }
        }
    }
}
