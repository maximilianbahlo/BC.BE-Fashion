/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407818 "Posted Sales Shipment Ext" extends "Posted Sales Shipment"
{
    layout
    {
        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addlast(Billing)
        {
            field("Amount (LCY)"; "Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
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
                    ApplicationArea = All;
                    Caption = 'OUT DESADV';
                    Tooltip = 'OUT DESADV';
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
                        // BEDAV CZ 18.04.16
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Shipment Header", 0, "No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                    end;
                }
            }
        }
    }
}
