page 5232617 "EDI Whole Sale Activities"
{
    // BEDAV USC 19.07.13 OnOpenPage-Trigger
    // BEDAV BL 18.03.2016 : Layout angepasst
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'EDI Whole Sale Activities';
    PageType = CardPart;
    SourceTable = "EDI Cue";

    layout
    {
        area(content)
        {
            cuegroup(Open)
            {
                Caption = 'Open';
                field("EDI IN ORDERS"; "EDI IN ORDERS")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN ORDERS List";
                }
                field("EDI IN SLSRPT"; "EDI IN SLSRPT")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN SLSRPT List";
                }
                field("EDI IN INVRPT"; "EDI IN INVRPT")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN INVRPT List";
                }
            }
            cuegroup(Error)
            {
                Caption = 'Error';
                field("EDI IN ORDERS Error"; "EDI IN ORDERS Error")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN ORDERS List";
                }
                field("EDI IN SLSRPT Error"; "EDI IN SLSRPT Error")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN SLSRPT List";
                }
                field("EDI IN INVRPT Error"; "EDI IN INVRPT Error")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "IN INVRPT List";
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

