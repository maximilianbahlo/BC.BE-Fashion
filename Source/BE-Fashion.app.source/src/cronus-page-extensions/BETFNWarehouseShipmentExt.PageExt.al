/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079235 "BET FN Warehouse Shipment Ext" extends "Warehouse Shipment"
{
    layout
    {
        addafter(Status)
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
        }

        addafter("Sorting Method")
        {
            field("BET FN Per Order One Whse Shpt"; Rec."BET FN Per Order One Whse Shpt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
                Editable = false;
            }
            field("BET FN Charge Forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Charge is forwarded.';
                Editable = false;
            }
            field("BET FN Customer Block Rsn Code"; Rec."BET FN Customer Block Rsn Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Block Reason Code.';
                Editable = false;
                Importance = Additional;
            }
            field("BET FN Customer Block Rsn Desc"; Rec."BET FN Customer Block Rsn Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Block Reason Description.';
            }
            field("BET FN Shipping Agent Code"; rec."Shipping Agent Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the code for the shipping agent who is transporting the items.';
            }
        }

        addafter(WhseShptLines)
        {
            group("BET FN Shipment Address")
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

                field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Location Code.';
                    Editable = false;
                }
                field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Name.';
                    Editable = false;
                }
                field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Name 2.';
                    Editable = false;
                }
                field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Address.';
                    Editable = false;
                }
                field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Address 2.';
                    Editable = false;
                }
                field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Contact.';
                    Editable = false;
                }
                field("BET FN Receiving Post Code"; Rec."BET FN Receiving Post Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Post Code.';
                    Editable = false;
                }
                field("BET FN Receiving City"; Rec."BET FN Receiving City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving City.';
                    Editable = false;
                }
                field("BET FN Receiving County"; Rec."BET FN Receiving County")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving County.';
                    Editable = false;
                }
                field("BET FN Receiving Country/Region Code"; Rec."BET FN Rec. Country/Region")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Country/Region.';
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

        modify("Shipping Agent Code")
        {
            ShowMandatory = true;
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Payment Terms Code"; Rec."BET FN Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("BET FN Payment Method Code"; Rec."BET FN Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
                Editable = false;
            }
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
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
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
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                field("BET FN 2MP Pstd Whse Activ Doc"; Rec."BET FN 2MP Pstd Whse Activ Doc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. P. W. Act. Doc.".';
                    Editable = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                field("BET FN 2MP Pick From Bin"; Rec."BET FN 2MP Pick From Bin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "2 Step Multip. Pick From Bin".';
                    Editable = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
            }
        }

        addafter(Shipping)
        {
            group("BET FN Prepayment")
            {
                Caption = 'Prepayment';
                field("BET FN Prepayment Necessary"; Rec."BET FN Prepayment Necessary")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a prepayment is necessary.';
                    Editable = false;
                }
                field("BET FN Prepayment Invoice Pstd"; Rec."BET FN Prepayment Invoice Pstd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the prepayment invoice was posted.';
                    Editable = false;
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
                    Editable = false;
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
            group("BET FN Information")
            {
                Caption = 'Information';
                field("BET FN Total Quantity"; Rec."BET FN Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                }
                field("BET FN Total Quantity To Ship"; Rec."BET FN Total Quantity To Ship")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity that will be shipped.';
                }
                field("BET FN Total Quantity Shipped"; Rec."BET FN Total Quantity Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity that is shipped.';
                }
                field("BET FN Picking List Printed"; Rec."BET FN Picking List Printed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Pickinglist was printed.';
                    Editable = false;
                }
                field("BET FN First Print D Pickg Lt"; Rec."BET FN First Print D Pickg Lt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the first printing date of the Pickinglist.';
                    Editable = false;
                }
                field("BET FN No Printed"; Rec."BET FN No Printed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of prints.';
                    Editable = false;
                }
            }
            group("BET FN Credit Limit")
            {
                Caption = 'Credit Limit';
                field("BET FN Credit Limit Excdg Pctg"; Rec."BET FN Credit Limit Excdg Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Credit Limit Exceeding %.';
                }
                field("BET FN Due Balance"; Rec."BET FN Due Balance")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Due Balance".';
                }
                field("BET FN Blocked"; Rec."BET FN Blocked")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the warehouse shipment is blocked.';
                }
            }
            #region [pmde]
            group("BET FN MDE")
            {
                Caption = 'MDE';
                field("BET FN Picking Type"; Rec."BET FN Picking Type")
                {
                    ToolTip = 'Specifies the Picking Type.';
                    ApplicationArea = All;
                }
                field("BET FN Shipping No. Series"; Rec."Shipping No. Series")
                {
                    Importance = Additional;
                    ToolTip = 'Specifies the Shipping No. Series.';
                    ApplicationArea = All;
                }
                field("BET FN Shipping No."; Rec."Shipping No.")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Shipping No.';
                    ApplicationArea = All;
                }
                field("BET FN Zone For Picking"; Rec."BET FN Zone For Picking")
                {
                    ToolTip = 'Specifies the Zone for Picking.';
                    ApplicationArea = All;
                }
            }
            #endregion [pmde]
        }

        addfirst(factboxes)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                SubPageLink = "No." = FIELD("Item No.");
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
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
        }
    }

    actions
    {
        addfirst("&Shipment")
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
                    // [licensing]
                    CheckLicence();

                    WhseDocStatistics_LP.CallCalculateValues(Rec."No.", Database::"Warehouse Shipment Header");
                    WhseDocStatistics_LP.RunModal();
                end;
            }
        }

        addafter("Posted &Whse. Shipments")
        {
            action("BET FN Packages")
            {
                ApplicationArea = All;
                Caption = 'Packages';
                Tooltip = 'Packages';
                Image = ShowList;
                RunObject = Page "BET FN Package List";
                RunPageLink = "Shipment No." = FIELD("No.");
                RunPageView = SORTING("Shipment No.");
            }
            action("BET FN Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintChecklistReport;
                RunObject = Page "BET FN Label Print Jobs";
                RunPageLink = "Source Type" = CONST(7320),
                                  "Source No." = FIELD("No.");
                ToolTip = 'Shows all label print jobs that were created from this warehouse shipment.';
            }
            action("BET FN Warehouse Additional Costs")
            {
                ApplicationArea = All;
                Caption = 'Whse. Additional Costs';
                Tooltip = 'Whse. Additional Costs';
                Image = ViewPage;
                RunObject = Page "BET FN Warehouse Add Cst";
                RunPageLink = "Warehouse Shipment No." = FIELD("No.");
            }
        }

        addafter("&Shipment")
        {
            group("BET FN Customer")
            {
                Caption = 'Customer';
                action("BET FN Comment")
                {
                    ApplicationArea = All;
                    Caption = 'Comment';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Customer),
                                  "No." = FIELD("BET FN Destination No");
                    ToolTip = 'Comment';
                }
            }
        }

        addafter(Action17)
        {
            action("BET FN Propose Quantities For Manual Package")
            {
                ApplicationArea = All;
                Caption = 'Propose quantities for manual package';
                Tooltip = 'Propose quantities for manual package';
                Image = NewItem;

                trigger OnAction()
                var
                    ScanMgt_LC: Codeunit "BET FN General Scan Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    Clear(ScanMgt_LC);
                    ScanMgt_LC.PropposalQtyManualPackage(Rec, true);
                end;
            }
            action("BET FN Create Manual Package")
            {
                ApplicationArea = All;
                Caption = 'Create manual Package';
                Tooltip = 'Create manual Package';
                Ellipsis = true;
                Image = NewItem;

                trigger OnAction()
                var
                    ScanMgt_LC: Codeunit "BET FN General Scan Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    Clear(ScanMgt_LC);
                    ScanMgt_LC.CreateManualPackage(Rec, true, true);
                end;
            }
        }

        addafter("Create Pick")
        {
            action("BET FN Create Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the warehouse shipment will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    // beterna THK 20.04.20
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromWarehouseShipment(Rec, false, false, false, true);
                end;
            }
            action("BET FN Calculate Credit Limit")
            {
                ApplicationArea = All;
                Caption = '%Calculate Credit Limit';
                Tooltip = '%Calculate Credit Limit';
                Image = CalculateCost;

                trigger OnAction()
                var
                    WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
                begin
                    // [licensing]
                    CheckLicence();

                    WhseShipmentReleFunctions_LC.CheckCreditLimit_FN(Rec);
                end;
            }
            action("BET FN Create Posting Prepayment Invoice")
            {
                ApplicationArea = All;
                Caption = 'Create/Post Prepayment Invoice';
                Tooltip = 'Create/Post Prepayment Invoice';
                Image = PrepaymentPost;

                trigger OnAction()
                var
                    PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    Clear(PrepaymentFNMgt_LC);
                    PrepaymentFNMgt_LC.CalculateandPostPrepaymentsSO(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("BET FN Create Posting Prepayment ")
            {
                ApplicationArea = All;
                Caption = 'Create/Post Prepayment Cr.Memo';
                Tooltip = 'Create/Post Prepayment Cr.Memo';
                Image = PrepaymentPost;

                trigger OnAction()
                var
                    PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    Clear(PrepaymentFNMgt_LC);
                    PrepaymentFNMgt_LC.CalculatePostPrepaymentsCRMemo(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("BET FN Create Shipping Label")
            {
                ApplicationArea = All;
                Caption = 'Create Shipping Label';
                Tooltip = 'Create Shipping Label';
                Image = BarCode;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';

                trigger OnAction()
                var
                    SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    SalMgt_LC.CreateShipment_WhseShipment(Rec, '', true);
                end;
            }
            action("BET FN SetCustomerBlockReason")
            {
                ApplicationArea = All;
                Caption = 'Set/modify customer block reason';
                Tooltip = 'Set/modify customer block reason';
                Image = VoidCheck;

                trigger OnAction()
                var
                    CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    CustomerBlockReasonMgt_LC.CallChangeCustomerBlockOnWhseShpt(Rec);
                end;
            }
        }

        addafter("&Print")
        {
            action("BET FN Picking Document")
            {
                ApplicationArea = All;
                Caption = 'Picking Document';
                Tooltip = 'Picking Document';
                Image = PrintForm;

                trigger OnAction()
                var
                    WhsShipHeader_LT: Record "Warehouse Shipment Header";
                    PickingDocument_LR: Report "BET FN Picking Document FN";
                begin
                    Clear(WhsShipHeader_LT);
                    Clear(PickingDocument_LR);
                    WhsShipHeader_LT.SetRange("No.", Rec."No.");
                    PickingDocument_LR.SetTableView(WhsShipHeader_LT);
                    PickingDocument_LR.RunModal();
                end;
            }
            action("BET FN Delivery Information")
            {
                ApplicationArea = All;
                Caption = 'Delivery Information';
                Tooltip = 'Delivery Information';
                Image = PrintForm;

                trigger OnAction()
                var
                    WhsShipHeader_LT: Record "Warehouse Shipment Header";
                    DeliveryInformation_LR: Report "BET FN Whse Shpt Dlvy Info FN";
                begin
                    // [licensing]
                    CheckLicence();

                    WhsShipHeader_LT.Reset();
                    WhsShipHeader_LT.SetRange("No.", Rec."No.");
                    DeliveryInformation_LR.SetTableView(WhsShipHeader_LT);
                    DeliveryInformation_LR.RunModal();
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Propose Quantities For Manual Package_Promoted"; "BET FN Propose Quantities For Manual Package")
            {
            }
            actionref("BET FN Create Manual Package_Promoted"; "BET FN Create Manual Package")
            {
            }
            actionref("BET FN Create Shipping Label_Promoted"; "BET FN Create Shipping Label")
            {
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Statistics_Promoted"; "BET FN Statistics")
            {
            }
            actionref("BET FN SetCustomerBlockReason_Promoted"; "BET FN SetCustomerBlockReason")
            {
            }
        }
        addlast(Category_Category6)
        {
            actionref("BET FN Create Posting Prepayment Invoice_Promoted"; "BET FN Create Posting Prepayment Invoice")
            {
            }
            actionref("BET FN Create Posting Prepayment _Promoted"; "BET FN Create Posting Prepayment ")
            {
            }
        }
        addlast(Category_Category7)
        {
            actionref("BET FN Picking Document_Promoted"; "BET FN Picking Document")
            {
            }
            actionref("BET FN Delivery Information_Promoted"; "BET FN Delivery Information")
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
        TotalOrderAmtLCY_L: Decimal;
        TotalOrderAmtWorkdateLCY_L: Decimal;
        OtherAllocatedAmtLCY_L: Decimal;
        NotAllocOrdersDueLCY_L: Decimal;
    begin
        DeliveryStatus_G := WhseShpmtHeaderFunctions_LC.CalcDeliveryStatus_FN(Rec, TotalOrderAmtLCY_L, TotalOrderAmtWorkdateLCY_L, OtherAllocatedAmtLCY_L,
                            NotAllocOrdersDueLCY_L) * 100;
        StatusAttention_G := Rec.Status = Rec.Status::Open;
    end;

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

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        DeliveryStatus_G: Decimal;
        StatusAttention_G: Boolean;
        UseAssignedColours: Boolean;
}
