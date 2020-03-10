page 5079473 "IN INVRPT Subform"
{
    // BEDAV BL 01.02.2017 : .Anp. Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "IN INVRPT Line";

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
                field("Item Jnl. Line No."; "Item Jnl. Line No.")
                {
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                }
                field("Inventory Qty. (internal)"; "Inventory Qty. (internal)")
                {
                    BlankZero = true;
                }
                field("Transfer Qty. (internal)"; "Transfer Qty. (internal)")
                {
                    BlankZero = true;
                }
                field("Inventory Withdraw Qty. (int.)"; "Inventory Withdraw Qty. (int.)")
                {
                }
                field("Inv. Correction Qty. (int.)"; "Inv. Correction Qty. (int.)")
                {
                }
                field("Return Qty. Customer (int.)"; "Return Qty. Customer (int.)")
                {
                }
                field("Return Qty. to Vendor (int.)"; "Return Qty. to Vendor (int.)")
                {
                }
                field("Real. Gross Sales Price (int.)"; "Real. Gross Sales Price (int.)")
                {
                }
                field("Internal Receipts (int.)"; "Internal Receipts (int.)")
                {
                }
                field("Exchange Quantity Branch (int)"; "Exchange Quantity Branch (int)")
                {
                }
                field("Transit Inventory (int.)"; "Transit Inventory (int.)")
                {
                }
                field("Record Key"; "Record Key")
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
                field("Customer Item No."; "Customer Item No.")
                {
                    Visible = false;
                }
                field(Size; Size)
                {
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Current Inventory"; "Current Inventory")
                {
                }
                field("Inventory Withdraw Quantity"; "Inventory Withdraw Quantity")
                {
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    Visible = false;
                }
                field("Shortfall Quantity"; "Shortfall Quantity")
                {
                    Visible = false;
                }
                field(Receipts; Receipts)
                {
                    Visible = false;
                }
                field("Inventory Movement Quantity"; "Inventory Movement Quantity")
                {
                }
                field("Returned Quantity"; "Returned Quantity")
                {
                    Visible = false;
                }
                field("Inventory Correction Quantity"; "Inventory Correction Quantity")
                {
                }
                field("Reserved Quantity"; "Reserved Quantity")
                {
                    Visible = false;
                }
                field("Available Quantity"; "Available Quantity")
                {
                    Visible = false;
                }
                field("Return Customer"; "Return Customer")
                {
                }
                field("Return Central Whse. to Vendor"; "Return Central Whse. to Vendor")
                {
                }
                field("Exchange Quantity Branch"; "Exchange Quantity Branch")
                {
                    Visible = false;
                }
                field("Realized Gross Sales Price"; "Realized Gross Sales Price")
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
                action("Set ignore Line (Selection)")
                {
                    Caption = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        ININVRPTLine_LT: Record "IN INVRPT Line";
                        ININVRPTMgt_LC: Codeunit "IN INVRPT Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(ININVRPTLine_LT);
                        ININVRPTMgt_LC.SetIgnoreLine(ININVRPTLine_LT, true);
                        CurrPage.Update(false);
                    end;
                }
                action("Reset ignore Line (Selection)")
                {
                    Caption = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        ININVRPTLine_LT: Record "IN INVRPT Line";
                        ININVRPTMgt_LC: Codeunit "IN INVRPT Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(ININVRPTLine_LT);
                        ININVRPTMgt_LC.SetIgnoreLine(ININVRPTLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action("Change EAN")
                {
                    Caption = 'Change EAN';
                    Image = Edit;

                    trigger OnAction()
                    var
                        ININVRPTMgt_LC: Codeunit "IN INVRPT Mgt.";
                    begin
                        ININVRPTMgt_LC.UpdateEAN(Rec);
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
            }
        }
    }
}

