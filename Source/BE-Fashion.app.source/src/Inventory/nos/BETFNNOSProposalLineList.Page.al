/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079377 "BET FN NOS Proposal Line List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'NOS Proposal Line List';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN NOS Proposal Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field("Pos."; Rec."Pos.")
                {
                }
                field("Line Type"; Rec."Line Type")
                {
                }
                field("Lot Code"; Rec."Lot Code")
                {
                }
                field("Price Group"; Rec."Price Group")
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Field 1"; Rec."Field 1")
                {
                }
                field("Field 2"; Rec."Field 2")
                {
                }
                field("Field 3"; Rec."Field 3")
                {
                }
                field("Field 4"; Rec."Field 4")
                {
                }
                field("Field 5"; Rec."Field 5")
                {
                }
                field("Field 6"; Rec."Field 6")
                {
                }
                field("Field 7"; Rec."Field 7")
                {
                }
                field("Field 8"; Rec."Field 8")
                {
                }
                field("Field 9"; Rec."Field 9")
                {
                }
                field("Field 10"; Rec."Field 10")
                {
                }
                field("Field 11"; Rec."Field 11")
                {
                }
                field("Field 12"; Rec."Field 12")
                {
                }
                field("Field 13"; Rec."Field 13")
                {
                }
                field("Field 14"; Rec."Field 14")
                {
                }
                field("Field 15"; Rec."Field 15")
                {
                }
                field("Field 16"; Rec."Field 16")
                {
                }
                field("Field 17"; Rec."Field 17")
                {
                }
                field("Field 18"; Rec."Field 18")
                {
                }
                field("Field 19"; Rec."Field 19")
                {
                }
                field("Field 20"; Rec."Field 20")
                {
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                }
                field("Unit Cost Amount"; Rec."Unit Cost Amount")
                {
                }
                field("Whole Sales Amount"; Rec."Whole Sales Amount")
                {
                }
                field("Gross Sales Amount"; Rec."Gross Sales Amount")
                {
                }
                field(Season; Rec.Season)
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("Lead Time"; Rec."Lead Time")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

