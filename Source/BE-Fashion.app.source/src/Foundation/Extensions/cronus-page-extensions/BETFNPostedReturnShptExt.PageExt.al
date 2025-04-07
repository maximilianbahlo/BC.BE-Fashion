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
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Return Shipment Header", 0, Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
                end;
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
