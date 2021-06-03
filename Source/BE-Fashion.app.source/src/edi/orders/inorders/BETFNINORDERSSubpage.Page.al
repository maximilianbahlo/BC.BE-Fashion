#if ONPREM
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
                    Tooltip = 'Specifies if line is ignored.';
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
                field("Delivery Date (internal)"; Rec."Delivery Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Date (internal).';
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
                field("Order Quantity (internal)"; Rec."Order Quantity (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity (internal).';
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Available Quantity.';
                }
                field("Not Available Quantity"; Rec."Not Available Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Not Available Quantity.';
                }
                field("Net Price (internal)"; Rec."Net Price (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Price (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                    Enabled = false;
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Flag Main-/Sub Item.';
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Enabled = false;
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Enabled = false;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Enabled = false;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Enabled = false;
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Enabled = false;
                    Visible = false;
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                    Visible = false;
                }
                field("Net Price"; Rec."Net Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Price.';
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Suggested Retail Price.';
                    Enabled = false;
                    Visible = false;
                }
                field("Form-/Model Code"; Rec."Form-/Model Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Code.';
                    Enabled = false;
                    Visible = false;
                }
                field("Form-/Model Description"; Rec."Form-/Model Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Form-/Model Description.';
                    Enabled = false;
                    Visible = false;
                }
                field("Number of Packages"; Rec."Number of Packages")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of Packages.';
                    Enabled = false;
                    Visible = false;
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Type.';
                    Enabled = false;
                    Visible = false;
                }
                field("Stock No."; Rec."Stock No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stock No.';
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Branch.';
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
                    ApplicationArea = All;
                    Caption = 'Set ignore Line (Selection)';
                    Tooltip = 'Set ignore Line (Selection)';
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
                    ApplicationArea = All;
                    Caption = 'Reset ignore Line (Selection)';
                    Tooltip = 'Reset ignore Line (Selection)';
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
                    ApplicationArea = All;
                    Caption = 'Change EAN';
                    Tooltip = 'Change EAN';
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
#endif