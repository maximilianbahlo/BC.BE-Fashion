page 5232616 "EDI Retail Activities"
{
    // BEDAV USC 19.07.13 OnOpenPage-Trigger
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'EDI Retail Activities';
    PageType = CardPart;
    SourceTable = "EDI Cue";

    layout
    {
        area(content)
        {
            cuegroup(Open)
            {
                Caption = 'Open';
                field("EDI IN PRICAT"; "EDI IN PRICAT")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN PRICAT List";
                }
                field("EDI IN ORDRSP"; "EDI IN ORDRSP")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN ORDRSP List";
                }
                field("EDI IN DESADV"; "EDI IN DESADV")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN DESADV List";
                }
                field("EDI IN INVOIC"; "EDI IN INVOIC")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN INVOIC List";
                }
            }
            cuegroup(Error)
            {
                Caption = 'Error';
                field("EDI IN PRICAT Error"; "EDI IN PRICAT Error")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN PRICAT List";
                }
                field("EDI IN ORDRSP Error"; "EDI IN ORDRSP Error")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN ORDRSP List";
                }
                field("EDI IN DESADV Error"; "EDI IN DESADV Error")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN DESADV List";
                }
                field("EDI IN INVOIC Error"; "EDI IN INVOIC Error")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN INVOIC List";
                }
            }
            cuegroup("To Create")
            {
                Caption = 'To Create';
                field("EDI Export Cont. To Create"; "EDI Export Cont. To Create")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "EDI Export Handler List";
                }
                field("EDI Export Con To Create Error"; "EDI Export Con To Create Error")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "EDI Export Handler List";
                }
            }
            cuegroup("To Export")
            {
                Caption = 'To Export';
                field("EDI Export Cont. To Export"; "EDI Export Cont. To Export")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "EDI Export Handler List";
                }
            }
            cuegroup("Fehler EDI Vorgangsposten")
            {
                Caption = 'Fehler EDI Vorgangsposten';
                field("EDI Event Journal Error"; "EDI Event Journal Error")
                {
                    ApplicationArea = All;
                    Caption = 'EDI Event Journal Entries';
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

