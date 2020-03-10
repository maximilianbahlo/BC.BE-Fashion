page 5232684 "In-Season Loc. Cont. Matrix"
{
    // beterna BB GVO 15.11.17 - Feld "Location Name" hinzugefügt

    Caption = 'In-Season Controlling Branches';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "In-Season Loc. Cont. Matrix";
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
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Item No."; "Item No.")
                {
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                    Visible = false;
                }
                field("Size Run Code"; "Size Run Code")
                {
                    Visible = false;
                }
                field(Brand; Brand)
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                    Visible = false;
                }
                field("From Date"; "From Date")
                {
                    Visible = false;
                }
                field("To Date"; "To Date")
                {
                }
                field("Colour Text"; "Colour Text")
                {
                    Visible = false;
                }
                field("Branch Sales Rate"; "Branch Sales Rate")
                {
                }
                field("Branch Stock Turnover"; "Branch Stock Turnover")
                {
                }
                field("Branch Sales Quantity"; "Branch Sales Quantity")
                {
                }
                field("Branch Ending Inventory"; "Branch Ending Inventory")
                {
                }
                field("Total Sales Rate"; "Total Sales Rate")
                {
                    Visible = false;
                }
                field("Total Stock Turnover"; "Total Stock Turnover")
                {
                    Visible = false;
                }
                field("Total Sales Quantity"; "Total Sales Quantity")
                {
                    Visible = false;
                }
                field("Total Ending Inventory"; "Total Ending Inventory")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control67818; Links)
            {
            }
            systempart(Control67819; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

