/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079494 "BET FN IN DESADV Subpage"
{

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN DESADV Line";
    Extensible = true;
    Permissions = tabledata "BET FN IN DESADV Line" = r,
                      tabledata "Item" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; Rec."Ignore Line")
                {
                    ApplicationArea = All;
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                    ApplicationArea = All;
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ApplicationArea = All;
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ApplicationArea = All;
                }
                field("Delivery Qty (internal)"; Rec."Delivery Qty (internal)")
                {
                    ApplicationArea = All;
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                    ApplicationArea = All;
                }
                field("Location Name (int.)"; Rec."Location Name (int.)")
                {
                    ApplicationArea = All;
                }
                field("Purchase Price (int.)"; Rec."Purchase Price (int.)")
                {
                    ApplicationArea = All;
                }
                field("Purchase Order No. (int.)"; Rec."Purchase Order No. (int.)")
                {
                    ApplicationArea = All;
                }
                field("Purchase Order Line No. (int.)"; Rec."Purchase Order Line No. (int.)")
                {
                    ApplicationArea = All;
                }
                field("Whse. Rcpt. No. (int.)"; Rec."Whse. Rcpt. No. (int.)")
                {
                    ApplicationArea = All;
                }
                field("Whse. Rcpt. Line No. (int.)"; Rec."Whse. Rcpt. Line No. (int.)")
                {
                    ApplicationArea = All;
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                    ApplicationArea = All;
                }
                field("Vendor No. (int.)"; Rec."Vendor No. (int.)")
                {
                    ApplicationArea = All;
                }
                field("Vendor Order No. (int.)"; Rec."Vendor Order No. (int.)")
                {
                    ApplicationArea = All;
                }
                field("VERPAC Line No."; Rec."VERPAC Line No.")
                {
                    ApplicationArea = All;
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                }
                field("Position No."; Rec."Position No.")
                {
                    ApplicationArea = All;
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ApplicationArea = All;
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ApplicationArea = All;
                }
                field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
                {
                    ApplicationArea = All;
                }
                field("Shipping Date"; Rec."Shipping Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ApplicationArea = All;
                }
                field("Order Position No."; Rec."Order Position No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ApplicationArea = All;
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ApplicationArea = All;
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                }
                field("Origin EAN"; Rec."Origin EAN")
                {
                    ApplicationArea = All;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Delivery Qty"; Rec."Delivery Qty")
                {
                    ApplicationArea = All;
                }
                field("Measuring Unit"; Rec."Measuring Unit")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("GLN Carrier"; Rec."GLN Carrier")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(EPC; Rec.EPC)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(EK; Rec.EK)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Fun&ction")
            {
                Caption = 'Function';
                action(IgnoreLine)
                {
                    ApplicationArea = All;
                    Caption = 'Set ignore Line (Selection)';
                    ToolTip = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        INDESADVLine_LT: Record "BET FN IN DESADV Line";
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INDESADVLine_LT);
                        INDESADVMgt_LC.SetIgnoreLine(INDESADVLine_LT, true);
                        CurrPage.Update(false);

                        /*statt:
                        CurrPage.SetSelectionFilter(INDESADVLine_LT);
                        RecRef_LTR.GetTable(INDESADVLine_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                        */

                    end;
                }
                action(ResetIgnoreLine)
                {
                    ApplicationArea = All;
                    Caption = 'Reset ignore Line (Selection)';
                    ToolTip = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        INDESADVLine_LT: Record "BET FN IN DESADV Line";
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INDESADVLine_LT);
                        INDESADVMgt_LC.SetIgnoreLine(INDESADVLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action(UpdateEAN)
                {
                    ApplicationArea = All;
                    Caption = 'Change EAN';
                    ToolTip = 'Change EAN';
                    Image = Edit;

                    trigger OnAction()
                    var
                        INDESADVLine_LT: Record "BET FN IN DESADV Line";
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    begin
                        INDESADVMgt_LC.UpdateEAN(INDESADVLine_LT);
                        CurrPage.Update(false);
                    end;
                }
                action(EANs)
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    ToolTip = 'Open the list of EAN Codes.';
                    Image = ListPage;
                    RunObject = page "BET FN EAN List";
                    RunPageLink = "Item No." = field("Item No. (internal)"),
                                  "Variant Code" = field("Variant Code (internal)");
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTINs. Switch to the new action immediately.';
                    ObsoleteTag = '26.3';
                }
                action(GTINs)
                {
                    ApplicationArea = All;
                    Caption = 'GTINs', Locked = true;
                    ToolTip = 'Open the list of GTIN Codes.';
                    Image = ListPage;
                    RunObject = page "Item Reference List";
                    RunPageLink = "Item No." = field("Item No. (internal)"),
                                  "Variant Code" = field("Variant Code (internal)"),
                                  "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN");
                }
                separator(Action5079205)
                {
                }
                action("IN ORDRSP List")
                {
                    ApplicationArea = All;
                    Caption = 'IN ORDRSP';
                    ToolTip = 'IN ORDRSP';
                    Image = OrderList;
                    RunObject = page "BET FN IN ORDRSP List";
                    RunPageLink = "GLN Vendor (internal)" = field("GLN Vendor"),
                                  "Vendor Order No. (internal)" = field("Vendor Order No.");
                }
                action(SalesPriceLists)
                {
                    AccessByPermission = tabledata "Sales Price Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Prices';
                    Image = Price;
                    ToolTip = 'Set up sales prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    var
                        Item: Record Item;
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        if Item.Get(Rec."Item No. (internal)") then
                            Item.ShowPriceListLines(PriceType::Sale, AmountType::Price);
                    end;
                }
            }
        }
    }

}