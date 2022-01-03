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
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Sample Location"; Rec."Sample Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Location.';
                }
                field("Transfer Location Code"; Rec."Transfer Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Location Code.';
                }
                field("Use Style Card"; Rec."Use Style Card")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Use Style Card.';
                    Visible = false;
                }
                field("Default Item Procedure"; Rec."Default Item Procedure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Item Procedure.';
                }
                field("Washing Labels Font"; Rec."Washing Labels Font")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Washing Labels Font.';
                }
                field("Show Details Page"; Rec."Show Details Page")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Show Details Page.';
                }
                field("Admeas. Scale Tolerance Factor"; Rec."Admeas. Scale Tolerance Factor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Admeas. Scale Tolerance Factor.';
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field(Calculations; Rec.Calculations)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculations.';
                }
                field("Sample Orders"; Rec."Sample Orders")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Orders.';
                }
                field(Collections; Rec.Collections)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collections.';
                }
                field("Production BOM Template"; Rec."Production BOM Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Template.';
                }
                field(Ingredients; Rec.Ingredients)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ingredients.';
                }
                field("Admeasurement Scale Nos."; Rec."Admeasurement Scale Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Admeasurement Scale number-series.';
                }
                field("Prod. Admeasurement Scale Nos."; Rec."Prod. Admeasurement Scale Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prod. Admeasurement Scale number-series.';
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Photo Path.';
                    }
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

