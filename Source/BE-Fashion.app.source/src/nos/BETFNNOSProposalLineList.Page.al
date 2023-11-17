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

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field("Pos."; Rec."Pos.")
                {
                    ToolTip = 'Specifies "Pos.".';
                }
                field("Line Type"; Rec."Line Type")
                {
                    ToolTip = 'Specifies the Line Type.';
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ToolTip = 'Specifies the Lot Code.';
                }
                field("Price Group"; Rec."Price Group")
                {
                    ToolTip = 'Specifies the Customer Price Group.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Field 1"; Rec."Field 1")
                {
                    ToolTip = 'Specifies the Field 1.';
                }
                field("Field 2"; Rec."Field 2")
                {
                    ToolTip = 'Specifies the Field 2.';
                }
                field("Field 3"; Rec."Field 3")
                {
                    ToolTip = 'Specifies the Field 3.';
                }
                field("Field 4"; Rec."Field 4")
                {
                    ToolTip = 'Specifies the Field 4.';
                }
                field("Field 5"; Rec."Field 5")
                {
                    ToolTip = 'Specifies the Field 5.';
                }
                field("Field 6"; Rec."Field 6")
                {
                    ToolTip = 'Specifies the Field 6.';
                }
                field("Field 7"; Rec."Field 7")
                {
                    ToolTip = 'Specifies the Field 7.';
                }
                field("Field 8"; Rec."Field 8")
                {
                    ToolTip = 'Specifies the Field 8.';
                }
                field("Field 9"; Rec."Field 9")
                {
                    ToolTip = 'Specifies the Field 9.';
                }
                field("Field 10"; Rec."Field 10")
                {
                    ToolTip = 'Specifies the Field 10.';
                }
                field("Field 11"; Rec."Field 11")
                {
                    ToolTip = 'Specifies the Field 11.';
                }
                field("Field 12"; Rec."Field 12")
                {
                    ToolTip = 'Specifies the Field 12.';
                }
                field("Field 13"; Rec."Field 13")
                {
                    ToolTip = 'Specifies the Field 13.';
                }
                field("Field 14"; Rec."Field 14")
                {
                    ToolTip = 'Specifies the Field 14.';
                }
                field("Field 15"; Rec."Field 15")
                {
                    ToolTip = 'Specifies the Field 15.';
                }
                field("Field 16"; Rec."Field 16")
                {
                    ToolTip = 'Specifies the Field 16.';
                }
                field("Field 17"; Rec."Field 17")
                {
                    ToolTip = 'Specifies the Field 17.';
                }
                field("Field 18"; Rec."Field 18")
                {
                    ToolTip = 'Specifies the Field 18.';
                }
                field("Field 19"; Rec."Field 19")
                {
                    ToolTip = 'Specifies the Field 19.';
                }
                field("Field 20"; Rec."Field 20")
                {
                    ToolTip = 'Specifies the Field 20.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ToolTip = 'Specifies the Total Quantity.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ToolTip = 'Specifies the Unit Cost.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                    ToolTip = 'Specifies the Gross Sales Price.';
                }
                field("Unit Cost Amount"; Rec."Unit Cost Amount")
                {
                    ToolTip = 'Specifies the Unit Cost Amount.';
                }
                field("Whole Sales Amount"; Rec."Whole Sales Amount")
                {
                    ToolTip = 'Specifies the Whole Sales Amount.';
                }
                field("Gross Sales Amount"; Rec."Gross Sales Amount")
                {
                    ToolTip = 'Specifies the Gross Sales Amount.';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                }
                field("Lead Time"; Rec."Lead Time")
                {
                    ToolTip = 'Specifies the Lead Time.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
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

