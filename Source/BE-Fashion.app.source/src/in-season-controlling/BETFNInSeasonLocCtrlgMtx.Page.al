/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
page 5232684 "BET FN In Season Loc Ctrlg Mtx"
{
    // beterna BB GVO 15.11.17 - Feld "Location Name" hinzugefügt

    ApplicationArea = All;
    UsageCategory = Administration;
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
                field("Location Name"; "Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Visible = false;
                }
                field("Size Run Code"; "Size Run Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Code.';
                    Visible = false;
                }
                field(Brand; Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                    Visible = false;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Visible = false;
                }
                field("From Date"; "From Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                    Visible = false;
                }
                field("To Date"; "To Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("Colour Text"; "Colour Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Text.';
                    Visible = false;
                }
                field("Branch Sales Rate"; "Branch Sales Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch Sales Rate.';
                }
                field("Branch Stock Turnover"; "Branch Stock Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch Stock Turnover.';
                }
                field("Branch Sales Quantity"; "Branch Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch Sales Quantity.';
                }
                field("Branch Ending Inventory"; "Branch Ending Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch Ending Inventory.';
                }
                field("Total Sales Rate"; "Total Sales Rate")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Sales Rate.';
                    Visible = false;
                }
                field("Total Stock Turnover"; "Total Stock Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Stock Turnover.';
                    Visible = false;
                }
                field("Total Sales Quantity"; "Total Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Sales Quantity.';
                    Visible = false;
                }
                field("Total Ending Inventory"; "Total Ending Inventory")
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

