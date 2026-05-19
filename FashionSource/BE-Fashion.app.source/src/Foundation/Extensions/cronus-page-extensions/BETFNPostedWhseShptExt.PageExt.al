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
            }
            field("BET FN Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
            field("BET FN Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Code.';
                Editable = false;
            }
            field("BET FN Charge Forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }

        addafter(Shipping)
        {
            group("BET FN Shipmentaddress")
            {
                Caption = 'Shipment Address';
                group("BET FN Shipment")
                {
                    Caption = 'Shipment';
                    field("BET FN Ship To Name"; Rec."BET FN Ship To Name")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN Ship To Name 2"; Rec."BET FN Ship To Name 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Ship To Address"; Rec."BET FN Ship To Address")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN Ship To Address 2"; Rec."BET FN Ship To Address 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Ship To Contact"; Rec."BET FN Ship To Contact")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Ship To Posting Code"; Rec."BET FN Ship To Posting Code")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN Ship To City"; Rec."BET FN Ship To City")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN Ship To County"; Rec."BET FN Ship To County")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Ship To Cntry Rgn Code"; Rec."BET FN Ship To Cntry Rgn Code")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                }
                group("BET FN Receiver Address")
                {
                    Caption = 'Receiving';
                    Editable = false;

                    field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Posting Code"; Rec."BET FN Receiving Post Code")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Receiving City"; Rec."BET FN Receiving City")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Receiving County"; Rec."BET FN Receiving County")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Cntry Rgn Code"; Rec."BET FN Rec. Country/Region")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                    }
                }
            }
        }
        addafter("BET FN Shipmentaddress")
        {
            group("BET FN Prepayment")
            {
                Caption = 'Prepayment';
                Editable = false;
                field("BET FN Prepayment Necessary"; Rec."BET FN Prepayment Necessary")
                {
                    ApplicationArea = All;
                }
                field("BET FN Prepayment Invoice Pstd"; Rec."BET FN Prepayment Invoice Pstd")
                {
                    ApplicationArea = All;
                }
                field("BET FN Prepayment Invoice No"; Rec."BET FN Prepayment Invoice No")
                {
                    ApplicationArea = All;
                }
                field("BET FN Prepayment Cr Memo Pstd"; Rec."BET FN Prepayment Cr Memo Pstd")
                {
                    ApplicationArea = All;
                }
                field("BET FN Prepayment Cr Memo No"; Rec."BET FN Prepayment Cr Memo No")
                {
                    ApplicationArea = All;
                }
                field("BET FN Advance Prepayments"; Rec."BET FN Advance Prepayments")
                {
                    ApplicationArea = All;
                }
                field("BET FN Advance Prepayments Frm"; Rec."BET FN Advance Prepayments Frm")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("BET FN Advance Prepayments At"; Rec."BET FN Advance Prepayments At")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }

        addafter("BET FN Prepayment")
        {
            group("BET FN Warehouse Pick")
            {
                Caption = 'Warehouse Pick';

                field("BET FN Shipment Consoldt No"; Rec."BET FN Shipment Consoldt No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("BET FN Collective Delivery"; Rec."BET FN Collective Delivery")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                group("BET FN 1 Step Multipicking")
                {
                    Caption = '1 Step Multipicking';
                    field("BET FN 1MP Document No"; Rec."BET FN 1MP Document No")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                }
                group("BET FN 2 Step Multipicking")
                {
                    Caption = '2 Step Multipicking';
                    field("BET FN 2MP Whse Activ Doc"; Rec."BET FN 2MP Whse Activ Doc")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN 2MP Pstd Whse Activ Doc"; Rec."BET FN 2MP Pstd Whse Activ Doc")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN 2MP Pick From Bin"; Rec."BET FN 2MP Pick From Bin")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                }
            }
        }

        addfirst(factboxes)
        {
            part("BET FN Model Variants FactB"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                SubPageLink = "No." = field("No.");
                Visible = not UseAssignedColours;
            }

            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("BET FN Colour");
            }

            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                SubPageLink = "No." = field("No.");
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
                ToolTip = 'Statistics';
                Image = Statistics;
                ShortcutKey = 'F7';

                trigger OnAction()
                var
                    BETFNWhseDocStatistics: Page "BET FN Warehouse Doc Stats";
                begin
                    BETFNWhseDocStatistics.SetIsCalledFromPostedDoc(true);
                    BETFNWhseDocStatistics.CallCalculateValues(Rec."No.", Database::"Posted Whse. Shipment Header");
                    BETFNWhseDocStatistics.RunModal();
                end;
            }
        }

        addafter("Co&mments")
        {
            action("BET FN Archived Packages")
            {
                ApplicationArea = All;
                Caption = 'Archived Packages';
                ToolTip = 'Archived Packages';
                Image = Archive;
                RunObject = page "BET FN Package Archive List";
                RunPageLink = "Shipment No." = field("Whse. Shipment No.");
                RunPageView = sorting("Shipment No.");
            }
            action("BET FN Posted Warehouse Additional Costs")
            {
                ApplicationArea = All;
                Caption = 'Posted Whse. Additional Costs';
                ToolTip = 'Posted Whse. Additional Costs';
                Image = ViewPage;
                RunObject = page "BET FN Posted Whse Add Cst";
                RunPageLink = "Posted Warehouse Shipment No." = field("No.");
            }
        }

        addfirst(processing)
        {
            group("BET FN F&unctions")
            {
                Caption = 'Functions';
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
        addlast(Category_Process)
        {
            actionref("BET FN Statistics_Promoted"; "BET FN Statistics")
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
