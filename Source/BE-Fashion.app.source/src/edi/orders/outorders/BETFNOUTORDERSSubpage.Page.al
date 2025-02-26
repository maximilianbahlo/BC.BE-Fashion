/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079462 "BET FN OUT ORDERS Subpage"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN OUT ORDERS Line";
    ApplicationArea = All;
    Extensible = true;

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
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                }
                field("Customer Item No."; Rec."Customer Item No.")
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
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Net Price"; Rec."Net Price")
                {
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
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
                }
            }
        }
    }

    actions
    {
    }
}