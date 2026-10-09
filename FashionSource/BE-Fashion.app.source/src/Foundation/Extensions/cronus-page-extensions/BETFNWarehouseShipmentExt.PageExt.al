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
            }
            field("BET FN Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
        }

        modify("Assigned User ID")
        {
            Importance = Additional;
        }
        modify("Assignment Date")
        {
            Importance = Additional;
        }
        modify("Assignment Time")
        {
            Importance = Additional;
        }
        modify("Sorting Method")
        {
            Importance = Additional;
        }


        addafter("Sorting Method")
        {
            field("BET FN Per Order One Whse Shpt"; Rec."BET FN Per Order One Whse Shpt")
            {
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            field("BET FN Charge Forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            field("BET FN Customer Block Rsn Code"; Rec."BET FN Customer Block Rsn Code")
            {
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            field("BET FN Customer Block Rsn Desc"; Rec."BET FN Customer Block Rsn Desc")
            {
                ApplicationArea = All;
            }
            field("BET FN Shipping Agent Code"; Rec."Shipping Agent Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the code for the shipping agent who is transporting the items.';
                Visible = false;
            }
        }

        addafter(Shipping)
        {
            group("BET FN Shipment Address")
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

                    field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Post Code"; Rec."BET FN Receiving Post Code")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Receiving City"; Rec."BET FN Receiving City")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Receiving County"; Rec."BET FN Receiving County")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("BET FN Receiving Country/Region Code"; Rec."BET FN Rec. Country/Region")
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Importance = Additional;
                    }
                }
            }
        }

        modify("Shipping Agent Code")
        {
            ShowMandatory = true;
        }


        addafter("BET FN Shipment Address")
        {
            group("BET FN Payment")
            {
                Caption = 'Payment';

                field("BET FN Payment Terms Code"; Rec."BET FN Payment Terms Code")
                {
                    ApplicationArea = All;
                }
                field("BET FN Payment Method Code"; Rec."BET FN Payment Method Code")
                {
                    ApplicationArea = All;
                }
                field("BET FN Currency Code"; Rec."BET FN Currency Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                group("BET FN Prepayment")
                {
                    Caption = 'Prepayment';
                    field("BET FN Prepayment Necessary"; Rec."BET FN Prepayment Necessary")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN Prepayment Invoice Pstd"; Rec."BET FN Prepayment Invoice Pstd")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN Prepayment Invoice No"; Rec."BET FN Prepayment Invoice No")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Prepayment Cr Memo Pstd"; Rec."BET FN Prepayment Cr Memo Pstd")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN Prepayment Cr Memo No"; Rec."BET FN Prepayment Cr Memo No")
                    {
                        ApplicationArea = All;
                    }
                    group("BET FN Advance Prepayment")
                    {
                        Caption = 'Advance Prepayment';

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
                    group("BET FN Credit Limit")
                    {
                        Caption = 'Credit Limit';
                        field("BET FN Credit Limit Excdg Pctg"; Rec."BET FN Credit Limit Excdg Pctg")
                        {
                            ApplicationArea = All;
                        }
                        field("BET FN Due Balance"; Rec."BET FN Due Balance")
                        {
                            ApplicationArea = All;
                        }
                        field("BET FN Blocked"; Rec."BET FN Blocked")
                        {
                            ApplicationArea = All;
                        }
                    }

                }
            }

        }

        addafter("BET FN Payment")
        {
            group("BET FN Warehouse Pick")
            {
                Caption = 'Warehouse Pick';

                group("BET FN Information")
                {
                    Caption = 'General';
                    field("BET FN Total Quantity"; Rec."BET FN Total Quantity")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Total Quantity To Ship"; Rec."BET FN Total Quantity To Ship")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Total Quantity Shipped"; Rec."BET FN Total Quantity Shipped")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Picking List Printed"; Rec."BET FN Picking List Printed")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN First Print D Pickg Lt"; Rec."BET FN First Print D Pickg Lt")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("BET FN No Printed"; Rec."BET FN No Printed")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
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
                }

                #region [pmde]
                group("BET FN MDE")
                {
                    Caption = 'MDE';
                    field("BET FN Picking Type"; Rec."BET FN Picking Type")
                    {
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
                        ApplicationArea = All;
                    }
                }
                #endregion [pmde]
            }

        }


        addfirst(factboxes)
        {

            part("BET FN Value Added Services FB"; "BET FN Value Add Serv Ass FB")
            {
                ApplicationArea = All;
                Caption = 'VAS';
                SubPageLink = "Source Table" = const(Database::"Warehouse Shipment Header"), "Source SystemId" = field("SystemId");
                Visible = VASFactboxVisibleDocument;
            }
            part("BET FN VAS Item Lines FB"; "BET FN Value Add Serv Ass FB")
            {
                ApplicationArea = All;
                Caption = 'VAS Item';
                UpdatePropagation = Both;
                Provider = WhseShptLines;
                SubPageLink = "Source Table" = const(Database::"Warehouse Shipment Line"), "Source SystemId" = field("SystemId");
                Visible = VASFactboxVisibleItem;
            }
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseShptLines;
                SubPageLink = "No." = field("Item No.");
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
                SubPageLink = "No." = field("Item No.");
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
                ToolTip = 'Statistics';
                Image = Statistics;
                ShortcutKey = 'F7';

                trigger OnAction()
                var
                    WhseDocStatistics_LP: Page "BET FN Warehouse Doc Stats";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    WhseDocStatistics_LP.CallCalculateValues(Rec."No.", Database::"Warehouse Shipment Header");
                    WhseDocStatistics_LP.RunModal();
                end;
            }

            action("BET FN Visual Overview")
            {
                Caption = 'Visual Overview';
                Image = View;
                ApplicationArea = All;
                ToolTip = 'Opens a visual overview of the items to be shipped with the document.';

                trigger OnAction()
                var
                    VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    VisualDocSortingBy: Enum "Visual Doc. Sorting By";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    VisualDocMgt.ShowVisualDocOverview(Database::"Warehouse Shipment Line", 0, Rec."No.", VisualDocSortingBy::" ");
                end;
            }
        }

        addafter("Posted &Whse. Shipments")
        {
            action("BET FN Packages")
            {
                ApplicationArea = All;
                Caption = 'Packages';
                ToolTip = 'Packages';
                Image = ShowList;
                RunObject = page "BET FN Package List";
                RunPageLink = "Shipment No." = field("No.");
                RunPageView = sorting("Shipment No.");
            }
            action("BET FN Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Image = PrintChecklistReport;
                RunObject = page "BET FN Label Print Jobs";
                RunPageLink = "Source Type" = const(7320),
                                  "Source No." = field("No.");
                ToolTip = 'Shows all label print jobs that were created from this warehouse shipment.';
            }
            action("BET FN Warehouse Additional Costs")
            {
                ApplicationArea = All;
                Caption = 'Whse. Additional Costs';
                ToolTip = 'Whse. Additional Costs';
                Image = ViewPage;
                RunObject = page "BET FN Warehouse Add Cst";
                RunPageLink = "Warehouse Shipment No." = field("No.");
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
                    RunObject = page "Comment Sheet";
                    RunPageLink = "Table Name" = const(Customer),
                                  "No." = field("BET FN Destination No");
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
                ToolTip = 'Propose quantities for manual package';
                Image = NewItem;

                trigger OnAction()
                var
                    ScanMgt_LC: Codeunit "BET FN General Scan Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    Clear(ScanMgt_LC);
                    ScanMgt_LC.PropposalQtyManualPackage(Rec, true);
                end;
            }
            action("BET FN Create Manual Package")
            {
                ApplicationArea = All;
                Caption = 'Create manual Package';
                ToolTip = 'Create manual Package';
                Ellipsis = true;
                Image = NewItem;

                trigger OnAction()
                var
                    ScanMgt_LC: Codeunit "BET FN General Scan Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    Clear(ScanMgt_LC);
                    ScanMgt_LC.CreateManualPackage(Rec, true, false);
                end;
            }
        }

        addafter("Create Pick")
        {
            action("BET FN Create Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Jobs';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the warehouse shipment will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromWarehouseShipment(Rec, false, false, false, true);
                end;
            }
            action("BET FN Calculate Credit Limit")
            {
                ApplicationArea = All;
                Caption = 'Calculate Credit Limit';
                ToolTip = 'Calculate Credit Limit';
                Image = CalculateCost;

                trigger OnAction()
                var
                    WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    WhseShipmentReleFunctions_LC.CheckCreditLimit_FN(Rec);
                end;
            }
            action("BET FN Create Posting Prepayment Invoice")
            {
                ApplicationArea = All;
                Caption = 'Create/Post Prepayment Invoice';
                ToolTip = 'Create/Post Prepayment Invoice';
                Image = PrepaymentPost;

                trigger OnAction()
                var
                    PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    Clear(PrepaymentFNMgt_LC);
                    PrepaymentFNMgt_LC.CalculateandPostPrepaymentsSO(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("BET FN Create Posting Prepayment ")
            {
                ApplicationArea = All;
                Caption = 'Create/Post Prepayment Cr.Memo';
                ToolTip = 'Create/Post Prepayment Cr.Memo';
                Image = PrepaymentPost;

                trigger OnAction()
                var
                    PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    Clear(PrepaymentFNMgt_LC);
                    PrepaymentFNMgt_LC.CalculatePostPrepaymentsCRMemo(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("BET FN SetCustomerBlockReason")
            {
                ApplicationArea = All;
                Caption = 'Set/modify customer block reason';
                ToolTip = 'Set/modify customer block reason';
                Image = VoidCheck;

                trigger OnAction()
                var
                    CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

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
                ToolTip = 'Picking Document';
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
                ToolTip = 'Delivery Information';
                Visible = false;
                Image = PrintForm;
                ObsoleteState = Pending;
                ObsoleteReason = '#39159 Pending removal - Will be removed at version 29.3';
                ObsoleteTag = '26.3';

                trigger OnAction()
                var
                    WhsShipHeader_LT: Record "Warehouse Shipment Header";
                    DeliveryInformation_LR: Report "BET FN Whse Shpt Dlvy Info FN";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    WhsShipHeader_LT.Reset();
                    WhsShipHeader_LT.SetRange("No.", Rec."No.");
                    DeliveryInformation_LR.SetTableView(WhsShipHeader_LT);
                    DeliveryInformation_LR.RunModal();
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Statistics_Promoted"; "BET FN Statistics")
            {
            }
            actionref("BET FN Visual Overview_Promoted"; "BET FN Visual Overview")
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
        addlast(Category_Prepare)
        {
            actionref("BET FN Propose Quantities For Manual Package_Promoted"; "BET FN Propose Quantities For Manual Package")
            {
            }
            actionref("BET FN Create Manual Package_Promoted"; "BET FN Create Manual Package")
            {
            }
            actionref("BET FN SetCustomerBlockReason_Promoted"; "BET FN SetCustomerBlockReason")
            {
            }
        }
        addlast(Category_Category7)
        {
            actionref("BET FN Picking Document_Promoted"; "BET FN Picking Document")
            {
            }
#pragma warning disable AL0432
            actionref("BET FN Delivery Information_Promoted"; "BET FN Delivery Information")
#pragma warning restore AL0432
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#39159 Pending removal - Will be removed at version 29.3';
                ObsoleteTag = '26.3';

            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        WhseShptLnFuncs: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
        WhseShptLnFuncs.SetVASVisibility(Rec, VASFactboxVisibleDocument, VASFactboxVisibleItem);
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt1: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt1.CheckLicense();
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        UseAssignedColours: Boolean;
        VASFactboxVisibleDocument: Boolean;
        VASFactboxVisibleItem: Boolean;
}
