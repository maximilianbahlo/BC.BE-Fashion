page 5079459 "IN ORDERS Subform"
{
    // BEDAV BL 08.04.2016 : Layout
    // BEDAV BL 11.04.2016 : Artikelnummer (intern),Variantcode (intern)
    // BEDAV BL 06.02.2016 : Aktionen zugefügt (EAN Aktualisieren, Ignore Line)
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "IN ORDERS Line";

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
                field("Delivery Date (internal)"; "Delivery Date (internal)")
                {
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                }
                field("Order Quantity (internal)"; "Order Quantity (internal)")
                {
                }
                field("Available Quantity"; "Available Quantity")
                {
                }
                field("Not Available Quantity"; "Not Available Quantity")
                {
                }
                field("Net Price (internal)"; "Net Price (internal)")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Position No."; "Position No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; "Flag Main-/Sub Item")
                {
                    Enabled = false;
                    Visible = false;
                }
                field(EAN; EAN)
                {
                }
                field("Origin EAN"; "Origin EAN")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field(Size; Size)
                {
                    Enabled = false;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Order Quantity"; "Order Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    Visible = false;
                }
                field("Net Price"; "Net Price")
                {
                }
                field("Suggested Retail Price"; "Suggested Retail Price")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Form-/Model Code"; "Form-/Model Code")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Form-/Model Description"; "Form-/Model Description")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Number of Packages"; "Number of Packages")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Packing Type"; "Packing Type")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Stock No."; "Stock No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Branch"; "GLN Branch")
                {
                    Enabled = false;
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
                        INORDERSLine_LT: Record "IN ORDERS Line";
                        INORDERSMgt_LC: Codeunit "IN ORDERS Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(INORDERSLine_LT);
                        INORDERSMgt_LC.SetIgnoreLine(INORDERSLine_LT, true);
                        CurrPage.Update(false);
                    end;
                }
                action("Reset ignore Line (Selection)")
                {
                    Caption = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        INORDERSLine_LT: Record "IN ORDERS Line";
                        INORDERSMgt_LC: Codeunit "IN ORDERS Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(INORDERSLine_LT);
                        INORDERSMgt_LC.SetIgnoreLine(INORDERSLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action("Change EAN")
                {
                    Caption = 'Change EAN';
                    Image = Edit;

                    trigger OnAction()
                    var
                        INORDERSMgt_LC: Codeunit "IN ORDERS Mgt.";
                    begin
                        INORDERSMgt_LC.UpdateEAN(Rec);
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }
}

