page 5407551 "IT Activities"
{
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    // beterna CLI 07.11.2018 #1235 Initialisierung

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Fashion Cue";

    layout
    {
        area(content)
        {
            cuegroup(NAS)
            {
                Caption = 'NAS';
                field("Job Que Entry Ready"; "Job Que Entry Ready")
                {
                }
                field("Job Que Entry In Process"; "Job Que Entry In Process")
                {
                }
                field("Job Que Entry On Hold"; "Job Que Entry On Hold")
                {
                }
                field("Job Que Entry Error"; "Job Que Entry Error")
                {
                }
            }
            cuegroup(General)
            {
                Caption = 'General';
                field("Active Sessions"; "Active Sessions")
                {
                    DrillDownPageID = "Active Session List";
                    LookupPageID = "Active Session List";
                }
            }
            cuegroup("E-Mail")
            {
                Caption = 'E-Mail';
                field("No. of Open EMail Invoiced"; "No. of Open EMail Invoiced")
                {
                    DrillDownPageID = "E - Mail Document Entries";
                    LookupPageID = "E - Mail Document Entries";
                }
                field("No. of Open EMail Credit Memo"; "No. of Open EMail Credit Memo")
                {
                    DrillDownPageID = "E - Mail Document Entries";
                    LookupPageID = "E - Mail Document Entries";
                }
                field("No. of Errors EMail Invoiced"; "No. of Errors EMail Invoiced")
                {
                    DrillDownPageID = "E - Mail Document Entries";
                    LookupPageID = "E - Mail Document Entries";
                }
                field("No. of Errors EMail CrMemo"; "No. of Errors EMail CrMemo")
                {
                    DrillDownPageID = "E - Mail Document Entries";
                    LookupPageID = "E - Mail Document Entries";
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
        // beterna CLI 07.11.2018 #1235...
        Reset();
        if not Get() then begin
            Init();
            Insert();
        end;
        // ...beterna CLI 07.11.2018
    end;
}

