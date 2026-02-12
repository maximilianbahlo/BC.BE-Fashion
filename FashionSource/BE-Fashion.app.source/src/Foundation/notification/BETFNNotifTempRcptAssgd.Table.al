/// <summary>
/// [notification]
/// Modules: 
/// </summary>
table 5232611 "BET FN Notif Temp Rcpt Assgd"
{
    Caption = 'Notification Template Receip. assigned';
    DrillDownPageId = "BET FN Notif Temp Rcpt Assgd";
    LookupPageId = "BET FN Notif Temp Rcpt Assgd";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(10; "Notification Template Code"; Code[10])
        {
            Caption = 'Notification Template Code';
            TableRelation = "BET FN Notification Tmplt Hdr";
        }
        field(20; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(30; "User ID"; Code[50])
        {
            Caption = 'User ID';
            TableRelation = "User Setup"."User ID";
            ToolTip = 'Specifies the User ID.';
        }
        field(40; "Receiver Type"; Option)
        {
            Caption = 'Receiver Type';
            OptionCaption = 'Action necessary,Information';
            OptionMembers = "Action necessary",Information;
            ToolTip = 'Specifies the Receiver Type.';
        }
    }

    keys
    {
        key(Key1; "Notification Template Code", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

