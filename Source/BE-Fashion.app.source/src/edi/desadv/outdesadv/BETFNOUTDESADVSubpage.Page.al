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
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ToolTip = 'Specifies the Customer Order No.';
                }
                field("Order Position No."; Rec."Order Position No.")
                {
                    ToolTip = 'Specifies the Order Position No.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ToolTip = 'Specifies the GLN of the customer.';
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
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    ObsoleteReason = '#29641 Deprecated because of field lenght';
                    ObsoleteState = Pending;
                    ObsoleteTag = '23.3';
                    Visible = false;
                    Enabled = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    ObsoleteReason = '#29641 Deprecated because of field lenght';
                    ObsoleteState = Pending;
                    ObsoleteTag = '23.3';
                    Visible = false;
                    Enabled = false;
                }
                field("Colour Descr."; Rec."Colour Descr.")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Item Descr."; Rec."Item Descr.")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Delivery Qty"; Rec."Delivery Qty")
                {
                    ToolTip = 'Specifies the Delivery Qty.';
                }
                field("Measuring Unit"; Rec."Measuring Unit")
                {
                    ToolTip = 'Specifies the Measuring Unit.';
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ToolTip = 'Specifies the Order Response No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    ToolTip = 'Specifies the GLN Distributive Channel.';
                }
                field("Additional Partner ID Vendor"; Rec."Additional Partner ID Vendor")
                {
                    ToolTip = 'Specifies the Additional Partner ID Vendor.';
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ToolTip = 'Specifies the GLN Branch.';
                }
                field("GLN Carrier"; Rec."GLN Carrier")
                {
                    ToolTip = 'Specifies the GLN Carrier.';
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ToolTip = 'Specifies the Purchasing Dept. Code.';
                }
                field(EPC; Rec.EPC)
                {
                    ToolTip = 'Specifies the EPC.';
                }
            }
        }
    }

    actions
    {
    }
}