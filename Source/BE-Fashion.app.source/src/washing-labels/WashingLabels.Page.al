page 5079344 "Washing Labels"
{
    // USC 28.07.11 neue Pflegesymbole-Page
    // beterna FD 09.03.17  - #864 Reihenfolgefeld für korrekte Sortierung lt. Textilkennzeichnungsgesetz
    // beterna KWE 25.04.19 - Code-Isolierung: OnInsertRecord - CreateBitmap() entfernt

    Caption = 'Washing Labels';
    PageType = List;
    SourceTable = "Washing Labels";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Picture; Picture)
                {
                }
                field("Washing Type"; "Washing Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Long Text"; "Long Text")
                {
                }
                field("Picture Text"; "Picture Text")
                {
                    Visible = false;
                }
                field(Fontsize; Fontsize)
                {
                    Visible = false;
                }
                field(Width; Width)
                {
                    Visible = false;
                }
                field(Height; Height)
                {
                    Visible = false;
                }
                field(Sequence; Sequence)
                {
                }
            }
            group(Control1117300002)
            {
                ShowCaption = false;
                field(Picture_big; Picture)
                {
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

