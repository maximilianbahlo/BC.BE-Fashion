/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407770 "BET FN EDI Export"
{

    Caption = 'EDI Export';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    PopulateAllFields = true;
    SourceTable = "BET FN EDI Export Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Export Handler" = r;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    trigger OnDrillDown()
                    begin
                        Rec.AssistEdit(Rec);
                    end;
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Posting Date From"; Rec."Posting Date From")
                {
                }
                field("Posting Date To"; Rec."Posting Date To")
                {
                }
                field("EDI Export Entry Created"; Rec."EDI Export Entry Created")
                {
                    Editable = false;
                }
                group("OUT INVRPT")
                {
                    Visible = Rec."Document Type" = Rec."Document Type"::"OUT INVRPT";
                    field("OUT INVRPT Type"; Rec."OUT INVRPT Type")
                    {
                    }
                    field("OUT INVRPT without Entries"; Rec."OUT INVRPT without Entries")
                    {
                    }
                    field("OUT INVRPT Document Type"; Rec."OUT INVRPT Document Type")
                    {
                    }
                    field("Inventory Location Code"; Rec."Inventory Location Code")
                    {
                    }
                    field("OUT INVRPT Document No."; Rec."OUT INVRPT Document No.")
                    {
                    }
                    field("Transfer from Location Code"; Rec."Transfer from Location Code")
                    {
                    }
                    field("Transfer To Location Code"; Rec."Transfer To Location Code")
                    {
                    }
                }
                group("OUT SLSRPT")
                {
                    Visible = Rec."Document Type" = Rec."Document Type"::"OUT SLSRPT";
                    field("Location Code"; Rec."Location Code")
                    {
                    }
                    field(Brand; Rec.Brand)
                    {
                    }
                }
            }
            part(Control71510; "BET FN EDI Export Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Create OUT INVRPT (Manual)")
            {
                Caption = 'Create OUT INVRPT (Manual)';
                ToolTip = 'Create OUT INVRPT (Manual)';
                Image = NewDocument;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    Rec.TestField("Document Type", Rec."Document Type"::"OUT INVRPT");
#pragma warning disable AL0603 // #37758: Source Subtype will be worked on the future.
                    EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"BET FN EDI Export Header", Rec."Document Type", Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
#pragma warning restore AL0603
                end;
            }
            action("Create OUT SLSRPT (Manual)")
            {
                Caption = 'Create OUT SLSRPT (Manual)';
                ToolTip = 'Create OUT SLSRPT (Manual)';
                Image = NewDocument;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    Rec.TestField("Document Type", Rec."Document Type"::"OUT SLSRPT");
                    // statt: EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Purchase Header","Document Type","No.",EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT",EDIExportHandler_LT,EDIExportHandler_LT.Status::Create,true,0);
#pragma warning disable AL0603 // #37758: Source Subtype will be worked on the future.
                    EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"BET FN EDI Export Header", Rec."Document Type", Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
#pragma warning restore AL0603
                end;
            }
        }
        area(Navigation)
        {
            action("OUT Documents")
            {
                Caption = 'OUT Documents';
                ToolTip = 'OUT Documents';
                Image = Document;
                RunObject = page "BET FN EDI Export Handler List";
                RunPageLink = "Source Type" = const(5407711),
#pragma warning disable AL0603 // #37758: Source Subtype will be worked on the future.
                              "Source Subtype" = field("Document Type"),
#pragma warning restore AL0603
                              "Source No." = field("No.");
                RunPageView = sorting("Source No.", "Source Type", "Source Subtype");
            }
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        Rec.TestField("EDI Export Entry Created", false);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        Rec.TestField("EDI Export Entry Created", false);
    end;
}