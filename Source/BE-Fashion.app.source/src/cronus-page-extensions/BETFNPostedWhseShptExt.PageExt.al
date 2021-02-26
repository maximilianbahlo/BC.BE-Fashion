/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407862 "BET FN Posted Whse Shpt Ext" extends "Posted Whse. Shipment"
{
    layout
    {
        addafter("Whse. Shipment No.")
        {
            field("Destination No."; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
            field("Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Name.';
            }
            field(ShipmentMethodCode; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Code.';
                Editable = false;
            }
            field("Charge forward"; Rec."BET FN Charge Forward")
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
                field("Ship-to Name"; Rec."BET FN Ship To Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                    Editable = false;
                }
                field("Ship-to Name 2"; Rec."BET FN Ship To Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    Editable = false;
                }
                field("Ship-to Address"; Rec."BET FN Ship To Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                    Editable = false;
                }
                field("Ship-to Address 2"; Rec."BET FN Ship To Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    Editable = false;
                }
                field("Ship-to Contact"; Rec."BET FN Ship To Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    Editable = false;
                }
                field("Ship-to Post Code"; Rec."BET FN Ship To Posting Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                    Editable = false;
                }
                field("Ship-to City"; Rec."BET FN Ship To City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                    Editable = false;
                }
                field("Ship-to County"; Rec."BET FN Ship To County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; Rec."BET FN Ship To Cntry Rgn Code")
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
                field("Prepayment Necessary"; Rec."BET FN Prepayment Necessary")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a prepayment is necessary.';
                }
                field("Prepayment Invoice Posted"; Rec."BET FN Prepayment Invoice Pstd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the prepayment invoice was posted.';
                }
                field("Prepayment Invoice No."; Rec."BET FN Prepayment Invoice No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepayment Invoice No.';
                }
                field("Prepayment Cr. Memo Posted"; Rec."BET FN Prepayment Cr Memo Pstd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the the prepayment Credit Memo was posted.';
                }
                field("Prepayment Cr. Memo No."; Rec."BET FN Prepayment Cr Memo No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepayment Cr. Memo No.';
                }
                field("Advance Prepayments"; Rec."BET FN Advance Prepayments")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the prepayment has been made.';
                }
                field("Advance Prepayments from"; Rec."BET FN Advance Prepayments Frm")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies who made the prepayment.';
                    Editable = false;
                }
                field("Advance Prepayments at"; Rec."BET FN Advance Prepayments At")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the prepayment has been made.';
                    Editable = false;
                }
            }
        }

        addfirst(Shipping)
        {
            field("Ship. Consolidation No."; Rec."BET FN Shipment Consoldt No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Consolidation No.';
                Editable = false;
            }
        }

        addafter("Shipping Agent Service Code")
        {
            field("Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
                Editable = false;
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("1 Step Multip. Doc. No."; Rec."BET FN 1MP Document No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "1 Step Multip. Doc. No.".';
                    Editable = false;
                }
            }
            group("2 Step Multipicking")
            {
                Caption = '2 Step Multipicking';
                field("2 Step Multip. Whse. Act. Doc."; Rec."BET FN 2MP Whse Activ Doc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. Whse. Act. Doc.".';
                    Editable = false;
                }
                field("2 Step Multip. P. W. Act. Doc."; Rec."BET FN 2MP Pstd Whse Activ Doc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. P. W. Act. Doc.".';
                    Editable = false;
                }
                field("2 Step Multip. Pick From Bin"; Rec."BET FN 2MP Pick From Bin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. Pick From Bin".';
                    Editable = false;
                }
            }
        }

        addfirst(factboxes)
        {
            part(Control5079207; "BET FN Item Picture Part")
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
            action("BET FN Statistics")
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
                    WhseDocStatistics_LP: Page "BET FN Warehouse Doc Stats";
                begin
                    WhseDocStatistics_LP.SetIsCalledFromPostedDoc(true);
                    WhseDocStatistics_LP.CallCalculateValues(Rec."No.", Database::"Posted Whse. Shipment Header");
                    WhseDocStatistics_LP.RunModal();
                end;
            }
        }

        addafter("Co&mments")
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
                RunPageLink = "Source Type" = CONST(7322),
                                  "Source No." = FIELD("No.");
            }
            action("BET FN Archived Packages")
            {
                ApplicationArea = All;
                Caption = 'Archived Packages';
                Tooltip = 'Archived Packages';
                Image = Archive;
                RunObject = Page "BET FN Package Archive List";
                RunPageLink = "Shipment No." = FIELD("Whse. Shipment No.");
                RunPageView = SORTING("Shipment No.");
            }
            action("BET FN Posted Warehouse Additional Costs")
            {
                ApplicationArea = All;
                Caption = 'Posted Whse. Additional Costs';
                Tooltip = 'Posted Whse. Additional Costs';
                Image = ViewPage;
                RunObject = Page "BET FN Posted Whse Add Cst";
                RunPageLink = "Posted Warehouse Shipment No." = FIELD("No.");
            }
        }

        addfirst(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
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
                        // BEDAV CZ 14.04.16
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Posted Whse. Shipment Header", 0, Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                    end;
                }
            }
        }
    }
}
