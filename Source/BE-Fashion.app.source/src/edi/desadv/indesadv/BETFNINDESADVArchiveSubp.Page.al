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
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                }
                field("Delivery Qty (internal)"; Rec."Delivery Qty (internal)")
                {
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                }
                field("Location Name (int.)"; Rec."Location Name (int.)")
                {
                }
                field("Purchase Price (int.)"; Rec."Purchase Price (int.)")
                {
                }
                field("Purchase Order No. (int.)"; Rec."Purchase Order No. (int.)")
                {
                }
                field("Purchase Order Line No. (int.)"; Rec."Purchase Order Line No. (int.)")
                {
                }
                field("Whse. Rcpt. No. (int.)"; Rec."Whse. Rcpt. No. (int.)")
                {
                }
                field("Whse. Rcpt. Line No. (int.)"; Rec."Whse. Rcpt. Line No. (int.)")
                {
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                }
                field("Vendor No. (int.)"; Rec."Vendor No. (int.)")
                {
                }
                field("Vendor Order No. (int.)"; Rec."Vendor Order No. (int.)")
                {
                }
                field("VERPAC Line No."; Rec."VERPAC Line No.")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Position No."; Rec."Position No.")
                {
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                }
                field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
                {
                }
                field("Shipping Date"; Rec."Shipping Date")
                {
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                }
                field("Order Position No."; Rec."Order Position No.")
                {
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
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
                field("Item Description"; Rec."Item Description")
                {
                    Visible = false;
                }
                field("Delivery Qty"; Rec."Delivery Qty")
                {
                }
                field("Measuring Unit"; Rec."Measuring Unit")
                {
                    Visible = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    Visible = false;
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    Visible = false;
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    Visible = false;
                }
                field("GLN Carrier"; Rec."GLN Carrier")
                {
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    Visible = false;
                }
                field(EPC; Rec.EPC)
                {
                    Visible = false;
                }
                field(EK; Rec.EK)
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}