/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5407555 "BET FN WS Activities"
{
    // BEDAV SF 16.02.16 neuer Stapel Anzahl Fehlerhafte Websbhop Import versuche
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'Webshop Activities';
    PageType = CardPart;
    SourceTable = "BET FN WS Cue";

    layout
    {
        area(content)
        {
            cuegroup("Master Data")
            {
                Caption = 'Master Data';
                field("No. of Item Release Errors"; Rec."No. of Item Release Errors")
                {

                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. of Item Release Errors field';
                }
                field("No. of open Webshop Changes"; Rec."No. of open Webshop Changes")
                {

                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. of open Webshop Changes field';
                }
                field("No.of Error Webshop Import Try"; Rec."No.of Error Webshop Import Try")
                {

                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No.of Error Webshop Import Try field';
                }
            }
            cuegroup("Documents to process")
            {
                Caption = 'Documents to process';
                field("No. Webshop Orders to create"; Rec."No. Webshop Orders to create")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN WS Documents";
                    ToolTip = 'Specifies the value of the No. Webshop Orders to create field';
                }
                field("No. Webshop Res. to create"; Rec."No. Webshop Res. to create")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN WS Documents";
                    ToolTip = 'Specifies the value of the No. Webshop Res. to create field';
                }
                field("No. Webshop Returns to create"; Rec."No. Webshop Returns to create")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN WS Documents";
                    ToolTip = 'Specifies the value of the No. Webshop Returns to create field';
                }
            }
            cuegroup(Documents)
            {
                Caption = 'Documents';
                field("No. of created Webshop Orders"; Rec."No. of created Webshop Orders")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN WS Documents Archive";
                    ToolTip = 'Specifies the value of the No. of created Webshop Orders field';
                }
                field("No. of created Webshop Res."; Rec."No. of created Webshop Res.")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN WS Documents Archive";
                    ToolTip = 'Specifies the value of the No. of created Webshop Reservations field';
                }
                field("No. of created Webshop Returns"; Rec."No. of created Webshop Returns")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN WS Documents Archive";
                    ToolTip = 'Specifies the value of the No. of created Webshop Returns field';
                }
            }
            cuegroup("incorrect Documents")
            {
                Caption = 'incorrect Documents';
                field("No. of Errors Webshop Orders"; Rec."No. of Errors Webshop Orders")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN WS Documents";
                    ToolTip = 'Specifies the value of the No. of Errors Webshop Orders field';
                }
                field("No. of Errors Webshop Res."; Rec."No. of Errors Webshop Res.")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN WS Documents";
                    ToolTip = 'Specifies the value of the No. of Errors Webshop Reservations field';
                }
                field("No. of Errors Webshop Returns"; Rec."No. of Errors Webshop Returns")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN WS Documents";
                    ToolTip = 'Specifies the value of the No. of Errors Webshop Returns field';
                }
            }
            cuegroup(Contact)
            {
                Caption = 'Contact';
                field("No. Webshop Contacts to create"; Rec."No. Webshop Contacts to create")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. Webshop Contacts to create field';
                }
                field("No. of Errors Webshop Contacts"; Rec."No. of Errors Webshop Contacts")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. of Errors Webshop Contacts field';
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
            action("Webshop Channel Statistic")
            {
                ApplicationArea = All;
                Caption = 'Webshop Channel Statistic';
                Tooltip = 'Webshop Channel Statistic';
                Image = Statistics;
                RunObject = Page "BET FN Sales Per Chnl And Prd";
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

