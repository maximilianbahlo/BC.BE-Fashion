/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079468 "BET FN IN SLSRPT Subpage"
{

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN SLSRPT Line";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN IN SLSRPT Line" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; Rec."Ignore Line")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("No Unit Price"; Rec."No Unit Price")
                {
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                }
                field("Sales Period Beginning (int.)"; Rec."Sales Period Beginning (int.)")
                {
                }
                field("Sales Period End (internal)"; Rec."Sales Period End (internal)")
                {
                }
                field("Posting Date (int.)"; Rec."Posting Date (int.)")
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field("Sales Quantity (internal)"; Rec."Sales Quantity (internal)")
                {
                }
                field("Line Amount"; Rec."Line Amount")
                {
                }
                field("Real. Gross Sales Price (int.)"; Rec."Real. Gross Sales Price (int.)")
                {
                }
                field("Realized Sls. Price (LCY int.)"; Rec."Realized Sls. Price (LCY int.)")
                {
                }
                field("Currency Factor (int.)"; Rec."Currency Factor (int.)")
                {
                }
                field("Real. Gross Sales Price VAT %"; Rec."Real. Gross Sales Price VAT %")
                {
                    Visible = false;
                }
                field("Realized Sales Price (int.)"; Rec."Realized Sales Price (int.)")
                {
                }
                field("Original Sales Price (int.)"; Rec."Original Sales Price (int.)")
                {
                }
                field("Original Sls. Price (LCY int.)"; Rec."Original Sls. Price (LCY int.)")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("GLN Point of Sale"; Rec."GLN Point of Sale")
                {
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    Visible = false;
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                }
                field("Position No."; Rec."Position No.")
                {
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                }
                field("Origin EAN"; Rec."Origin EAN")
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Visible = false;
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Visible = false;
                }
                field("Realized Sales Price"; Rec."Realized Sales Price")
                {
                }
                field("Original Sales Price"; Rec."Original Sales Price")
                {
                    Visible = false;
                }
                field("Sales Slip No."; Rec."Sales Slip No.")
                {
                    Visible = false;
                }
                field("Time (Sales Slip)"; Rec."Time (Sales Slip)")
                {
                    Visible = false;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    Visible = false;
                }
                field("Reduction Type"; Rec."Reduction Type")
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
            }
        }
    }
}