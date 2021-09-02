#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079473 "BET FN IN INVRPT Subpage"
{
    // BEDAV BL 01.02.2017 : .Anp. Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN INVRPT Line";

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
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Item Jnl. Line No."; Rec."Item Jnl. Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Jnl. Line No.';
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
                field("Inventory Qty. (internal)"; Rec."Inventory Qty. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Qty. (internal).';
                    BlankZero = true;
                }
                field("Transfer Qty. (internal)"; Rec."Transfer Qty. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Qty. (internal).';
                    BlankZero = true;
                }
                field("Inventory Withdraw Qty. (int.)"; Rec."Inventory Withdraw Qty. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Withdraw Qty. (internal).';
                }
                field("Inv. Correction Qty. (int.)"; Rec."Inv. Correction Qty. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inv. Correction Qty. (internal).';
                }
                field("Return Qty. Customer (int.)"; Rec."Return Qty. Customer (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Qty. Customer (internal).';
                }
                field("Return Qty. to Vendor (int.)"; Rec."Return Qty. to Vendor (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Qty. to Vendor (internal).';
                }
                field("Real. Gross Sales Price (int.)"; Rec."Real. Gross Sales Price (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Real. Gross Sales Price (internal).';
                }
                field("Internal Receipts (int.)"; Rec."Internal Receipts (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Internal Receipts (internal).';
                }
                field("Exchange Quantity Branch (int)"; Rec."Exchange Quantity Branch (int)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exchange Quantity Branch (int).';
                }
                field("Transit Inventory (int.)"; Rec."Transit Inventory (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transit Inventory (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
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
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Current Inventory"; Rec."Current Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Inventory.';
                }
                field("Inventory Withdraw Quantity"; Rec."Inventory Withdraw Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Withdraw Quantity.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                    Visible = false;
                }
                field("Shortfall Quantity"; Rec."Shortfall Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortfall Quantity.';
                    Visible = false;
                }
                field(Receipts; Rec.Receipts)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipts.';
                    Visible = false;
                }
                field("Inventory Movement Quantity"; Rec."Inventory Movement Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Movement Quantity.';
                }
                field("Returned Quantity"; Rec."Returned Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Returned Quantity.';
                    Visible = false;
                }
                field("Inventory Correction Quantity"; Rec."Inventory Correction Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Correction Quantity.';
                }
                field("Reserved Quantity"; Rec."Reserved Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reserved Quantity.';
                    Visible = false;
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Available Quantity.';
                    Visible = false;
                }
                field("Return Customer"; Rec."Return Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Customer.';
                }
                field("Return Central Whse. to Vendor"; Rec."Return Central Whse. to Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Central Whse. to Vendor.';
                }
                field("Exchange Quantity Branch"; Rec."Exchange Quantity Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exchange Quantity Branch.';
                    Visible = false;
                }
                field("Realized Gross Sales Price"; Rec."Realized Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Price.';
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
                    ApplicationArea = All;
                    Caption = 'Set ignore Line (Selection)';
                    Tooltip = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
                        ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ININVRPTLine_LT);
                        ININVRPTMgt_LC.SetIgnoreLine(ININVRPTLine_LT, true);
                        CurrPage.Update(false);
                    end;
                }
                action("Reset ignore Line (Selection)")
                {
                    ApplicationArea = All;
                    Caption = 'Reset ignore Line (Selection)';
                    Tooltip = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
                        ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ININVRPTLine_LT);
                        ININVRPTMgt_LC.SetIgnoreLine(ININVRPTLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action("Change EAN")
                {
                    ApplicationArea = All;
                    Caption = 'Change EAN';
                    Tooltip = 'Change EAN';
                    Image = Edit;

                    trigger OnAction()
                    var
                        ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
                    begin
                        ININVRPTMgt_LC.UpdateEAN(Rec);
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
            }
        }
    }
}
#endif