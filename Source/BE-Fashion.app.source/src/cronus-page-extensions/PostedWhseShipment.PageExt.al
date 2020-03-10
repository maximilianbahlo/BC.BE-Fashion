pageextension 5407862 "Posted Whse. Shipment Ext" extends "Posted Whse. Shipment"
{
    layout
    {
        addafter("Whse. Shipment No.")
        {
            field("Destination No."; "Destination No.")
            {
            }
            field("Customer Name"; "Customer Name")
            {
            }
            field(ShipmentMethodCode; "Shipment Method Code")
            {
                Editable = false;
            }
            field("Charge forward"; "Charge forward")
            {
                Editable = false;
            }
        }

        addafter(WhseShptLines)
        {
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship-to Name"; "Ship-to Name")
                {
                    Editable = false;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    Editable = false;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    Editable = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    Editable = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    Editable = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    Editable = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    Editable = false;
                }
                field("Ship-to County"; "Ship-to County")
                {
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    Editable = false;
                }
            }
            group(Prepayment)
            {
                Caption = 'Prepayment';
                Editable = false;
                field("Prepayment Necessary"; "Prepayment Necessary")
                {
                }
                field("Prepayment Invoice Posted"; "Prepayment Invoice Posted")
                {
                }
                field("Prepayment Invoice No."; "Prepayment Invoice No.")
                {
                }
                field("Prepayment Cr. Memo Posted"; "Prepayment Cr. Memo Posted")
                {
                }
                field("Prepayment Cr. Memo No."; "Prepayment Cr. Memo No.")
                {
                }
                field("Advance Prepayments"; "Advance Prepayments")
                {
                }
                field("Advance Prepayments from"; "Advance Prepayments from")
                {
                    Editable = false;
                }
                field("Advance Prepayments at"; "Advance Prepayments at")
                {
                    Editable = false;
                }
            }
        }

        addfirst(Shipping)
        {
            field("Ship. Consolidation No."; "Ship. Consolidation No.")
            {
                Editable = false;
            }
        }

        addafter("Shipping Agent Service Code")
        {
            field("Collective Delivery"; "Collective Delivery")
            {
                Editable = false;
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("1 Step Multip. Doc. No."; "1 Step Multip. Doc. No.")
                {
                    Editable = false;
                }
            }
            group("2 Step Multipicking")
            {
                Caption = '2 Step Multipicking';
                field("2 Step Multip. Whse. Act. Doc."; "2 Step Multip. Whse. Act. Doc.")
                {
                    Editable = false;
                }
                field("2 Step Multip. P. W. Act. Doc."; "2 Step Multip. P. W. Act. Doc.")
                {
                    Editable = false;
                }
                field("2 Step Multip. Pick From Bin"; "2 Step Multip. Pick From Bin")
                {
                    Editable = false;
                }
            }
        }

        addfirst(factboxes)
        {
            part(Control5079207; "Item Picture Part")
            {
                Provider = WhseShptLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079208; "Item Replenishment FactBox")
            {
                Provider = WhseShptLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
        }
    }

    actions
    {
        modify(List)
        {
            ShortcutKey = 'Shift+Ctrl+L';
        }

        addafter(List)
        {
            action(Statistics)
            {
                Caption = 'Statistics';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    WhseDocStatistics_LP: Page "Whse. Doc. Statistics";
                begin
                    WhseDocStatistics_LP.SetIsCalledFromPostedDoc(true);
                    WhseDocStatistics_LP.CallCalculateValues("No.", Database::"Posted Whse. Shipment Header");
                    WhseDocStatistics_LP.RunModal();
                end;
            }
        }

        addafter("Co&mments")
        {
            action("OUT DESADV")
            {
                Caption = 'OUT DESADV';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "EDI Export Handler List";
                RunPageLink = "Source Type" = CONST(7322),
                                  "Source No." = FIELD("No.");
            }
            action("Archived Packages")
            {
                Caption = 'Archived Packages';
                Image = Archive;
                RunObject = Page "Package Archive List";
                RunPageLink = "Shipment No." = FIELD("Whse. Shipment No.");
                RunPageView = SORTING("Shipment No.");
            }
            action("Posted Whse. Additional Costs")
            {
                Caption = 'Posted Whse. Additional Costs';
                Image = ViewPage;
                RunObject = Page "Posted Whse. Additional Costs";
                RunPageLink = "Posted Warehouse Shipment No." = FIELD("No.");
            }
        }

        addfirst(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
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
                        // BEDAV CZ 14.04.16
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Posted Whse. Shipment Header", 0, "No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                    end;
                }
            }
        }
    }
}
