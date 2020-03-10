page 5407768 "EDI Export Handler List"
{
    Caption = 'EDI Export Handler List';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "EDI Export Handler";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field(Status; Status)
                {
                }
                field("EDI Document Type"; "EDI Document Type")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source Subtype"; "Source Subtype")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Cancel User"; "Cancel User")
                {
                }
            }
        }
        area(factboxes)
        {
            part("EDI Error FactBox"; "EDI Error Codes Assgined")
            {
                Caption = 'EDI Error FactBox';
                SubPageLink = "Source Type" = CONST(71552),
                              "Source Line No." = FIELD("Entry No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Start Create Documents")
            {
                Caption = 'Create Export Documents';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                begin
                    Clear(EDIExportMgt_LC);
                    EDIExportHandler_LT.Reset();
                    CurrPage.SetSelectionFilter(EDIExportHandler_LT);
                    EDIExportMgt_LC.StartCalcEntriesForCreate(EDIExportHandler_LT);
                end;
            }
            action("Start Export Documents")
            {
                Caption = 'Export Documents';
                Image = ExportFile;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                begin
                    Clear(EDIExportMgt_LC);
                    EDIExportHandler_LT.Reset();
                    CurrPage.SetSelectionFilter(EDIExportHandler_LT);
                    EDIExportMgt_LC.ProcessEntryForExport(EDIExportHandler_LT);
                end;
            }
            action("Delete Export Entries with Errors")
            {
                Caption = 'Delete Export Entries with Erorr';
                Image = DeleteQtyToHandle;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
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
                Caption = 'zugehörige Belege öffnen';
                Image = OpenJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(EDIExportMgt_GC);
                    EDIExportMgt_GC.OpenDocuments(Rec);
                end;
            }
            action("Source Document")
            {
                Caption = 'Ursprungsbeleg öffnen';
                Image = OpenWorksheet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(EDIExportMgt_GC);
                    EDIExportMgt_GC.OpenSourceDocument(Rec);
                end;
            }
        }
    }

    var
        EDIExportMgt_GC: Codeunit "EDI Export Mgt.";
}

