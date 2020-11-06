/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407810 "Posted Return Shipment Ext" extends "Posted Return Shipment"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        addafter(PrintCertificateofSupply)
        {
            action("OUT DESADV")
            {
                ApplicationArea = All;
                Caption = 'OUT DESADV';
                Tooltip = 'OUT DESADV';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "EDI Export Handler List";
                RunPageLink = "Source Type" = CONST(6650),
                                  "Source No." = FIELD("No.");
            }
        }

        addfirst(processing)
        {
            action("Create OUT DESADV")
            {
                ApplicationArea = All;
                Caption = 'Create OUT DESADV';
                Tooltip = 'Create OUT DESADV';
                Image = CreateDocument;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                begin
                    EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Return Shipment Header", 0, "No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                end;
            }
        }
    }
}
