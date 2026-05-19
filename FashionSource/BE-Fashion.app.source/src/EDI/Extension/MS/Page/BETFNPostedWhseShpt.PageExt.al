pageextension 5407866 "BET FN Posted Whse Shpt" extends "Posted Whse. Shipment"
{
    actions
    {
        addfirst(processing)
        {
            group("BET FN F&unctions2")
            {
                Caption = 'Functions2';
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
                        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Posted Whse. Shipment Header", 0, Rec."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
                    end;
                }
                action("BET FN OUT DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'OUT DESADV';
                    ToolTip = 'OUT DESADV';
                    Image = View;
                    RunObject = page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = const(7322),
                                  "Source No." = field("No.");
                }
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Create OUT DESADV_Promoted"; "BET FN Create OUT DESADV")
            {
                ObsoleteState = Pending;
                ObsoleteReason = 'This action ref is no longer needed.';
                ObsoleteTag = '28.0';
                Visible = false;
            }
        }

        addafter("BET FN Statistics_Promoted")
        {
            actionref("BET FN OUT DESADV_Promoted"; "BET FN OUT DESADV")
            {
                ObsoleteState = Pending;
                ObsoleteReason = 'This action ref is no longer needed.';
                ObsoleteTag = '28.0';
                Visible = false;
            }
        }


    }

}