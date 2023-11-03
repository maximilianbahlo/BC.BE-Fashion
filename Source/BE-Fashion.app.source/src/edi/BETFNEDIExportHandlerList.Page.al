/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407768 "BET FN EDI Export Handler List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Export Handler List';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Export Handler";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("EDI Document Type"; Rec."EDI Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Document Type.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Cancel User"; Rec."Cancel User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the cancelling User.';
                }
            }
        }
        area(factboxes)
        {
            part("EDI Error FactBox"; "BET FN EDI Error Codes Assgd")
            {
                ApplicationArea = All;
                Caption = 'EDI Error FactBox';
                SubPageLink = "Source Type" = const(71552),
                              "Source Line No." = field("Entry No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Start Create Documents")
            {
                ApplicationArea = All;
                Caption = 'Create Export Documents';
                Tooltip = 'Create Export Documents';
                Image = CreateDocument;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    Clear(EDIExportMgt_LC);
                    EDIExportHandler_LT.Reset();
                    CurrPage.SetSelectionFilter(EDIExportHandler_LT);
                    EDIExportMgt_LC.StartCalcEntriesForCreate(EDIExportHandler_LT);
                end;
            }
            action("Start Export Documents")
            {
                ApplicationArea = All;
                Caption = 'Export Documents';
                Tooltip = 'Export Documents';
                Image = ExportFile;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    Clear(EDIExportMgt_LC);
                    EDIExportHandler_LT.Reset();
                    CurrPage.SetSelectionFilter(EDIExportHandler_LT);
                    EDIExportMgt_LC.ProcessEntryForExport(EDIExportHandler_LT);
                end;
            }
            action("Delete Export Entries with Errors")
            {
                ApplicationArea = All;
                Caption = 'Delete Export Entries with Error';
                Tooltip = 'Delete Export Entries with Error';
                Image = DeleteQtyToHandle;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    EDIExportHandler_LT.Reset();
                    CurrPage.SetSelectionFilter(EDIExportHandler_LT);

                    Clear(EDIExportMgt_LC);
                    EDIExportMgt_LC.CancelExportEntry(EDIExportHandler_LT);
                end;
            }
        }
        area(navigation)
        {
            action("Assigned Documents")
            {
                ApplicationArea = All;
                Caption = 'Open Assigned Documents';
                Tooltip = 'Open Assigned Documents';
                Image = OpenJournal;

                trigger OnAction()
                begin
                    Clear(EDIExportMgt_GC);
                    EDIExportMgt_GC.OpenDocuments(Rec);
                end;
            }
            action("Source Document")
            {
                ApplicationArea = All;
                Caption = 'Open Source Document';
                Tooltip = 'Open Source Document';
                Image = OpenWorksheet;

                trigger OnAction()
                begin
                    Clear(EDIExportMgt_GC);
                    EDIExportMgt_GC.OpenSourceDocument(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Start Create Documents_Promoted"; "Start Create Documents")
                {
                }
                actionref("Start Export Documents_Promoted"; "Start Export Documents")
                {
                }
                actionref("Assigned Documents_Promoted"; "Assigned Documents")
                {
                }
                actionref("Source Document_Promoted"; "Source Document")
                {
                }
            }
        }
    }

    var
        EDIExportMgt_GC: Codeunit "BET FN EDI Export Mgt";
}