/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407724 "BET FN MDE Session Information"
{
    Caption = 'MDE Session Information';
    Editable = false;
    PageType = Card;
    SourceTable = Session;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            field("Connection ID"; Rec."Connection ID")
            {
                ToolTip = 'Specifies the value of the Connection ID field.';
                Caption = 'Connection ID';
            }
            field("User ID"; Rec."User ID")
            {
                ToolTip = 'Specifies the value of the User ID field.';
                Caption = 'User ID';
            }
            field("Login Time"; Rec."Login Time")
            {
                ToolTip = 'Specifies the value of the Login Time field.';
                Caption = 'Login Time';
            }
            field("Login Date"; Rec."Login Date")
            {
                ToolTip = 'Specifies the value of the Login Date field.';
                Caption = 'Login Date';
            }
            field("Database Name"; Rec."Database Name")
            {
                ToolTip = 'Specifies the value of the Database Name field.';
                Caption = 'Database Name';
            }
            field("Application Name"; Rec."Application Name")
            {
                ToolTip = 'Specifies the value of the Application Name field.';
                Caption = 'Applikation Name';
            }
            field("Login Type"; Rec."Login Type")
            {
                ToolTip = 'Specifies the value of the Login Type field.';
                Caption = 'Login Type';
            }
            field("Host Name"; Rec."Host Name")
            {
                ToolTip = 'Specifies the value of the Host Name field.';
                Caption = 'Host Name';
            }
        }
    }

    actions
    {
    }
}

