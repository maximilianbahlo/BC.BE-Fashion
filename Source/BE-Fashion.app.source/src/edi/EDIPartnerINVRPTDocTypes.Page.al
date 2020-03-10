page 5407790 "EDI Partner INVRPT Doc. Types"
{
    Caption = 'EDI Partner INVRPT Doc. Types';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "EDI Partner INVRPT Doc. Type";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    Visible = false;
                }
                field("INVRPT Document Type"; "INVRPT Document Type")
                {
                }
                field("Process Inventory"; "Process Inventory")
                {
                }
                field("Process Transfer"; "Process Transfer")
                {
                }
                field("Process Transit Transfer"; "Process Transit Transfer")
                {
                }
                field("Process Inventory Correction"; "Process Inventory Correction")
                {
                }
                field("Process Returned Quantity"; "Process Returned Quantity")
                {
                }
                field("Process Inventory Withdraw"; "Process Inventory Withdraw")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control71005; Notes)
            {
            }
            systempart(Control71006; Links)
            {
            }
        }
    }

    actions
    {
    }
}

