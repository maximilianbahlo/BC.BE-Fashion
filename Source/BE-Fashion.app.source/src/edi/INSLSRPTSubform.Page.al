page 5079468 "IN SLSRPT Subform"
{
    // BEDAV BL 01.02.2017 : Int. Felder eingeblendet
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "IN SLSRPT Line";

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
                field("No Unit Price"; "No Unit Price")
                {
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                }
                field("Sales Period Beginning (int.)"; "Sales Period Beginning (int.)")
                {
                }
                field("Sales Period End (internal)"; "Sales Period End (internal)")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Sales Quantity (internal)"; "Sales Quantity (internal)")
                {
                }
                field("Line Amount"; "Line Amount")
                {
                }
                field("Real. Gross Sales Price (int.)"; "Real. Gross Sales Price (int.)")
                {
                }
                field("Real. Gross Sales Price VAT %"; "Real. Gross Sales Price VAT %")
                {
                    Visible = false;
                }
                field("Realized Sales Price (int.)"; "Realized Sales Price (int.)")
                {
                }
                field("Original Sales Price (int.)"; "Original Sales Price (int.)")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("GLN Point of Sale"; "GLN Point of Sale")
                {
                }
                field("Sales Period Beginning"; "Sales Period Beginning")
                {
                    Visible = false;
                }
                field("Sales Period End"; "Sales Period End")
                {
                }
                field("Position No."; "Position No.")
                {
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
                    Visible = false;
                }
                field("Customer Item No."; "Customer Item No.")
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
                field("Sales Quantity"; "Sales Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    Visible = false;
                }
                field("Realized Sales Price"; "Realized Sales Price")
                {
                }
                field("Original Sales Price"; "Original Sales Price")
                {
                    Visible = false;
                }
                field("Sales Slip No."; "Sales Slip No.")
                {
                    Visible = false;
                }
                field("Time (Sales Slip)"; "Time (Sales Slip)")
                {
                    Visible = false;
                }
                field("Customer No."; "Customer No.")
                {
                    Visible = false;
                }
                field("Reduction Type"; "Reduction Type")
                {
                    Visible = false;
                }
                label(Control5079217)
                {
                    ShowCaption = false;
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
                        INSLSRPTLine_LT: Record "IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "IN SLSRPT Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.SetIgnoreLine(INSLSRPTLine_LT, true);
                        CurrPage.Update(false);
                    end;
                }
                action("Reset ignore Line (Selection)")
                {
                    Caption = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        INSLSRPTLine_LT: Record "IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "IN SLSRPT Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.SetIgnoreLine(INSLSRPTLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action("Change EAN")
                {
                    Caption = 'Change EAN';
                    Image = Edit;

                    trigger OnAction()
                    var
                        INSLSRPTLine_LT: Record "IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "IN SLSRPT Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.UpdateEAN(INSLSRPTLine_LT);
                        CurrPage.Update(false);
                    end;
                }
                action("Set no Unit Price (Selection)")
                {
                    Caption = 'Set no Unit Price (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        INSLSRPTLine_LT: Record "IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "IN SLSRPT Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.SetNoUnitPrice(INSLSRPTLine_LT, true);
                        CurrPage.Update(false);
                    end;
                }
                action("Reset no Unit Price (Selection)")
                {
                    Caption = 'Reset no Unit Price (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        INSLSRPTLine_LT: Record "IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "IN SLSRPT Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.SetNoUnitPrice(INSLSRPTLine_LT, false);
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

