#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079494 "BET FN IN DESADV Subpage"
{
    // BEDAV BL 02.02.2017
    // beterna BL 10.05.2017 - Aktionen UpdateEAN,SetIgnoreLine
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN DESADV Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; Rec."Ignore Line")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Line is ignored.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN (internal).';
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code (internal).';
                }
                field("Delivery Qty (internal)"; Rec."Delivery Qty (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Qty (internal).';
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code (internal).';
                }
                field("Location Name (int.)"; Rec."Location Name (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name (internal).';
                }
                field("Purchase Price (int.)"; Rec."Purchase Price (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Price (internal).';
                }
                field("Purchase Order No. (int.)"; Rec."Purchase Order No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order No. (internal).';
                }
                field("Purchase Order Line No. (int.)"; Rec."Purchase Order Line No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order Line No. (internal).';
                }
                field("Whse. Rcpt. No. (int.)"; Rec."Whse. Rcpt. No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whse. Rcpt. No. (internal).';
                }
                field("Whse. Rcpt. Line No. (int.)"; Rec."Whse. Rcpt. Line No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whse. Rcpt. Line No. (internal).';
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No. (internal).';
                }
                field("Vendor No. (int.)"; Rec."Vendor No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No. (internal).';
                }
                field("Vendor Order No. (int.)"; Rec."Vendor Order No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No. (internal).';
                }
                field("VERPAC Line No."; Rec."VERPAC Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VERPAC Line No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No.';
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No.';
                }
                field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt Date.';
                }
                field("Shipping Date"; Rec."Shipping Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Date.';
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                }
                field("Order Position No."; Rec."Order Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Position No.';
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the consignee.';
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Origin EAN"; Rec."Origin EAN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Visible = false;
                }
                field("Delivery Qty"; Rec."Delivery Qty")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Qty.';
                }
                field("Measuring Unit"; Rec."Measuring Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit.';
                    Visible = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No.';
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Distributive Channel.';
                    Visible = false;
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Additional Partner ID Vendor.';
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Branch.';
                    Visible = false;
                }
                field("GLN Carrier"; Rec."GLN Carrier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Carrier.';
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                    Visible = false;
                }
                field(EPC; Rec.EPC)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EPC.';
                    Visible = false;
                }
                field(EK; Rec.EK)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EK.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Fun&ction")
            {
                Caption = 'Fun&ction';
                action(IgnoreLine)
                {
                    ApplicationArea = All;
                    Caption = 'Set ignore Line (Selection)';
                    Tooltip = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        INDESADVLine_LT: Record "BET FN IN DESADV Line";
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    begin
                        // beterna BL 10.05.2017 ...
                        CurrPage.SetSelectionFilter(INDESADVLine_LT);
                        INDESADVMgt_LC.SetIgnoreLine(INDESADVLine_LT, true);
                        CurrPage.Update(false);

                        /*statt:
                        CurrPage.SetSelectionFilter(INDESADVLine_LT);
                        RecRef_LTR.GetTable(INDESADVLine_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                        */
                        // ... beterna BL 10.05.2017

                    end;
                }
                action(ResetIgnoreLine)
                {
                    ApplicationArea = All;
                    Caption = 'Reset ignore Line (Selection)';
                    Tooltip = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        INDESADVLine_LT: Record "BET FN IN DESADV Line";
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    begin
                        // beterna BL 10.05.2017
                        CurrPage.SetSelectionFilter(INDESADVLine_LT);
                        INDESADVMgt_LC.SetIgnoreLine(INDESADVLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action(UpdateEAN)
                {
                    ApplicationArea = All;
                    Caption = 'Change EAN';
                    Tooltip = 'Change EAN';
                    Image = Edit;

                    trigger OnAction()
                    var
                        INDESADVLine_LT: Record "BET FN IN DESADV Line";
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    begin
                        // beterna BL 10.05.2017
                        INDESADVMgt_LC.UpdateEAN(INDESADVLine_LT);
                        CurrPage.Update(false);
                    end;
                }
                action(EANs)
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    Tooltip = 'Open the list of EAN Codes.';
                    Image = ListPage;
                    RunObject = Page "BET FN EAN List";
                    RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                                  "Variant Code" = FIELD("Variant Code (internal)");
                }
                separator(Action5079205)
                {
                }
                action("IN ORDRSP List")
                {
                    ApplicationArea = All;
                    Caption = 'IN ORDRSP';
                    Tooltip = 'IN ORDRSP';
                    Image = OrderList;
                    RunObject = Page "BET FN IN ORDRSP List";
                    RunPageLink = "GLN Vendor (internal)" = FIELD("GLN Vendor"),
                                  "Vendor Order No. (internal)" = FIELD("Vendor Order No.");
                }
                action("Sales Price")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Price';
                    Image = SalesPrices;
                    RunObject = Page "Sales Prices";
                    RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                                  "Variant Code" = FIELD("Variant Code (internal)"),
                                  "Sales Type" = CONST("Customer Price Group");
                    RunPageView = SORTING("Item No.", "Sales Type", "Sales Code", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity");
                    Visible = not ExtendedPriceEnabled;
                    ToolTip = 'Set up sales prices for the selected item. An item price is automatically used on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    ObsoleteTag = '17.0';
                }
                action(SalesPriceLists)
                {
                    AccessByPermission = TableData "Sales Price Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Prices';
                    Image = Price;
                    Visible = ExtendedPriceEnabled;
                    ToolTip = 'Set up sales prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        Item: Record Item;
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        if Item.get(Rec."Item No. (internal)") then
                            Item.ShowPriceListLines(PriceType::Sale, AmountType::Price);
                    end;
                }
            }
        }
    }

    var
        ExtendedPriceEnabled: Boolean;
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";

    trigger OnOpenPage()
    begin
        ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
    end;
}
#endif