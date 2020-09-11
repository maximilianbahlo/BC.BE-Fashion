page 5232607 "Store Manager Activities"
{
    // Form 9073
    // BEDAV CLI 18.12.15 Drilldown-PageID für Verkäufer und Artikelaktionen hinzugefügt
    // beterna USC 05.07.17 Action "Stapel einrichten" eingebaut (#960)
    //                      CueGroup-Actions korrigiert (RunPageMode Create statt Edit)

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Fashion Cue";

    layout
    {
        area(content)
        {
            cuegroup(Items)
            {
                Caption = 'Items';
                field(Campaigns; Campaigns)
                {
                    Tooltip = 'Specifies the value of the Campaigns field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Campaign List";
                }

                actions
                {
                    action("New Campaign")
                    {
                        ApplicationArea = All;
                        Caption = 'New Campaign';
                        Tooltip = 'New Campaign';
                        RunObject = Page "Campaign Card";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Salesperson)
            {
                Caption = 'Salesperson';
                field(Control5079202; Salesperson)
                {
                    Tooltip = 'Salespersons/Purchasers.';
                    Caption = 'Salespersons/Purchasers.';
                    ApplicationArea = All;
                    DrillDownPageID = "Salespersons/Purchasers";
                }

                actions
                {
                    action("New Salesperson")
                    {
                        ApplicationArea = All;
                        Caption = 'New Salesperson';
                        Tooltip = 'New Salesperson';
                        RunObject = Page "Salesperson/Purchaser Card";
                        RunPageMode = Create;
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Set Up Cues")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Set up the cues (status tiles) related to the role.';

                trigger OnAction()
                var
                    CuesAndKPIs_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Reset();
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}

