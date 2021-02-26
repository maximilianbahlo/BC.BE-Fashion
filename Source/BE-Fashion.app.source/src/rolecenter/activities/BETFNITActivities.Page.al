/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5407551 "BET FN IT Activities"
{
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    // beterna CLI 07.11.2018 #1235 Initialisierung

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Fashion Cue";

    layout
    {
        area(content)
        {
            cuegroup(NAS)
            {
                Caption = 'NAS';
                field("Job Que Entry Ready"; Rec."Job Que Entry Ready")
                {
                    Tooltip = 'Specifies the value of the Job Que Entry Ready field.';
                    ApplicationArea = All;
                }
                field("Job Que Entry In Process"; Rec."Job Que Entry In Process")
                {
                    Tooltip = 'Specifies the value of the Job Que Entry In Process field.';
                    ApplicationArea = All;
                }
                field("Job Que Entry On Hold"; Rec."Job Que Entry On Hold")
                {
                    Tooltip = 'Specifies the value of the Job Que Entry On Hold field.';
                    ApplicationArea = All;
                }
                field("Job Que Entry Error"; Rec."Job Que Entry Error")
                {
                    Tooltip = 'Specifies the value of the Job Que Entry Error field.';
                    ApplicationArea = All;
                }
            }
            cuegroup(General)
            {
                Caption = 'General';
                field("Active Sessions"; Rec."Active Sessions")
                {
                    Tooltip = 'Specifies the value of the Active Sessions field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Active Session List";
                    LookupPageID = "BET FN Active Session List";
                }
            }
            cuegroup("E-Mail")
            {
                Caption = 'E-Mail';
                field("No. of Open EMail Invoiced"; Rec."No. of Open EMail Invoiced")
                {
                    Tooltip = 'Specifies the value of the No. of Open EMail Invoiced field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Email Document Entries";
                    LookupPageID = "BET FN Email Document Entries";
                }
                field("No. of Open EMail Credit Memo"; Rec."No. of Open EMail Credit Memo")
                {
                    Tooltip = 'Specifies the value of the No. of Open EMail Credit Memo field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Email Document Entries";
                    LookupPageID = "BET FN Email Document Entries";
                }
                field("No. of Errors EMail Invoiced"; Rec."No. of Errors EMail Invoiced")
                {
                    Tooltip = 'Specifies the value of the No. of Errors EMail Invoiced field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Email Document Entries";
                    LookupPageID = "BET FN Email Document Entries";
                }
                field("No. of Errors EMail CrMemo"; Rec."No. of Errors EMail CrMemo")
                {
                    Tooltip = 'Specifies the value of the No. of Errors EMail CrMemo field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Email Document Entries";
                    LookupPageID = "BET FN Email Document Entries";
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
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
        // ...beterna CLI 07.11.2018
    end;
}

