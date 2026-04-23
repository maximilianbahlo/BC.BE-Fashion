/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5407551 "BET FN IT Activities"
{

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Fashion Cue";
    Extensible = true;

    layout
    {
        area(Content)
        {
            cuegroup(NAS)
            {
                Caption = 'NAS';
                field("Job Que Entry Ready"; Rec."Job Que Entry Ready")
                {
                    ApplicationArea = All;
                }
                field("Job Que Entry In Process"; Rec."Job Que Entry In Process")
                {
                    ApplicationArea = All;
                }
                field("Job Que Entry On Hold"; Rec."Job Que Entry On Hold")
                {
                    ApplicationArea = All;
                }
                field("Job Que Entry Error"; Rec."Job Que Entry Error")
                {
                    ApplicationArea = All;
                }
            }
            cuegroup(General)
            {
                Caption = 'General';
                field("Active Sessions"; Rec."Active Sessions")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "Concurrent Session List";
                    LookupPageId = "Concurrent Session List";
                }
            }
            cuegroup("E-Mail")
            {
                Caption = 'E-Mail';
                field("No. of Open EMail Invoiced"; Rec."No. of Open EMail Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Email Document Entries";
                    LookupPageId = "BET FN Email Document Entries";
                }
                field("No. of Open EMail Credit Memo"; Rec."No. of Open EMail Credit Memo")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Email Document Entries";
                    LookupPageId = "BET FN Email Document Entries";
                }
                field("No. of Errors EMail Invoiced"; Rec."No. of Errors EMail Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Email Document Entries";
                    LookupPageId = "BET FN Email Document Entries";
                }
                field("No. of Errors EMail CrMemo"; Rec."No. of Errors EMail CrMemo")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Email Document Entries";
                    LookupPageId = "BET FN Email Document Entries";
                }
            }
        }
    }

    actions
    {
        area(Processing)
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
    var
        WMSManagement: Codeunit "WMS Management";
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
        Rec.SetFilter("Location Filter WHS", WMSManagement.GetWarehouseEmployeeLocationFilter(CopyStr(UserId(), 1, 50)));
    end;
}

