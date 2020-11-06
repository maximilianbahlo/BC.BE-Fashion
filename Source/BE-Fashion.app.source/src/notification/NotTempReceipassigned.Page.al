/// <summary>
/// [notification]
/// Modules: 
/// </summary>
page 5407545 "Not. Temp. Receip. assigned"
{
    AutoSplitKey = true;
    Caption = 'Receip. assigned';
    PageType = ListPart;
    SourceTable = "Not. Temp. Receip. assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("Receiver Type"; "Receiver Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver Type.';
                }
            }
        }
    }

    actions
    {
    }
}

