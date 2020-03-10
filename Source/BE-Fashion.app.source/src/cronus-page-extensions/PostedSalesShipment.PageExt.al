pageextension 5407818 "Posted Sales Shipment Ext" extends "Posted Sales Shipment"
{
    layout
    {
        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
        }

        addlast(Billing)
        {
            field("Amount (LCY)"; "Amount (LCY)")
            {
            }
            field(Amount; Amount)
            {
            }
        }
    }

    actions
    {
        addlast(navigation)
        {
            group(EDI)
            {
                Caption = 'EDI';
                action("OUT DESADV")
                {
                    Caption = 'OUT DESADV';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "EDI Export Handler List";
                    RunPageLink = "Source Type" = CONST(110),
                                  "Source No." = FIELD("No."),
                                  "EDI Document Type" = CONST("OUT DESADV");
                }
            }
        }

        addafter("F&unctions")
        {
            group(Action5079201)
            {
                Caption = 'EDI';
                action("Create OUT DESADV")
                {
                    Caption = 'Create OUT DESADV';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        EDIExportHandler_LT: Record "EDI Export Handler";
                        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                    begin
                        // BEDAV CZ 18.04.16
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Shipment Header", 0, "No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                    end;
                }
            }
        }
    }
}
