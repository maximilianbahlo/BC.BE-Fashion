page 5138670 "PDM Setup"
{
    // BEDAV USC 21.08.12 Feld "Lookup Page" eingebaut. Dieses steuert, welche Page beim Lookup auf eine Artikelnummer geöffnet wird.
    // BEDAV DAN 22.11.16 div. Pfad-Felder entfernt, da durch FDOC abgelöst
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel Maßtabellen
    // beterna FD 25.07.17  - Einrichtbarer Faktor bei Hervorhebung von Toleranzüberschreitung bei Maßtabellen

    Caption = 'PDM Setup';
    PageType = Card;
    SourceTable = "PDM Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Sample Location"; "Sample Location")
                {
                }
                field("Transfer Location Code"; "Transfer Location Code")
                {
                }
                field("Use Style Card"; "Use Style Card")
                {
                }
                field("Default Item Procedure"; "Default Item Procedure")
                {
                }
                field("Washing Labels Font"; "Washing Labels Font")
                {
                }
                field("Show Details Page"; "Show Details Page")
                {
                }
                field("Admeas. Scale Tolerance Factor"; "Admeas. Scale Tolerance Factor")
                {
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field(Calculations; Calculations)
                {
                }
                field("Sample Orders"; "Sample Orders")
                {
                }
                field(Collections; Collections)
                {
                }
                field("Production BOM Template"; "Production BOM Template")
                {
                }
                field(Ingredients; Ingredients)
                {
                }
                field("Admeasurement Scale Nos."; "Admeasurement Scale Nos.")
                {
                }
                field("Prod. Admeasurement Scale Nos."; "Prod. Admeasurement Scale Nos.")
                {
                }
            }
            group(Path)
            {
                Caption = 'Path';
                group(Photos)
                {
                    Caption = 'Photos';
                    field("Photo Path"; "Photo Path")
                    {
                    }
                }
            }
        }
        area(factboxes)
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

