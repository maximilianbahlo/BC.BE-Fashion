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
                }
                field("No. of open Webshop Changes"; "No. of open Webshop Changes")
                {
                }
                field("No.of Error Webshop Import Try"; "No.of Error Webshop Import Try")
                {
                }
            }
            cuegroup("Documents to process")
            {
                Caption = 'Documents to process';
                field("No. Webshop Orders to create"; "No. Webshop Orders to create")
                {
                    DrillDownPageID = "Webshop Documents";
                }
                field("No. Webshop Res. to create"; "No. Webshop Res. to create")
                {
                    DrillDownPageID = "Webshop Documents";
                }
                field("No. Webshop Returns to create"; "No. Webshop Returns to create")
                {
                    DrillDownPageID = "Webshop Documents";
                }
            }
            cuegroup(Documents)
            {
                Caption = 'Documents';
                field("No. of created Webshop Orders"; "No. of created Webshop Orders")
                {
                    DrillDownPageID = "Webshop Documents Archive";
                }
                field("No. of created Webshop Res."; "No. of created Webshop Res.")
                {
                    DrillDownPageID = "Webshop Documents Archive";
                }
                field("No. of created Webshop Returns"; "No. of created Webshop Returns")
                {
                    DrillDownPageID = "Webshop Documents Archive";
                }

                actions
                {
                    action("Webshop Channel Statistic")
                    {
                        Caption = 'Webshop Channel Statistic';
                        RunObject = Page "Sales per Channel an Period";
                    }
                }
            }
            cuegroup("incorrect Documents")
            {
                Caption = 'incorrect Documents';
                field("No. of Errors Webshop Orders"; "No. of Errors Webshop Orders")
                {
                    DrillDownPageID = "Webshop Documents";
                }
                field("No. of Errors Webshop Res."; "No. of Errors Webshop Res.")
                {
                    DrillDownPageID = "Webshop Documents";
                }
                field("No. of Errors Webshop Returns"; "No. of Errors Webshop Returns")
                {
                    DrillDownPageID = "Webshop Documents";
                }
            }
            cuegroup(Contact)
            {
                Caption = 'Contact';
                field("No. Webshop Contacts to create"; "No. Webshop Contacts to create")
                {
                }
                field("No. of Errors Webshop Contacts"; "No. of Errors Webshop Contacts")
                {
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

