#if ONPREM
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
                    Tooltip = 'Specifies if the line has an processing error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN (internal).';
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
                field("Delivery Qty (internal)"; Rec."Delivery Qty (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Qty (internal).';
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code (internal).';
                }
                field("Location Name (int.)"; Rec."Location Name (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name (internal).';
                }
                field("Purchase Price (int.)"; Rec."Purchase Price (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Price (internal).';
                }
                field("Purchase Order No. (int.)"; Rec."Purchase Order No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order No. (internal).';
                }
                field("Purchase Order Line No. (int.)"; Rec."Purchase Order Line No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order Line No. (internal).';
                }
                field("Whse. Rcpt. No. (int.)"; Rec."Whse. Rcpt. No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whse. Rcpt. No. (internal).';
                }
                field("Whse. Rcpt. Line No. (int.)"; Rec."Whse. Rcpt. Line No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whse. Rcpt. Line No. (internal).';
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No. (internal).';
                }
                field("Vendor No. (int.)"; Rec."Vendor No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No. (internal).';
                }
                field("Vendor Order No. (int.)"; Rec."Vendor Order No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No. (internal).';
                }
                field("VERPAC Line No."; Rec."VERPAC Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VERPAC Line No.';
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
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No.';
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No.';
                }
                field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt Date.';
                }
                field("Shipping Date"; Rec."Shipping Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Date.';
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                }
                field("Order Position No."; Rec."Order Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Position No.';
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the consignee.';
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
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Visible = false;
                }
                field("Delivery Qty"; Rec."Delivery Qty")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Qty.';
                }
                field("Measuring Unit"; Rec."Measuring Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Measuring Unit.';
                    Visible = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No.';
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Distributive Channel.';
                    Visible = false;
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Additional Partner ID Vendor.';
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Branch.';
                    Visible = false;
                }
                field("GLN Carrier"; Rec."GLN Carrier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Carrier.';
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                    Visible = false;
                }
                field(EPC; Rec.EPC)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EPC.';
                    Visible = false;
                }
                field(EK; Rec.EK)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EK.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}
#endif