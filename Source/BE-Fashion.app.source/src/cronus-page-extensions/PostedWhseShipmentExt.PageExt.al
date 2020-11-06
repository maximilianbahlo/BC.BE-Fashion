/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407862 "Posted Whse. Shipment Ext" extends "Posted Whse. Shipment"
{
    layout
    {
        addafter("Whse. Shipment No.")
        {
            field("Destination No."; "Destination No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
            field("Customer Name"; "Customer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Name.';
            }
            field(ShipmentMethodCode; "Shipment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Code.';
                Editable = false;
            }
            field("Charge forward"; "Charge forward")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Charge is forwarded.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                    Editable = false;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    Editable = false;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                    Editable = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    Editable = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    Editable = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                    Editable = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                    Editable = false;
                }
                field("Ship-to County"; "Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
                }
            }
            group(Prepayment)
            {
                Caption = 'Prepayment';
                Editable = false;
                field("Prepayment Necessary"; "Prepayment Necessary")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a prepayment is necessary.';
                }
                field("Prepayment Invoice Posted"; "Prepayment Invoice Posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the prepayment invoice was posted.';
                }
                field("Prepayment Invoice No."; "Prepayment Invoice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepayment Invoice No.';
                }
                field("Prepayment Cr. Memo Posted"; "Prepayment Cr. Memo Posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the the prepayment Credit Memo was posted.';
                }
                field("Prepayment Cr. Memo No."; "Prepayment Cr. Memo No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepayment Cr. Memo No.';
                }
                field("Advance Prepayments"; "Advance Prepayments")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the prepayment has been made.';
                }
                field("Advance Prepayments from"; "Advance Prepayments from")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies who made the prepayment.';
                    Editable = false;
                }
                field("Advance Prepayments at"; "Advance Prepayments at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the prepayment has been made.';
                    Editable = false;
                }
            }
        }

        addfirst(Shipping)
        {
            field("Ship. Consolidation No."; "Ship. Consolidation No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Consolidation No.';
                Editable = false;
            }
        }

        addafter("Shipping Agent Service Code")
        {
            field("Collective Delivery"; "Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
                Editable = false;
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("1 Step Multip. Doc. No."; "1 Step Multip. Doc. No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "1 Step Multip. Doc. No.".';
                    Editable = false;
                }
            }
            group("2 Step Multipicking")
            {
                Caption = '2 Step Multipicking';
                field("2 Step Multip. Whse. Act. Doc."; "2 Step Multip. Whse. Act. Doc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. Whse. Act. Doc.".';
                    Editable = false;
                }
                field("2 Step Multip. P. W. Act. Doc."; "2 Step Multip. P. W. Act. Doc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. P. W. Act. Doc.".';
                    Editable = false;
                }
                field("2 Step Multip. Pick From Bin"; "2 Step Multip. Pick From Bin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. Pick From Bin".';
                    Editable = false;
                }
            }
        }

        addfirst(factboxes)
        {
            part(Control5079207; "Item Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
            part(Control5079208; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Statistics';
                Tooltip = 'Statistics';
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
                ApplicationArea = All;
                Caption = 'OUT DESADV';
                Tooltip = 'OUT DESADV';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "EDI Export Handler List";
                RunPageLink = "Source Type" = CONST(7322),
                                  "Source No." = FIELD("No.");
            }
            action("Archived Packages")
            {
                ApplicationArea = All;
                Caption = 'Archived Packages';
                Tooltip = 'Archived Packages';
                Image = Archive;
                RunObject = Page "Package Archive List";
                RunPageLink = "Shipment No." = FIELD("Whse. Shipment No.");
                RunPageView = SORTING("Shipment No.");
            }
            action("Posted Whse. Additional Costs")
            {
                ApplicationArea = All;
                Caption = 'Posted Whse. Additional Costs';
                Tooltip = 'Posted Whse. Additional Costs';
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
                        // BEDAV CZ 14.04.16
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Posted Whse. Shipment Header", 0, "No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                    end;
                }
            }
        }
    }
}
