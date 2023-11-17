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
                ToolTip = 'Specifies the Shipment Method Description.';
            }
        }

        addlast(Billing)
        {
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Amount (LCY).';
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Amount.';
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
                        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                    begin
                        // BEDAV CZ 18.04.16
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Shipment Header", 0, Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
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
