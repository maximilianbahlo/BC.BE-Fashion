#if ONPREM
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

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnDrillDown()
                    begin
                        Rec.AssistEdit(Rec);
                    end;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Posting Date From"; Rec."Posting Date From")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date for the Posting Date.';
                }
                field("Posting Date To"; Rec."Posting Date To")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date for Posting Date.';
                }
                field("EDI Export Entry Created"; Rec."EDI Export Entry Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the EDI Export Entry is created.';
                    Editable = false;
                }
                group("OUT INVRPT")
                {
                    Visible = Rec."Document Type" = Rec."Document Type"::"OUT INVRPT";
                    field("OUT INVRPT Type"; Rec."OUT INVRPT Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Type.';
                    }
                    field("OUT INVRPT Document Type"; Rec."OUT INVRPT Document Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Document Type.';
                    }
                    field("Inventory Location Code"; Rec."Inventory Location Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Inventory Location Code.';
                    }
                    field("OUT INVRPT Document No."; Rec."OUT INVRPT Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Document No.';
                    }
                    field("Transfer from Location Code"; Rec."Transfer from Location Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Transfer from Location Code.';
                    }
                    field("Transfer To Location Code"; Rec."Transfer To Location Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Transfer To Location Code.';
                    }
                }
                group("OUT SLSRPT")
                {
                    Visible = Rec."Document Type" = Rec."Document Type"::"OUT SLSRPT";
                    field("Location Code"; Rec."Location Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Code.';
                    }
                    field(Brand; Rec.Brand)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Brand.';
                    }
                }
            }
            part(Control71510; "BET FN EDI Export Subpage")
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Create OUT INVRPT (Manual)';
                Tooltip = 'Create OUT INVRPT (Manual)';
                Image = NewDocument;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    Rec.TestField("Document Type", Rec."Document Type"::"OUT INVRPT");
                    EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"BET FN EDI Export Header", Rec."Document Type", Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                end;
            }
            action("Create OUT SLSRPT (Manual)")
            {
                ApplicationArea = All;
                Caption = 'Create OUT SLSRPT (Manual)';
                Tooltip = 'Create OUT SLSRPT (Manual)';
                Image = NewDocument;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    Rec.TestField("Document Type", Rec."Document Type"::"OUT SLSRPT");
                    // beterna CLI 30.04.2020 #1259...
                    // statt: EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Purchase Header","Document Type","No.",EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT",EDIExportHandler_LT,EDIExportHandler_LT.Status::Create,TRUE,0);
                    EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"BET FN EDI Export Header", Rec."Document Type", Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, TRUE, 0);
                    // ...beterna CLI 30.04.2020
                end;
            }
        }
        area(navigation)
        {
            action("OUT Documents")
            {
                ApplicationArea = All;
                Caption = 'OUT Documents';
                Tooltip = 'OUT Documents';
                Image = Document;
                RunObject = Page "BET FN EDI Export Handler List";
                RunPageLink = "Source Type" = CONST(5407711),
                              "Source Subtype" = FIELD("Document Type"),
                              "Source No." = FIELD("No.");
                RunPageView = SORTING("Source No.", "Source Type", "Source Subtype");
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
#endif