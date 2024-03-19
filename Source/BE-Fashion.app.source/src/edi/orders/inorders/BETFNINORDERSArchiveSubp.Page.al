/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407785 "BET FN IN ORDERS Archive Subp"
{
    // BEDAV BL 18.04.2016 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN ORDERS Line Archive";
    ApplicationArea = All;
    ObsoleteState = Pending;
    ObsoleteReason = '#30818 Pending removal - change in primary key.';
    ObsoleteTag = '23.5';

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
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ToolTip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ToolTip = 'Specifies the Variant Code (internal).';
                }
                field("Delivery Date (internal)"; Rec."Delivery Date (internal)")
                {
                    ToolTip = 'Specifies the Delivery Date (internal).';
                }
                field("Order Quantity (internal)"; Rec."Order Quantity (internal)")
                {
                    ToolTip = 'Specifies the Order Quantity (internal).';
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                    ToolTip = 'Specifies the Available Quantity.';
                }
                field("Not Available Quantity"; Rec."Not Available Quantity")
                {
                    ToolTip = 'Specifies the Not Available Quantity.';
                }
                field("Net Price (internal)"; Rec."Net Price (internal)")
                {
                    ToolTip = 'Specifies the Net Price (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    ToolTip = 'Specifies the Flag Main-/Sub Item.';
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
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    Visible = false;
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                    ToolTip = 'Specifies the Order Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the Unit of Measure.';
                    Visible = false;
                }
                field("Net Price"; Rec."Net Price")
                {
                    ToolTip = 'Specifies the Net Price.';
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                    ToolTip = 'Specifies the Suggested Retail Price.';
                    Visible = false;
                }
                field("Form-/Model Code"; Rec."Form-/Model Code")
                {
                    ToolTip = 'Specifies the Form-/Model Code.';
                    Visible = false;
                }
                field("Form-/Model Description"; Rec."Form-/Model Description")
                {
                    ToolTip = 'Specifies the Form-/Model Description.';
                    Visible = false;
                }
                field("Number of Packages"; Rec."Number of Packages")
                {
                    ToolTip = 'Specifies the Number of Packages.';
                    Visible = false;
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    ToolTip = 'Specifies the Packing Type.';
                    Visible = false;
                }
                field("Stock No."; Rec."Stock No.")
                {
                    ToolTip = 'Specifies the Stock No.';
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ToolTip = 'Specifies the GLN Branch.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}