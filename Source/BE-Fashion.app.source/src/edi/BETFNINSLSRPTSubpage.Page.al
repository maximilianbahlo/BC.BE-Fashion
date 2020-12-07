/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079468 "BET FN IN SLSRPT Subpage"
{
    // BEDAV BL 01.02.2017 : Int. Felder eingeblendet
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN SLSRPT Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; "Ignore Line")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if line is ignored.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("No Unit Price"; "No Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No Unit Price.';
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code (internal).';
                }
                field("Sales Period Beginning (int.)"; "Sales Period Beginning (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning (internal).';
                }
                field("Sales Period End (internal)"; "Sales Period End (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End (internal).';
                }
                field("Unit Price"; "Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Sales Quantity (internal)"; "Sales Quantity (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Quantity (internal).';
                }
                field("Line Amount"; "Line Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount.';
                }
                field("Real. Gross Sales Price (int.)"; "Real. Gross Sales Price (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Real. Gross Sales Price (internal).';
                }
                field("Real. Gross Sales Price VAT %"; "Real. Gross Sales Price VAT %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Real. Gross Sales Price VAT %.';
                    Visible = false;
                }
                field("Realized Sales Price (int.)"; "Realized Sales Price (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Sales Price (internal).';
                }
                field("Original Sales Price (int.)"; "Original Sales Price (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Sales Price (internal).';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("GLN Point of Sale"; "GLN Point of Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Point of Sale.';
                }
                field("Sales Period Beginning"; "Sales Period Beginning")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning.';
                    Visible = false;
                }
                field("Sales Period End"; "Sales Period End")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End.';
                }
                field("Position No."; "Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                    Visible = false;
                }
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Origin EAN"; "Origin EAN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin EAN.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Sales Quantity"; "Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Quantity.';
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                    Visible = false;
                }
                field("Realized Sales Price"; "Realized Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Sales Price.';
                }
                field("Original Sales Price"; "Original Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Sales Price.';
                    Visible = false;
                }
                field("Sales Slip No."; "Sales Slip No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Slip No.';
                    Visible = false;
                }
                field("Time (Sales Slip)"; "Time (Sales Slip)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Time (Sales Slip).';
                    Visible = false;
                }
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                    Visible = false;
                }
                field("Reduction Type"; "Reduction Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Type.';
                    Visible = false;
                }
                label(Control5079217)
                {
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Set ignore Line (Selection)';
                    Tooltip = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.SetIgnoreLine(INSLSRPTLine_LT, true);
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
                        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.SetIgnoreLine(INSLSRPTLine_LT, false);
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
                        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.UpdateEAN(INSLSRPTLine_LT);
                        CurrPage.Update(false);
                    end;
                }
                action("Set no Unit Price (Selection)")
                {
                    ApplicationArea = All;
                    Caption = 'Set no Unit Price (Selection)';
                    Tooltip = 'Set no Unit Price (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.SetNoUnitPrice(INSLSRPTLine_LT, true);
                        CurrPage.Update(false);
                    end;
                }
                action("Reset no Unit Price (Selection)")
                {
                    ApplicationArea = All;
                    Caption = 'Reset no Unit Price (Selection)';
                    Tooltip = 'Reset no Unit Price (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
                        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTLine_LT);
                        INSLSRPTMgt_LC.SetNoUnitPrice(INSLSRPTLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action(EANs)
                {
                    ApplicationArea = All;
                    Caption = 'EANs';
                    Tooltip = 'EANs';
                    Image = ListPage;
                    RunObject = Page "BET FN EAN List";
                    RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                                  "Variant Code" = FIELD("Variant Code (internal)");
                }
            }
        }
    }
}

