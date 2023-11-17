/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079432 "BET FN IN DESADV Archive Subp"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN DESADV Line Arch";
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
                    ToolTip = 'Specifies if Line is ignored.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the line has an processing error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                    ToolTip = 'Specifies the EAN (internal).';
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ToolTip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ToolTip = 'Specifies the Variant Code (internal).';
                }
                field("Delivery Qty (internal)"; Rec."Delivery Qty (internal)")
                {
                    ToolTip = 'Specifies the Delivery Qty (internal).';
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                    ToolTip = 'Specifies the Location Code (internal).';
                }
                field("Location Name (int.)"; Rec."Location Name (int.)")
                {
                    ToolTip = 'Specifies the Location Name (internal).';
                }
                field("Purchase Price (int.)"; Rec."Purchase Price (int.)")
                {
                    ToolTip = 'Specifies the Purchase Price (internal).';
                }
                field("Purchase Order No. (int.)"; Rec."Purchase Order No. (int.)")
                {
                    ToolTip = 'Specifies the Purchase Order No. (internal).';
                }
                field("Purchase Order Line No. (int.)"; Rec."Purchase Order Line No. (int.)")
                {
                    ToolTip = 'Specifies the Purchase Order Line No. (internal).';
                }
                field("Whse. Rcpt. No. (int.)"; Rec."Whse. Rcpt. No. (int.)")
                {
                    ToolTip = 'Specifies the Whse. Rcpt. No. (internal).';
                }
                field("Whse. Rcpt. Line No. (int.)"; Rec."Whse. Rcpt. Line No. (int.)")
                {
                    ToolTip = 'Specifies the Whse. Rcpt. Line No. (internal).';
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                    ToolTip = 'Specifies the Delivery Receipt No. (internal).';
                }
                field("Vendor No. (int.)"; Rec."Vendor No. (int.)")
                {
                    ToolTip = 'Specifies the Vendor No. (internal).';
                }
                field("Vendor Order No. (int.)"; Rec."Vendor Order No. (int.)")
                {
                    ToolTip = 'Specifies the Vendor Order No. (internal).';
                }
                field("VERPAC Line No."; Rec."VERPAC Line No.")
                {
                    ToolTip = 'Specifies the VERPAC Line No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ToolTip = 'Specifies the Vendor Order No.';
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ToolTip = 'Specifies the Delivery Receipt No.';
                }
                field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
                {
                    ToolTip = 'Specifies the Delivery Receipt Date.';
                }
                field("Shipping Date"; Rec."Shipping Date")
                {
                    ToolTip = 'Specifies the Shipping Date.';
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ToolTip = 'Specifies the Customer Order No.';
                }
                field("Order Position No."; Rec."Order Position No.")
                {
                    ToolTip = 'Specifies the Order Position No.';
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ToolTip = 'Specifies the GLN of the customer.';
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ToolTip = 'Specifies the GLN of the vendor.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ToolTip = 'Specifies the GLN of the consignee.';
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
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    Visible = false;
                }
                field("Delivery Qty"; Rec."Delivery Qty")
                {
                    ToolTip = 'Specifies the Delivery Qty.';
                }
                field("Measuring Unit"; Rec."Measuring Unit")
                {
                    ToolTip = 'Specifies the Measuring Unit.';
                    Visible = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ToolTip = 'Specifies the Order Response No.';
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    ToolTip = 'Specifies the GLN Distributive Channel.';
                    Visible = false;
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    ToolTip = 'Specifies the Additional Partner ID Vendor.';
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ToolTip = 'Specifies the GLN Branch.';
                    Visible = false;
                }
                field("GLN Carrier"; Rec."GLN Carrier")
                {
                    ToolTip = 'Specifies the GLN Carrier.';
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ToolTip = 'Specifies the Purchasing Dept. Code.';
                    Visible = false;
                }
                field(EPC; Rec.EPC)
                {
                    ToolTip = 'Specifies the EPC.';
                    Visible = false;
                }
                field(EK; Rec.EK)
                {
                    ToolTip = 'Specifies the EK.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}