pageextension 5079295 "BET FN Posted Sales Shpt" extends "Posted Sales Shipment"
{
    actions
    {
        addlast(navigation)
        {
            group("BET FN EDI")
            {
                Caption = 'EDI';
                action("BET FN OUT DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'OUT DESADV';
                    ToolTip = 'OUT DESADV';
                    Image = View;
                    RunObject = page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = const(110),
                                  "Source No." = field("No."),
                                  "EDI Document Type" = const("OUT DESADV");
                }
            }
        }

        addafter("F&unctions")
        {
            group("BET FN EDI2")
            {
                Caption = 'EDI';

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
                        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Shipment Header", 0, Rec."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
                    end;
                }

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