/// <summary>
/// [washing-labels]
/// Modules: 
/// </summary>
page 5079344 "BET FN Washing Labels"
{
    // USC 28.07.11 neue Pflegesymbole-Page
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz
    // beterna KWE 25.04.19 - Code-Isolierung: OnInsertRecord - CreateBitmap() entfernt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Washing Labels';
    PageType = List;
    SourceTable = "BET FN Washing Labels";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Picture; Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field("Washing Type"; "Washing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Washing Type.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Long Text"; "Long Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Long Text.';
                }
                field("Picture Text"; "Picture Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture Text.';
                    Visible = false;
                }
                field(Fontsize; Fontsize)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fontsize.';
                    Visible = false;
                }
                field(Width; Width)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Width.';
                    Visible = false;
                }
                field(Height; Height)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Height.';
                    Visible = false;
                }
                field(Sequence; Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
            }
            group(Control1117300002)
            {
                ShowCaption = false;
                field(Picture_big; Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        TransferFields(xRec, false);
        Description := '';
        "Long Text" := '';
        "Picture Text" := '';
    end;
}

