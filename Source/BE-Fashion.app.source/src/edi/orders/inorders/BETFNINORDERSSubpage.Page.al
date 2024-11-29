/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079459 "BET FN IN ORDERS Subpage"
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
    SourceTable = "BET FN IN Orders Line";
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
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Delivery Date (internal)"; Rec."Delivery Date (internal)")
                {
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                }
                field("Order Quantity (internal)"; Rec."Order Quantity (internal)")
                {
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                }
                field("Not Available Quantity"; Rec."Not Available Quantity")
                {
                }
                field("Net Price (internal)"; Rec."Net Price (internal)")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Position No."; Rec."Position No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    Enabled = false;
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
                    Enabled = false;
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    Enabled = false;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Visible = false;
                }
                field("Net Price"; Rec."Net Price")
                {
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Form-/Model Code"; Rec."Form-/Model Code")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Form-/Model Description"; Rec."Form-/Model Description")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Number of Packages"; Rec."Number of Packages")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Stock No."; Rec."Stock No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    Enabled = false;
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
                        INORDERSLine_LT: Record "BET FN IN Orders Line";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INORDERSLine_LT);
                        INORDERSMgt_LC.SetIgnoreLine(INORDERSLine_LT, true);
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
                        INORDERSLine_LT: Record "BET FN IN Orders Line";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INORDERSLine_LT);
                        INORDERSMgt_LC.SetIgnoreLine(INORDERSLine_LT, false);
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
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                    begin
                        INORDERSMgt_LC.UpdateEAN(Rec);
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }
}