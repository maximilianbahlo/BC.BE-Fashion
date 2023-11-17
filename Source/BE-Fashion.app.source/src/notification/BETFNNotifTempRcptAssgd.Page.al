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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the User ID.';
                }
                field("Receiver Type"; Rec."Receiver Type")
                {
                    ToolTip = 'Specifies the Receiver Type.';
                }
            }
        }
    }

    actions
    {
    }
}

