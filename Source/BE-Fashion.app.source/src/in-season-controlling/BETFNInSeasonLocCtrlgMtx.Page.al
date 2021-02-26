/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
page 5232684 "BET FN In Season Loc Ctrlg Mtx"
{
    // beterna BB GVO 15.11.17 - Feld "Location Name" hinzugefügt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'In-Season Controlling Branches';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN In Season Loc Cont Mtx";
    SourceTableView = SORTING("Branch Sales Rate", "Location Code")
                      ORDER(Descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Visible = false;
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Code.';
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Visible = false;
                }
                field("From Date"; Rec."From Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                    Visible = false;
                }
                field("To Date"; Rec."To Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("Colour Text"; Rec."Colour Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Text.';
                    Visible = false;
                }
                field("Branch Sales Rate"; Rec."Branch Sales Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch Sales Rate.';
                }
                field("Branch Stock Turnover"; Rec."Branch Stock Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch Stock Turnover.';
                }
                field("Branch Sales Quantity"; Rec."Branch Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch Sales Quantity.';
                }
                field("Branch Ending Inventory"; Rec."Branch Ending Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch Ending Inventory.';
                }
                field("Total Sales Rate"; Rec."Total Sales Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Sales Rate.';
                    Visible = false;
                }
                field("Total Stock Turnover"; Rec."Total Stock Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Stock Turnover.';
                    Visible = false;
                }
                field("Total Sales Quantity"; Rec."Total Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Sales Quantity.';
                    Visible = false;
                }
                field("Total Ending Inventory"; Rec."Total Ending Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Ending Inventory.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control67818; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control67819; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

