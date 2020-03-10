page 5079494 "IN DESADV Subform"
{
    // BEDAV BL 02.02.2017
    // beterna BL 10.05.2017 - Aktionen UpdateEAN,SetIgnoreLine
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "IN DESADV Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; "Ignore Line")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("EAN (internal)"; "EAN (internal)")
                {
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                }
                field("Delivery Qty (internal)"; "Delivery Qty (internal)")
                {
                }
                field("Location Code (internal)"; "Location Code (internal)")
                {
                }
                field("Location Name (int.)"; "Location Name (int.)")
                {
                }
                field("Purchase Price (int.)"; "Purchase Price (int.)")
                {
                }
                field("Purchase Order No. (int.)"; "Purchase Order No. (int.)")
                {
                }
                field("Purchase Order Line No. (int.)"; "Purchase Order Line No. (int.)")
                {
                }
                field("Whse. Rcpt. No. (int.)"; "Whse. Rcpt. No. (int.)")
                {
                }
                field("Whse. Rcpt. Line No. (int.)"; "Whse. Rcpt. Line No. (int.)")
                {
                }
                field("Delivery Receipt No. (int.)"; "Delivery Receipt No. (int.)")
                {
                }
                field("Vendor No. (int.)"; "Vendor No. (int.)")
                {
                }
                field("Vendor Order No. (int.)"; "Vendor Order No. (int.)")
                {
                }
                field("VERPAC Line No."; "VERPAC Line No.")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Position No."; "Position No.")
                {
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                }
                field("Delivery Receipt Date"; "Delivery Receipt Date")
                {
                }
                field("Shipping Date"; "Shipping Date")
                {
                    Visible = false;
                }
                field("Customer Order No."; "Customer Order No.")
                {
                }
                field("Order Position No."; "Order Position No.")
                {
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                    Visible = false;
                }
                field("GLN Customer"; "GLN Customer")
                {
                    Visible = false;
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                }
                field(EAN; EAN)
                {
                }
                field("Origin EAN"; "Origin EAN")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Visible = false;
                }
                field(Size; Size)
                {
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    Visible = false;
                }
                field("Delivery Qty"; "Delivery Qty")
                {
                }
                field("Measuring Unit"; "Measuring Unit")
                {
                    Visible = false;
                }
                field("Order Response No."; "Order Response No.")
                {
                    Visible = false;
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    Visible = false;
                }
                field("GLN Distributive Channel"; "GLN Distributive Channel")
                {
                    Visible = false;
                }
                field("Additional Partner ID Vendor"; "Additional Partner ID Vendor")
                {
                    Visible = false;
                }
                field("GLN Branch"; "GLN Branch")
                {
                    Visible = false;
                }
                field("GLN Carrier"; "GLN Carrier")
                {
                    Visible = false;
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                    Visible = false;
                }
                field(EPC; EPC)
                {
                    Visible = false;
                }
                field(EK; EK)
                {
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
                    Caption = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        INDESADVLine_LT: Record "IN DESADV Line";
                        INDESADVMgt_LC: Codeunit "IN DESADV Mgt.";
                    begin
                        // beterna BL 10.05.2017 ...
                        CurrPage.SetSelectionFilter(INDESADVLine_LT);
                        INDESADVMgt_LC.SetIgnoreLine(INDESADVLine_LT, true);
                        CurrPage.Update(false);

                        /*statt:
                        CurrPage.SETSELECTIONFILTER(INDESADVLine_LT);
                        RecRef_LTR.GETTABLE(INDESADVLine_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                        */
                        // ... beterna BL 10.05.2017

                    end;
                }
                action(ResetIgnoreLine)
                {
                    Caption = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        INDESADVLine_LT: Record "IN DESADV Line";
                        INDESADVMgt_LC: Codeunit "IN DESADV Mgt.";
                    begin
                        // beterna BL 10.05.2017
                        CurrPage.SetSelectionFilter(INDESADVLine_LT);
                        INDESADVMgt_LC.SetIgnoreLine(INDESADVLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action(UpdateEAN)
                {
                    Caption = 'Change EAN';
                    Image = Edit;

                    trigger OnAction()
                    var
                        INDESADVLine_LT: Record "IN DESADV Line";
                        INDESADVMgt_LC: Codeunit "IN DESADV Mgt.";
                    begin
                        // beterna BL 10.05.2017
                        INDESADVMgt_LC.UpdateEAN(INDESADVLine_LT);
                        CurrPage.Update(false);
                    end;
                }
                action(EANs)
                {
                    Caption = 'EANs';
                    Image = ListPage;
                    RunObject = Page "EAN List";
                    RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                                  "Variant Code" = FIELD("Variant Code (internal)");
                }
                separator(Action5079205)
                {
                }
                action("IN ORDRSP List")
                {
                    Caption = 'IN ORDRSP';
                    Image = OrderList;
                    RunObject = Page "IN ORDRSP List";
                    RunPageLink = "GLN Vendor (internal)" = FIELD("GLN Vendor"),
                                  "Vendor Order No. (internal)" = FIELD("Vendor Order No.");
                }
                action("Sales Price")
                {
                    Caption = 'Sales Price';
                    Image = SalesPrices;
                    RunObject = Page "Sales Prices";
                    RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                                  "Variant Code" = FIELD("Variant Code (internal)"),
                                  "Sales Type" = CONST("Customer Price Group");
                    RunPageView = SORTING("Item No.", "Sales Type", "Sales Code", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity");
                }
            }
        }
    }
}

