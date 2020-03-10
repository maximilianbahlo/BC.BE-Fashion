page 5407770 "EDI Export"
{
    Caption = 'EDI Export';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    PopulateAllFields = true;
    SourceTable = "EDI Export Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {

                    trigger OnDrillDown()
                    begin
                        AssistEdit(Rec);
                    end;
                }
                field("Document Type"; "Document Type")
                {
                }
                field(Description; Description)
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Posting Date From"; "Posting Date From")
                {
                }
                field("Posting Date To"; "Posting Date To")
                {
                }
                field("EDI Export Entry Created"; "EDI Export Entry Created")
                {
                    Editable = false;
                }
                group("OUT INVRPT")
                {
                    Visible = "Document Type" = "Document Type"::"OUT INVRPT";
                    field("OUT INVRPT Type"; "OUT INVRPT Type")
                    {
                    }
                    field("OUT INVRPT Document Type"; "OUT INVRPT Document Type")
                    {
                    }
                    field("Inventory Location Code"; "Inventory Location Code")
                    {
                    }
                    field("OUT INVRPT Document No."; "OUT INVRPT Document No.")
                    {
                    }
                    field("Transfer from Location Code"; "Transfer from Location Code")
                    {
                    }
                    field("Transfer To Location Code"; "Transfer To Location Code")
                    {
                    }
                }
                group("OUT SLSRPT")
                {
                    Visible = "Document Type" = "Document Type"::"OUT SLSRPT";
                    field("Location Code"; "Location Code")
                    {
                    }
                    field(Brand; Brand)
                    {
                    }
                }
            }
            part(Control71510; "EDI Export Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Create OUT INVRPT (Manual)")
            {
                Caption = 'Create OUT INVRPT (Manual)';
                Image = NewDocument;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                begin
                    TestField("Document Type", "Document Type"::"OUT INVRPT");
                    EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"EDI Export Header", "Document Type", "No.", EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                end;
            }
            action("Create OUT SLSRPT (Manual)")
            {
                Caption = 'Create OUT SLSRPT (Manual)';
                Image = NewDocument;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                begin
                    TestField("Document Type", "Document Type"::"OUT SLSRPT");
                    EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Purchase Header", "Document Type", "No.", EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                end;
            }
        }
        area(navigation)
        {
            action("OUT Documents")
            {
                Caption = 'OUT Documents';
                Image = Document;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "EDI Export Handler List";
                RunPageLink = "Source Type" = CONST(5407711),
                              "Source Subtype" = FIELD("Document Type"),
                              "Source No." = FIELD("No.");
                RunPageView = SORTING("Source No.", "Source Type", "Source Subtype");
            }
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        TestField("EDI Export Entry Created", false);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        TestField("EDI Export Entry Created", false);
    end;
}

