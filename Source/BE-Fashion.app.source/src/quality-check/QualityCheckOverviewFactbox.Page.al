/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232678 "Quality Check Overview Factbox"
{
    Caption = 'Quality Check Overview Factbox';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Quality Check Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Tech. Status Comment"; "Tech. Status Comment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tech. Status Comment.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Open Document")
            {
                ApplicationArea = All;
                Caption = 'Open Document';
                Tooltip = 'Open Document';
                Image = CheckList;
                RunObject = Page "Quality Check";
                RunPageLink = "No." = FIELD("No.");
            }
        }
    }
}

