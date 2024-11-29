/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
page 5138670 "BET FN PDM Setup"
{
    // BEDAV USC 21.08.12 Feld "Lookup Page" eingebaut. Dieses steuert, welche Page beim Lookup auf eine Artikelnummer geöffnet wird.
    // BEDAV DAN 22.11.16 div. Pfad-Felder entfernt, da durch [fashion-documents] abgelöst
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel Maßtabellen
    // beterna FD 25.07.17  - Einrichtbarer Faktor bei Hervorhebung von Toleranzüberschreitung bei Maßtabellen

    ApplicationArea = All;
    Caption = 'PDM Setup';
    PageType = Card;
    SourceTable = "BET FN PDM Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Sample Location"; Rec."Sample Location")
                {
                }
                field("Transfer Location Code"; Rec."Transfer Location Code")
                {
                }
                field("Use Style Card"; Rec."Use Style Card")
                {
                    Visible = false;
                }
                field("Default Item Procedure"; Rec."Default Item Procedure")
                {
                }
                field("Washing Labels Font"; Rec."Washing Labels Font")
                {
                }
                field("Show Details Page"; Rec."Show Details Page")
                {
                }
                field("Admeas. Scale Tolerance Factor"; Rec."Admeas. Scale Tolerance Factor")
                {
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field(Calculations; Rec.Calculations)
                {
                }
                field("Sample Orders"; Rec."Sample Orders")
                {
                }
                field(Collections; Rec.Collections)
                {
                }
                field("Production BOM Template"; Rec."Production BOM Template")
                {
                }
                field(Ingredients; Rec.Ingredients)
                {
                }
                field("Admeasurement Scale Nos."; Rec."Admeasurement Scale Nos.")
                {
                }
                field("Prod. Admeasurement Scale Nos."; Rec."Prod. Admeasurement Scale Nos.")
                {
                }
            }
            group(Path)
            {
                Caption = 'Path';
                group(Photos)
                {
                    Caption = 'Photos';
                    field("Photo Path"; Rec."Photo Path")
                    {
                    }
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}