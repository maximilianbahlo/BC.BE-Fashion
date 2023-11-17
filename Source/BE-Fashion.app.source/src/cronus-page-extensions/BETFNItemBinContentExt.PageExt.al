/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>

pageextension 5407707 "BET FN Item Bin Content Ext" extends "Item Bin Contents"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#28320 Pending removal - pageextension will be removed in future and it''s replaced with "BET FN Bin Content Ext".';
    ObsoleteTag = '23.0';
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item No. 2.';
            }
            field("BET FN Item Description"; Rec."BET FN Item Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Description.';
            }
        }
        addafter("Variant Code")
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Category Code.';
            }
        }
        addafter("Bin Code")
        {
            field("BET FN Bin Description"; Rec."BET FN Bin Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bin Description.';
            }
        }
        addlast(Control1)
        {
            field("BET FN Last Physical Invt Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Date of the Last Physical Inventory.';
            }
            field("BET FN Last Physical Invt User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the User of the Last Physical Inventory.';
            }
            field("BET FN Last Physical Invt Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Time of the Last Physical Inventory.';
            }
            field("BET FN Registering Date"; Rec."BET FN Registering Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Registering Date.';
            }
        }
    }
}
