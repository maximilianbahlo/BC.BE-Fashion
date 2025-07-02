pageextension 5407906 "BET FN Posted Sales Inv" extends "Posted Sales Invoice"
{
    actions
    {
        addfirst(processing)
        {
            group("BET FN EDI2")
            {
                Caption = 'EDI';
                action("BET FN Create OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT INVOIC';
                    ToolTip = 'Create OUT INVOIC';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
                        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
                    begin
                        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Invoice Header", 0, Rec."No.",
                                        BETFNEDIExportHandler."EDI Document Type"::"OUT INVOIC", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
                    end;
                }
            }
        }

        addafter("&Invoice")
        {
            group("BET FN EDI")
            {
                Caption = 'EDI';
                action("BET FN OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVOIC';
                    ToolTip = 'OUT INVOIC';
                    Image = List;
                    RunObject = page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = const(112),
                                  "Source No." = field("No."),
                                  "Source Subtype" = const(0);
                    RunPageView = sorting("Entry No.");
                }
            }
        }

        addfirst(Category_Process)
        {
            actionref("BET FN Create OUT INVOIC_Promoted"; "BET FN Create OUT INVOIC")
            {
            }
        }

        addafter("BET FN A&rchived Sales Orders_Promoted")
        {
            actionref("BET FN OUT INVOIC_Promoted"; "BET FN OUT INVOIC")
            {
            }
        }
    }
}