page 5407555 "Webshop Activities"
{
    // BEDAV SF 16.02.16 neuer Stapel Anzahl Fehlerhafte Websbhop Import versuche
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'Webshop Activities';
    PageType = CardPart;
    SourceTable = "Webshop Cue";

    layout
    {
        area(content)
        {
            cuegroup("Master Data")
            {
                Caption = 'Master Data';
                field("No. of Item Release Errors"; "No. of Item Release Errors")
                {
                    Tooltip = 'Specifies the value of the No. of Item Release Errors field.';
                    ApplicationArea = All;
                }
                field("No. of open Webshop Changes"; "No. of open Webshop Changes")
                {
                    Tooltip = 'Specifies the value of the No. of open Webshop Changes field.';
                    ApplicationArea = All;
                }
                field("No.of Error Webshop Import Try"; "No.of Error Webshop Import Try")
                {
                    Tooltip = 'Specifies the value of the No.of Error Webshop Import Try field.';
                    ApplicationArea = All;
                }
            }
            cuegroup("Documents to process")
            {
                Caption = 'Documents to process';
                field("No. Webshop Orders to create"; "No. Webshop Orders to create")
                {
                    Tooltip = 'Specifies the value of the No. Webshop Orders to create field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Webshop Documents";
                }
                field("No. Webshop Res. to create"; "No. Webshop Res. to create")
                {
                    Tooltip = 'Specifies the value of the No. Webshop Res. to create field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Webshop Documents";
                }
                field("No. Webshop Returns to create"; "No. Webshop Returns to create")
                {
                    Tooltip = 'Specifies the value of the No. Webshop Returns to create field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Webshop Documents";
                }
            }
            cuegroup(Documents)
            {
                Caption = 'Documents';
                field("No. of created Webshop Orders"; "No. of created Webshop Orders")
                {
                    Tooltip = 'Specifies the value of the No. of created Webshop Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Webshop Documents Archive";
                }
                field("No. of created Webshop Res."; "No. of created Webshop Res.")
                {
                    Tooltip = 'Specifies the value of the No. of created Webshop Res. field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Webshop Documents Archive";
                }
                field("No. of created Webshop Returns"; "No. of created Webshop Returns")
                {
                    Tooltip = 'Specifies the value of the No. of created Webshop Returns field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Webshop Documents Archive";
                }

                actions
                {
                    action("Webshop Channel Statistic")
                    {
                        ApplicationArea = All;
                        Caption = 'Webshop Channel Statistic';
                        Tooltip = 'Webshop Channel Statistic';
                        RunObject = Page "Sales per Channel an Period";
                    }
                }
            }
            cuegroup("incorrect Documents")
            {
                Caption = 'incorrect Documents';
                field("No. of Errors Webshop Orders"; "No. of Errors Webshop Orders")
                {
                    Tooltip = 'Specifies the value of the No. of Errors Webshop Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Webshop Documents";
                }
                field("No. of Errors Webshop Res."; "No. of Errors Webshop Res.")
                {
                    Tooltip = 'Specifies the value of the No. of Errors Webshop Res. field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Webshop Documents";
                }
                field("No. of Errors Webshop Returns"; "No. of Errors Webshop Returns")
                {
                    Tooltip = 'Specifies the value of the No. of Errors Webshop Returns field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Webshop Documents";
                }
            }
            cuegroup(Contact)
            {
                Caption = 'Contact';
                field("No. Webshop Contacts to create"; "No. Webshop Contacts to create")
                {
                    Tooltip = 'Specifies the value of the No. Webshop Contacts to create field.';
                    ApplicationArea = All;
                }
                field("No. of Errors Webshop Contacts"; "No. of Errors Webshop Contacts")
                {
                    Tooltip = 'Specifies the value of the No. of Errors Webshop Contacts field.';
                    ApplicationArea = All;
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
                ToolTip = 'Set Up Cues';
                Image = Setup;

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

