/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407818 "BET FN Posted Sales Shpt Ext" extends "Posted Sales Shipment"
{
    layout
    {
        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addlast(Billing)
        {
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field("BET FN Amount"; Rec."BET FN Amount")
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
            group("BET FN EDI")
            {
                Caption = 'EDI';
                action("BET FN OUT DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'OUT DESADV';
                    Tooltip = 'OUT DESADV';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = CONST(110),
                                  "Source No." = FIELD("No."),
                                  "EDI Document Type" = CONST("OUT DESADV");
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
                        // BEDAV CZ 18.04.16
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Shipment Header", 0, Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                    end;
                }
            }
        }
    }
}
