namespace BeTerna.Fashion.Commission.Setup;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595077 CommissionLines
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Commission Lines';
    PageType = List;
    SourceTable = CommissionLine;
    SourceTableView = sorting("Commission Code", "Line No.");
    AutoSplitKey = true;
    DelayedInsert = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Commission Code"; Rec."Commission Code")
                {
                    Editable = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Customer No."; Rec."Customer No.")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Minimum Amount (Document)"; Rec."Minimum Amount (Document)")
                {
                }
                field("Maximum Line Discount %"; Rec."Maximum Line Discount Rate")
                {
                }
                field("Commission %"; Rec."Commission Rate")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079207; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

