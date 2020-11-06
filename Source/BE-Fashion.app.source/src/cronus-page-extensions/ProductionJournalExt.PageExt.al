/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407871 "Production Journal Ext" extends "Production Journal"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Editable = false;
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Editable = false;
            }
            field(Size; Size)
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
