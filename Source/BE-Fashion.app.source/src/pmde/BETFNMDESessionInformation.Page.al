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
    
    layout
    {
        area(content)
        {
            field("Connection ID"; Rec."Connection ID")
            {
                Tooltip = 'Specifies the value of the Connection ID field.';
                ApplicationArea = All;
                Caption = 'Connection ID';
            }
            field("User ID"; Rec."User ID")
            {
                Tooltip = 'Specifies the value of the User ID field.';
                ApplicationArea = All;
                Caption = 'User ID';
            }
            field("Login Time"; Rec."Login Time")
            {
                Tooltip = 'Specifies the value of the Login Time field.';
                ApplicationArea = All;
                Caption = 'Login Time';
            }
            field("Login Date"; Rec."Login Date")
            {
                Tooltip = 'Specifies the value of the Login Date field.';
                ApplicationArea = All;
                Caption = 'Login Date';
            }
            field("Database Name"; Rec."Database Name")
            {
                Tooltip = 'Specifies the value of the Database Name field.';
                ApplicationArea = All;
                Caption = 'Database Name';
            }
            field("Application Name"; Rec."Application Name")
            {
                Tooltip = 'Specifies the value of the Application Name field.';
                ApplicationArea = All;
                Caption = 'Applikation Name';
            }
            field("Login Type"; Rec."Login Type")
            {
                Tooltip = 'Specifies the value of the Login Type field.';
                ApplicationArea = All;
                Caption = 'Login Type';
            }
            field("Host Name"; Rec."Host Name")
            {
                Tooltip = 'Specifies the value of the Host Name field.';
                ApplicationArea = All;
                Caption = 'Host Name';
            }
        }
    }

    actions
    {
    }
}

