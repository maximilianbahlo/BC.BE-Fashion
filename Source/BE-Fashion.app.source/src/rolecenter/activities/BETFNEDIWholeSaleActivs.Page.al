#if ONPREM
/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232617 "BET FN EDI Whole Sale Activs"
{
    // BEDAV USC 19.07.13 OnOpenPage-Trigger
    // BEDAV BL 18.03.2016 : Layout angepasst
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'EDI Whole Sale Activities';
    PageType = CardPart;
    SourceTable = "BET FN EDI Cue";

    layout
    {
        area(content)
        {
            cuegroup(Open)
            {
                Caption = 'Open';
                field("EDI IN ORDERS"; Rec."EDI IN ORDERS")
                {
                    Tooltip = 'Specifies the value of the EDI IN ORDERS field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN ORDERS List";
                }
                field("EDI IN SLSRPT"; Rec."EDI IN SLSRPT")
                {
                    Tooltip = 'Specifies the value of the EDI IN SLSRPT field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN SLSRPT List";
                }
                field("EDI IN INVRPT"; Rec."EDI IN INVRPT")
                {
                    Tooltip = 'Specifies the value of the EDI IN INVRPT field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN INVRPT List";
                }
            }
            cuegroup(Error)
            {
                Caption = 'Error';
                field("EDI IN ORDERS Error"; Rec."EDI IN ORDERS Error")
                {
                    Tooltip = 'Specifies the value of the EDI IN ORDERS Error field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN ORDERS List";
                }
                field("EDI IN SLSRPT Error"; Rec."EDI IN SLSRPT Error")
                {
                    Tooltip = 'Specifies the value of the EDI IN SLSRPT Error field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN SLSRPT List";
                }
                field("EDI IN INVRPT Error"; Rec."EDI IN INVRPT Error")
                {
                    Tooltip = 'Specifies the value of the EDI IN INVRPT Error field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN IN INVRPT List";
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