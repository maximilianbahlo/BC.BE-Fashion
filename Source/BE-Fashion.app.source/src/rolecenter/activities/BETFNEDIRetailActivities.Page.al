#if ONPREM
/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232616 "BET FN EDI Retail Activities"
{
    // BEDAV USC 19.07.13 OnOpenPage-Trigger
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'EDI Retail Activities';
    PageType = CardPart;
    SourceTable = "BET FN EDI Cue";

    layout
    {
        area(content)
        {
            cuegroup(Open)
            {
                Caption = 'Open';
                field("EDI IN PRICAT"; Rec."EDI IN PRICAT")
                {
                    Tooltip = 'Specifies the value of the EDI IN PRICAT field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN PRICAT List";
                }
                field("EDI IN ORDRSP"; Rec."EDI IN ORDRSP")
                {
                    Tooltip = 'Specifies the value of the EDI IN ORDRSP field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN ORDRSP List";
                }
                field("EDI IN DESADV"; Rec."EDI IN DESADV")
                {
                    Tooltip = 'Specifies the value of the EDI IN DESADV field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN DESADV List";
                }
                field("EDI IN INVOIC"; Rec."EDI IN INVOIC")
                {
                    Tooltip = 'Specifies the value of the EDI IN INVOIC field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN INVOIC List";
                }
            }
            cuegroup(Error)
            {
                Caption = 'Error';
                field("EDI IN PRICAT Error"; Rec."EDI IN PRICAT Error")
                {
                    Tooltip = 'Specifies the value of the EDI IN PRICAT Error field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN PRICAT List";
                }
                field("EDI IN ORDRSP Error"; Rec."EDI IN ORDRSP Error")
                {
                    Tooltip = 'Specifies the value of the EDI IN ORDRSP Error field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN ORDRSP List";
                }
                field("EDI IN DESADV Error"; Rec."EDI IN DESADV Error")
                {
                    Tooltip = 'Specifies the value of the EDI IN DESADV Error field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN DESADV List";
                }
                field("EDI IN INVOIC Error"; Rec."EDI IN INVOIC Error")
                {
                    Tooltip = 'Specifies the value of the EDI IN INVOIC Error field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN INVOIC List";
                }
            }
            cuegroup("To Create")
            {
                Caption = 'To Create';
                field("EDI Export Cont. To Create"; Rec."EDI Export Cont. To Create")
                {
                    Tooltip = 'Specifies the value of the Export Container to Create field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN EDI Export Handler List";
                }
                field("EDI Export Con To Create Error"; Rec."EDI Export Con To Create Error")
                {
                    Tooltip = 'Specifies the value of the Export Container to Create with Error field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN EDI Export Handler List";
                }
            }
            cuegroup("To Export")
            {
                Caption = 'To Export';
                field("EDI Export Cont. To Export"; Rec."EDI Export Cont. To Export")
                {
                    Tooltip = 'Specifies the value of the Export Container zu exportieren without Error field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN EDI Export Handler List";
                }
            }
            cuegroup("Fehler EDI Vorgangsposten")
            {
                Caption = 'Fehler EDI Vorgangsposten';
                field("EDI Event Journal Error"; Rec."EDI Event Journal Error")
                {
                    Tooltip = 'Specifies the value of the EDI Event Journal Error field.';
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
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
#endif