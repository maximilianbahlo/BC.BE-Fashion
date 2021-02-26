/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407871 "BET FN Production Journal Ext" extends "Production Journal"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Editable = false;
            }
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Editable = false;
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
                Editable = false;
            }
        }

        addafter(Control1)
        {
            group(Control5079210)
            {
                ShowCaption = false;
            }
        }

        movelast(Control5079210; "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", ShortcutDimCode3, ShortcutDimCode4, ShortcutDimCode5, ShortcutDimCode6, ShortcutDimCode7, ShortcutDimCode8)
    }
}
