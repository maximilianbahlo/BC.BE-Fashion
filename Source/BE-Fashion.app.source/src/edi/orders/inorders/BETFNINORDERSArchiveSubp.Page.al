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
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                }
                field("Delivery Date (internal)"; Rec."Delivery Date (internal)")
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
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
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
                field("Item Description"; Rec."Item Description")
                {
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
                    Visible = false;
                }
                field("Form-/Model Code"; Rec."Form-/Model Code")
                {
                    Visible = false;
                }
                field("Form-/Model Description"; Rec."Form-/Model Description")
                {
                    Visible = false;
                }
                field("Number of Packages"; Rec."Number of Packages")
                {
                    Visible = false;
                }
                field("Packing Type"; Rec."Packing Type")
                {
                    Visible = false;
                }
                field("Stock No."; Rec."Stock No.")
                {
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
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