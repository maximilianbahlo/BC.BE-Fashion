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
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
            field("BET FN Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Name.';
            }
            field("BET FN Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Code.';
                Editable = false;
            }
            field("BET FN Charge Forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Charge is forwarded.';
                Editable = false;
            }
        }

        addafter(WhseShptLines)
        {
            group("BET FN Shipmentaddress")
            {
                Caption = 'Shipment Address';
                field("BET FN Ship To Name"; Rec."BET FN Ship To Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                    Editable = false;
                }
                field("BET FN Ship To Name 2"; Rec."BET FN Ship To Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    Editable = false;
                }
                field("BET FN Ship To Address"; Rec."BET FN Ship To Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                    Editable = false;
                }
                field("BET FN Ship To Address 2"; Rec."BET FN Ship To Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    Editable = false;
                }
                field("BET FN Ship To Contact"; Rec."BET FN Ship To Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    Editable = false;
                }
                field("BET FN Ship To Posting Code"; Rec."BET FN Ship To Posting Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                    Editable = false;
                }
                field("BET FN Ship To City"; Rec."BET FN Ship To City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                    Editable = false;
                }
                field("BET FN Ship To County"; Rec."BET FN Ship To County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                    Editable = false;
                }
                field("BET FN Ship To Cntry Rgn Code"; Rec."BET FN Ship To Cntry Rgn Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
                }
            }
            group("BET FN Receiver Address")
            {
                Caption = 'Receiving Address';
                Editable = false;

                field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving Location Code.';
                }
                field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving Name.';
                }
                field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving Name 2.';
                }
                field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving Address.';
                }
                field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving Address 2.';
                }
                field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving Contact.';
                }
                field("BET FN Receiving Posting Code"; Rec."BET FN Receiving Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving Post Code.';
                }
                field("BET FN Receiving City"; Rec."BET FN Receiving City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving City.';
                }
                field("BET FN Receiving County"; Rec."BET FN Receiving County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving County.';
                }
                field("BET FN Receiving Cntry Rgn Code"; Rec."BET FN Rec. Country/Region")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiving Country/Region Code.';
                }
            }
            group("BET FN Prepayment")
            {
                Caption = 'Prepayment';
                Editable = false;
                field("BET FN Prepayment Necessary"; Rec."BET FN Prepayment Necessary")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a prepayment is necessary.';
                }
                field("BET FN Prepayment Invoice Pstd"; Rec."BET FN Prepayment Invoice Pstd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the prepayment invoice was posted.';
                }
                field("BET FN Prepayment Invoice No"; Rec."BET FN Prepayment Invoice No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepayment Invoice No.';
                }
                field("BET FN Prepayment Cr Memo Pstd"; Rec."BET FN Prepayment Cr Memo Pstd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the the prepayment Credit Memo was posted.';
                }
                field("BET FN Prepayment Cr Memo No"; Rec."BET FN Prepayment Cr Memo No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prepayment Cr. Memo No.';
                }
                field("BET FN Advance Prepayments"; Rec."BET FN Advance Prepayments")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the prepayment has been made.';
                }
                field("BET FN Advance Prepayments Frm"; Rec."BET FN Advance Prepayments Frm")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies who made the prepayment.';
                    Editable = false;
                }
                field("BET FN Advance Prepayments At"; Rec."BET FN Advance Prepayments At")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the prepayment has been made.';
                    Editable = false;
                }
            }
        }

        addfirst(Shipping)
        {
            field("BET FN Shipment Consoldt No"; Rec."BET FN Shipment Consoldt No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Consolidation No.';
                Editable = false;
            }
        }

        addafter("Shipping Agent Service Code")
        {
            field("BET FN Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
                Editable = false;
            }
            group("BET FN 1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("BET FN 1MP Document No"; Rec."BET FN 1MP Document No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "1 Step Multip. Doc. No.".';
                    Editable = false;
                }
            }
            group("BET FN 2 Step Multipicking")
            {
                Caption = '2 Step Multipicking';
                field("BET FN 2MP Whse Activ Doc"; Rec."BET FN 2MP Whse Activ Doc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. Whse. Act. Doc.".';
                    Editable = false;
                }
                field("BET FN 2MP Pstd Whse Activ Doc"; Rec."BET FN 2MP Pstd Whse Activ Doc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. P. W. Act. Doc.".';
                    Editable = false;
                }
                field("BET FN 2MP Pick From Bin"; Rec."BET FN 2MP Pick From Bin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. Pick From Bin".';
                    Editable = false;
                }
            }
        }

        addfirst(factboxes)
        {
            part("BET FN Model Variants FactB"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = not UseAssignedColours;
            }

            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Colour Code" = Field("BET FN Colour");
            }

            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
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
            group("BET FN F&unctions")
            {
                Caption = 'Functions';
                action("BET FN Create OUT DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT DESADV';
                    Tooltip = 'Create OUT DESADV';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                    begin
                        // BEDAV CZ 14.04.16
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Posted Whse. Shipment Header", 0, Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                    end;
                }
                action("BET FN Send in-house collection mail")
                {
                    ApplicationArea = All;
                    Caption = 'Send in-house collection mail';
                    ToolTip = 'Send an e-mail to the customer to inform them that their order is ready to be collected.';
                    Image = SendMail;
                    Visible = Rec."BET FN In-house Collection";

                    trigger OnAction()
                    var
                        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
                    begin
                        BETFNMultiChannelMgt.SendMailInhouseCollection(Rec, true);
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
            actionref("BET FN Statistics_Promoted"; "BET FN Statistics")
            {
            }
            actionref("BET FN OUT DESADV_Promoted"; "BET FN OUT DESADV")
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseAssignedColours: Boolean;
}
