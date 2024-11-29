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
    SourceTableView = sorting("Branch Sales Rate", "Location Code")
                      order(descending);

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Location Name"; Rec."Location Name")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Visible = false;
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    Visible = false;
                }
                field("From Date"; Rec."From Date")
                {
                    Visible = false;
                }
                field("To Date"; Rec."To Date")
                {
                }
                field("Colour Text"; Rec."Colour Text")
                {
                    Visible = false;
                }
                field("Branch Sales Rate"; Rec."Branch Sales Rate")
                {
                }
                field("Branch Stock Turnover"; Rec."Branch Stock Turnover")
                {
                }
                field("Branch Sales Quantity"; Rec."Branch Sales Quantity")
                {
                }
                field("Branch Ending Inventory"; Rec."Branch Ending Inventory")
                {
                }
                field("Total Sales Rate"; Rec."Total Sales Rate")
                {
                    Visible = false;
                }
                field("Total Stock Turnover"; Rec."Total Stock Turnover")
                {
                    Visible = false;
                }
                field("Total Sales Quantity"; Rec."Total Sales Quantity")
                {
                    Visible = false;
                }
                field("Total Ending Inventory"; Rec."Total Ending Inventory")
                {
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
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

