/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079497 "BET FN OUT DESADV Subpage"
{
    // BEDAV BL 02.01.2017 : Feld "EPC" eingefügt

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN OUT DESADV Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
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
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                }
                field("Order Position No."; Rec."Order Position No.")
                {
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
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
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ObsoleteReason = '#29641 Deprecated because of field lenght';
                    ObsoleteState = Pending;
                    ObsoleteTag = '23.3';
                    Visible = false;
                    Enabled = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ObsoleteReason = '#29641 Deprecated because of field lenght';
                    ObsoleteState = Pending;
                    ObsoleteTag = '23.3';
                    Visible = false;
                    Enabled = false;
                }
                field("Colour Descr."; Rec."Colour Descr.")
                {
                }
                field("Item Descr."; Rec."Item Descr.")
                {
                }
                field("Delivery Qty"; Rec."Delivery Qty")
                {
                }
                field("Measuring Unit"; Rec."Measuring Unit")
                {
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                }
                field("GLN Carrier"; Rec."GLN Carrier")
                {
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                }
                field(EPC; Rec.EPC)
                {
                }
            }
        }
    }

    actions
    {
    }
}