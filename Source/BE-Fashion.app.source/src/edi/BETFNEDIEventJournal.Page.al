/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079499 "BET FN EDI Event Journal"
{
    // BEDAV OL CZ 21.01.15 "Document Type" hinzugefügt
    // BEDAV BL 27.05.2016 "Open Archived Documents" IN ORDERS zugefügt

    ApplicationArea = All;
    Caption = 'EDI Event Journal';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Event Journal";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Event Type"; Rec."Event Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Type.';
                }
                field("Event Date"; Rec."Event Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Date.';
                }
                field("Event Time"; Rec."Event Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Time.';
                    Visible = false;
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Time.';
                    Visible = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field(Finished; Rec.Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';
                }
                field("Finished By"; Rec."Finished By")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has finished the process.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Öffne zugeh. Belege")
            {
                ApplicationArea = All;
                Caption = 'Open assigned Documents';
                Tooltip = 'Open assigned Documents';
                Image = OpenJournal;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22604 Pending removal - action will be replaced by new action Open Assigned Documents';
                ObsoleteTag = '21.3';

                trigger OnAction()
                begin
                    // BEDAV OL CZ 21.01.15
                    OpenDocuments();
                end;
            }
            action("Open Assigned Documents")
            {
                ApplicationArea = All;
                Caption = 'Open assigned Documents';
                Tooltip = 'Open assigned Documents';
                Image = OpenJournal;

                trigger OnAction()
                begin
                    // BEDAV OL CZ 21.01.15
                    OpenDocuments();
                end;
            }
            action("Öffne archivierte Belege")
            {
                ApplicationArea = All;
                Caption = 'Open archived Documents';
                Tooltip = 'Open archived Documents';
                Image = OpenWorksheet;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22604 Pending removal - action will be replaced by new action Open Archived Documents';
                ObsoleteTag = '21.3';

                trigger OnAction()
                begin
                    // BEDAV OL CZ 21.01.15
                    OpenArchivedDocuments();
                end;
            }
            action("Open Archived Documents")
            {
                ApplicationArea = All;
                Caption = 'Open archived Documents';
                Tooltip = 'Open archived Documents';
                Image = OpenWorksheet;

                trigger OnAction()
                begin
                    // BEDAV OL CZ 21.01.15
                    OpenArchivedDocuments();
                end;
            }
            action("Set Error Entries Finished By")
            {
                ApplicationArea = All;
                Caption = 'Set Error Entries Finished By';
                Tooltip = 'Set Error Entries Finished By';
                Image = CompleteLine;

                trigger OnAction()
                var
                    EDIEventJournal_LT: Record "BET FN EDI Event Journal";
                begin
                    // BEDAV OL CZ 30.03.15
                    EDIEventJournal_LT.Reset();
                    CurrPage.SetSelectionFilter(EDIEventJournal_LT);
                    if not EDIEventJournal_LT.IsEmpty() then begin
                        EDIEventJournal_LT.ModifyAll(Finished, true);
                        EDIEventJournal_LT.ModifyAll("Finished By", UserId());
                    end;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
#pragma warning disable AL0432
                actionref("Öffne zugeh. Belege_Promoted"; "Öffne zugeh. Belege")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22604 Pending removal - action will be replaced by new action Open Assigned Documents';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("Open Assigned Documents_Promoted"; "Open Assigned Documents")
                {
                }
#pragma warning disable AL0432
                actionref("Öffne archivierte Belege_Promoted"; "Öffne archivierte Belege")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22604 Pending removal - action will be replaced by new action Open Archived Documents';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("Open Archived Documents_Promoted"; "Open Archived Documents")
                {
                }
                actionref("Set Error Entries Finished By_Promoted"; "Set Error Entries Finished By")
                {
                }
            }
        }
    }

    procedure OpenDocuments()
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
    begin
        // BEDAV OL CZ 21.01.15
        case Rec."Document Type" of
            Rec."Document Type"::"IN PRICAT":
                begin
                    INPRICATHeader_LT.Reset();
                    INPRICATHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INPRICATHeader_LT);
                end;
            Rec."Document Type"::"IN ORDERS":
                begin
                    INORDERSHeader_LT.Reset();
                    INORDERSHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INORDERSHeader_LT);
                end;
            Rec."Document Type"::"IN ORDRSP":
                begin
                    INORDRSPHeader_LT.Reset();
                    INORDRSPHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INORDRSPHeader_LT);
                end;
            Rec."Document Type"::"IN DESADV":
                begin
                    INDESADVHeader_LT.Reset();
                    INDESADVHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INDESADVHeader_LT);
                end;
            Rec."Document Type"::"IN SLSRPT":
                begin
                    INSLSRPTHeader_LT.Reset();
                    INSLSRPTHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INSLSRPTHeader_LT);
                end;
            Rec."Document Type"::"IN INVRPT":
                begin
                    ININVRPTHeader_LT.Reset();
                    ININVRPTHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, ININVRPTHeader_LT);
                end;
            Rec."Document Type"::"IN INVOIC":
                begin
                    ININVOICHeader_LT.Reset();
                    ININVOICHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, ININVOICHeader_LT);
                end;

            Rec."Document Type"::"OUT PRICAT":
                begin
                    OUTPRICATHeader_LT.Reset();
                    OUTPRICATHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, OUTPRICATHeader_LT);
                end;
            Rec."Document Type"::"OUT ORDERS":
                begin
                    OUTORDERSHeader_LT.Reset();
                    OUTORDERSHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, OUTORDERSHeader_LT);
                end;
            Rec."Document Type"::"OUT ORDRSP":
                begin
                    OUTORDRSPHeader_LT.Reset();
                    OUTORDRSPHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, OUTORDRSPHeader_LT);
                end;
            Rec."Document Type"::"OUT DESADV":
                begin
                    OUTDESADVHeader_LT.Reset();
                    OUTDESADVHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, OUTDESADVHeader_LT);
                end;
            Rec."Document Type"::"OUT SLSRPT":
                begin
                    OUTSLSRPTHeader_LT.Reset();
                    OUTSLSRPTHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, OUTSLSRPTHeader_LT);
                end;
            Rec."Document Type"::"OUT INVRPT":
                begin
                    OUTINVRPTHeader_LT.Reset();
                    OUTINVRPTHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, OUTINVRPTHeader_LT);
                end;
            Rec."Document Type"::"OUT INVOIC":
                begin
                    OUTINVOICHeader_LT.Reset();
                    OUTINVOICHeader_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, OUTINVOICHeader_LT);
                end;
            else
                OnOpenDocumentsElseCase(Rec);
        end;
    end;

    procedure OpenArchivedDocuments()
    var
        INPRICATLineArchive_LT: Record "BET FN IN PRICAT Line Archive";
        INORDRSPHeaderArchive_LT: Record "BET FN IN ORDRSP Hdr Archive";
        INDESADVHeaderArchive_LT: Record "BET FN IN DESADV Header Arch";
        ININVOICHeaderArchive_LT: Record "BET FN IN INVOIC Header Arch";
        INORDERSHeaderArchive_LT: Record "BET FN IN ORDERS Header Arch";
    begin
        case Rec."Document Type" of
            Rec."Document Type"::"IN PRICAT":
                begin
                    INPRICATLineArchive_LT.Reset();
                    INPRICATLineArchive_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INPRICATLineArchive_LT);
                end;
            Rec."Document Type"::"IN ORDRSP":
                begin
                    INORDRSPHeaderArchive_LT.Reset();
                    INORDRSPHeaderArchive_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INORDRSPHeaderArchive_LT);
                end;
            Rec."Document Type"::"IN DESADV":
                begin
                    INDESADVHeaderArchive_LT.Reset();
                    INDESADVHeaderArchive_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INDESADVHeaderArchive_LT);
                end;
            // BEDAV BL 27.05.2016 ...
            Rec."Document Type"::"IN ORDERS":
                begin
                    INORDERSHeaderArchive_LT.Reset();
                    INORDERSHeaderArchive_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INORDERSHeaderArchive_LT);
                end;
            // ... BEDAV BL 27.05.2016
            /*
              "Document Type"::"IN SLSRPT":
                BEGIN
                  INSLSRPTHeaderArchive_LT.Reset();
                  INSLSRPTHeaderArchive_LT.SetRange("Event No.","Event No.");
                  Page.RunModal(0,INSLSRPTHeaderArchive_LT);
                end;
              "Document Type"::"IN INVRPT":
                BEGIN
                  ININVRPTHeaderArchive_LT.Reset();
                  ININVRPTHeaderArchive_LT.SetRange("Event No.","Event No.");
                  Page.RunModal(0,ININVRPTHeaderArchive_LT);
                end;
            */
            Rec."Document Type"::"IN INVOIC":
                begin
                    ININVOICHeaderArchive_LT.Reset();
                    ININVOICHeaderArchive_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, ININVOICHeaderArchive_LT);
                end;

            else
                OnOpenArchivedDocumentsElseCase(Rec);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnOpenDocumentsElseCase(BETFNEDIEventJournal: Record "BET FN EDI Event Journal")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnOpenArchivedDocumentsElseCase(BETFNEDIEventJournal: Record "BET FN EDI Event Journal")
    begin
    end;
}