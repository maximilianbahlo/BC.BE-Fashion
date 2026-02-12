/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079499 "BET FN EDI Event Journal"
{

    ApplicationArea = All;
    Caption = 'EDI Event Journal';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Event Journal";
    UsageCategory = History;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Event Journal" = rm,
                      tabledata "BET FN IN DESADV Header" = r,
                      tabledata "BET FN IN DESADV Header Arch" = r,
                      tabledata "BET FN IN INVOIC Header" = r,
                      tabledata "BET FN IN INVOIC Header Arch" = r,
                      tabledata "BET FN IN INVRPT Header" = r,
                      tabledata "BET FN IN ORDERS Header" = r,
                      tabledata "BET FN IN ORDERS Header Arch" = r,
                      tabledata "BET FN IN ORDRSP Hdr Archive" = r,
                      tabledata "BET FN IN ORDRSP Header" = r,
                      tabledata "BET FN IN PRICAT Header" = r,
                      tabledata "BET FN IN PRICAT Line Archive" = r,
                      tabledata "BET FN IN SLSRPT Header" = r,
                      tabledata "BET FN OUT DESADV Header" = r,
                      tabledata "BET FN OUT INVOIC Header" = r,
                      tabledata "BET FN OUT INVRPT Header" = r,
                      tabledata "BET FN OUT ORDERS Header" = r,
                      tabledata "BET FN OUT ORDRSP Header" = r,
                      tabledata "BET FN OUT PRICAT Header" = r,
                      tabledata "BET FN OUT SLSRPT Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Event No."; Rec."Event No.")
                {
                }
                field("Event Type"; Rec."Event Type")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37711 Pending - replaced by "EventType"';
                    ObsoleteTag = '25.5';
                }
                field(EventType; Rec.EventType)
                {
                }
                field("Event Date"; Rec."Event Date")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37396 Pending - refactor: replaced by "Event Timestamp"';
                    ObsoleteTag = '25.5';
                }
                field("Event Time"; Rec."Event Time")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37396 Pending - refactor: replaced by "Event Timestamp"';
                    ObsoleteTag = '25.5';
                }
                field("Event Timestamp"; Rec."Event Timestamp")
                {
                }
                field("File Name"; Rec."File Name")
                {
                }
                field("Start Time"; Rec."Start Time")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37396 Pending - refactor: replaced by "Start Timestamp"';
                    ObsoleteTag = '25.5';
                }
                field("Start Timestamp"; Rec."Start Timestamp")
                {
                }
                field("End Time"; Rec."End Time")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37396 Pending - refactor: replaced by "End Timestamp"';
                    ObsoleteTag = '25.5';
                }
                field("End Timestamp"; Rec."End Timestamp")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37396 Pending - refactor: replaced by "ErrorText"';
                    ObsoleteTag = '25.5';
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field(ErrorText; Rec.ErrorText)
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field(Finished; Rec.Finished)
                {
                }
                field("Finished By"; Rec."Finished By")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Open Assigned Documents")
            {
                Caption = 'Open assigned Documents';
                ToolTip = 'Open assigned Documents';
                Image = OpenJournal;

                trigger OnAction()
                begin
                    OpenDocuments();
                end;
            }
            action("Open Archived Documents")
            {
                Caption = 'Open archived Documents';
                ToolTip = 'Open archived Documents';
                Image = OpenWorksheet;

                trigger OnAction()
                begin
                    OpenArchivedDocuments();
                end;
            }
            action("Set Error Entries Finished By")
            {
                Caption = 'Set Error Entries Finished By';
                ToolTip = 'Set Error Entries Finished By';
                Image = CompleteLine;

                trigger OnAction()
                var
                    EDIEventJournal_LT: Record "BET FN EDI Event Journal";
                begin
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
                actionref("Open Assigned Documents_Promoted"; "Open Assigned Documents")
                {
                }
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
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
    begin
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
        INDESADVHeaderArchive_LT: Record "BET FN IN DESADV Header Arch";
        ININVOICHeaderArchive_LT: Record "BET FN IN INVOIC Header Arch";
        INORDERSHeaderArchive_LT: Record "BET FN IN ORDERS Header Arch";
        INORDRSPHeaderArchive_LT: Record "BET FN IN ORDRSP Hdr Archive";
        INPRICATLineArchive_LT: Record "BET FN IN PRICAT Line Archive";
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
            Rec."Document Type"::"IN ORDERS":
                begin
                    INORDERSHeaderArchive_LT.Reset();
                    INORDERSHeaderArchive_LT.SetRange("Event No.", Rec."Event No.");
                    Page.RunModal(0, INORDERSHeaderArchive_LT);
                end;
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