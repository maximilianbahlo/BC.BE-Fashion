/// <summary>
/// [notification]
/// Modules: 
/// </summary>
page 5407545 "BET FN Notif Temp Rcpt Assgd"
{
    AutoSplitKey = true;
    Caption = 'Receip. assigned';
    PageType = ListPart;
    SourceTable = "BET FN Notif Temp Rcpt Assgd";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("Receiver Type"; Rec."Receiver Type")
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

