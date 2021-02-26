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
                Tooltip = 'OUT DESADV';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN EDI Export Handler List";
                RunPageLink = "Source Type" = CONST(6650),
                                  "Source No." = FIELD("No.");
            }
        }

        addfirst(processing)
        {
            action("BET FN Create OUT DESADV")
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
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Return Shipment Header", 0, Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                end;
            }
        }
    }
}
