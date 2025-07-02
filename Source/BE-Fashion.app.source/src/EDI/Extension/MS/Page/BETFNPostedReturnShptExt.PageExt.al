/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407810 "BET FN Posted Return Shpt Ext" extends "Posted Return Shipment"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        addfirst(processing)
        {
            action("BET FN Create OUT DESADV")
            {
                ApplicationArea = All;
                Caption = 'Create OUT DESADV';
                ToolTip = 'Create OUT DESADV';
                Image = CreateDocument;

                trigger OnAction()
                var
                    BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
                    BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
                begin
                    BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Return Shipment Header", 0, Rec."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
                end;
            }
        }

        addafter(PrintCertificateofSupply)
        {

            action("BET FN OUT DESADV")
            {
                ApplicationArea = All;
                Caption = 'OUT DESADV';
                ToolTip = 'OUT DESADV';
                Image = View;
                RunObject = page "BET FN EDI Export Handler List";
                RunPageLink = "Source Type" = const(6650),
                                  "Source No." = field("No.");
            }
        }

        addfirst(Category_Process)
        {
            actionref("BET FN Create OUT DESADV_Promoted"; "BET FN Create OUT DESADV")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN OUT DESADV_Promoted"; "BET FN OUT DESADV")
            {
            }
        }
    }
}
