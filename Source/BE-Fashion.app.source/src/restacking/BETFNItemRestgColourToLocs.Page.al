/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
page 5581077 "BET FN Item Restg ColourToLocs"
{
    Caption = 'Item Restacking Colour To Locations';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Item Restg Colour ToLoc";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Code field.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Description field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("Source Company"; Rec."Source Company")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Source Company field.';
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Name field.';
                }
                field("Location Address"; Rec."Location Address")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Address field.';
                }
                field("Location City"; Rec."Location City")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location City field.';
                }
                field("Location Post Code"; Rec."Location Post Code")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Post Code field.';
                }
                field("Location Country/Region Code"; Rec."Location Country/Region Code")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Country/Region Code field.';
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Inventory field.';
                }
                field("First Receipt Date"; Rec."First Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the First Receipt Date field.';
                }
                field("No. of Weeks First Receipt"; Rec."No. of Weeks First Receipt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. of Weeks First Receipt field.';
                }
                field("Sales Rate Colour"; Rec."Sales Rate Colour")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Rate Colour field.';
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Gross Sales Price field.';
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Direct Unit Cost field.';
                }
                field("Sales Margin"; Rec."Sales Margin")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Margin field.';
                }
                field("Sales Margin %"; Rec."Sales Margin %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Margin % field.';
                }
                field("Cust. Price Group"; Rec."Cust. Price Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer Price Group field.';
                }
                field("Sequence of Sorting"; Rec."Sequence of Sorting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sequence of Receive field.';
                }
                field("Quantity to Receive"; Rec."Quantity to Receive")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity to Receive field.';
                }
                field("Modified Manually"; Rec."Modified Manually")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Modified Manually field.';
                }
            }
        }
    }

    actions
    {
    }
}

