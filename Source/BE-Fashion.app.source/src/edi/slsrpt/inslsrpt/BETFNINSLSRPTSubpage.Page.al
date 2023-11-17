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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; Rec."Ignore Line")
                {
                    ToolTip = 'Specifies if line is ignored.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("No Unit Price"; Rec."No Unit Price")
                {
                    ToolTip = 'Specifies the No Unit Price.';
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ToolTip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ToolTip = 'Specifies the Variant Code (internal).';
                }
                field("Sales Period Beginning (int.)"; Rec."Sales Period Beginning (int.)")
                {
                    ToolTip = 'Specifies the Sales Period Beginning (internal).';
                }
                field("Sales Period End (internal)"; Rec."Sales Period End (internal)")
                {
                    ToolTip = 'Specifies the Sales Period End (internal).';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Sales Quantity (internal)"; Rec."Sales Quantity (internal)")
                {
                    ToolTip = 'Specifies the Sales Quantity (internal).';
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ToolTip = 'Specifies the Line Amount.';
                }
                field("Real. Gross Sales Price (int.)"; Rec."Real. Gross Sales Price (int.)")
                {
                    ToolTip = 'Specifies the Real. Gross Sales Price (internal).';
                }
                field("Real. Gross Sales Price VAT %"; Rec."Real. Gross Sales Price VAT %")
                {
                    ToolTip = 'Specifies the Real. Gross Sales Price VAT %.';
                    Visible = false;
                }
                field("Realized Sales Price (int.)"; Rec."Realized Sales Price (int.)")
                {
                    ToolTip = 'Specifies the Realized Sales Price (internal).';
                }
                field("Original Sales Price (int.)"; Rec."Original Sales Price (int.)")
                {
                    ToolTip = 'Specifies the Original Sales Price (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("GLN Point of Sale"; Rec."GLN Point of Sale")
                {
                    ToolTip = 'Specifies the GLN Point of Sale.';
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ToolTip = 'Specifies the Sales Period Beginning.';
                    Visible = false;
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ToolTip = 'Specifies the Sales Period End.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field("Origin EAN"; Rec."Origin EAN")
                {
                    ToolTip = 'Specifies the Origin EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ToolTip = 'Specifies the Sales Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the Unit of Measure.';
                    Visible = false;
                }
                field("Realized Sales Price"; Rec."Realized Sales Price")
                {
                    ToolTip = 'Specifies the Realized Sales Price.';
                }
                field("Original Sales Price"; Rec."Original Sales Price")
                {
                    ToolTip = 'Specifies the Original Sales Price.';
                    Visible = false;
                }
                field("Sales Slip No."; Rec."Sales Slip No.")
                {
                    ToolTip = 'Specifies the Sales Slip No.';
                    Visible = false;
                }
                field("Time (Sales Slip)"; Rec."Time (Sales Slip)")
                {
                    ToolTip = 'Specifies the Time (Sales Slip).';
                    Visible = false;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the Customer No.';
                    Visible = false;
                }
                field("Reduction Type"; Rec."Reduction Type")
                {
                    ToolTip = 'Specifies the Reduction Type.';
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
        area(Processing)
        {
            group("Fun&ction")
            {
                Caption = 'Function';
                action("Set ignore Line (Selection)")
                {
                    Caption = 'Set ignore Line (Selection)';
                    ToolTip = 'Set ignore Line (Selection)';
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
                    Caption = 'Reset ignore Line (Selection)';
                    ToolTip = 'Reset ignore Line (Selection)';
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
                    Caption = 'Change EAN';
                    ToolTip = 'Change EAN';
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
                    Caption = 'Set no Unit Price (Selection)';
                    ToolTip = 'Set no Unit Price (Selection)';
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
                    Caption = 'Reset no Unit Price (Selection)';
                    ToolTip = 'Reset no Unit Price (Selection)';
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
                    Caption = 'EAN Codes';
                    ToolTip = 'Open the list of EAN Codes.';
                    Image = ListPage;
                    RunObject = page "BET FN EAN List";
                    RunPageLink = "Item No." = field("Item No. (internal)"),
                                  "Variant Code" = field("Variant Code (internal)");
                }
            }
        }
    }
}