/// <summary>
/// [notification]
/// Modules: 
/// </summary>
table 5232611 "Not. Temp. Receip. assigned"
{
    Caption = 'Notification Template Receip. assigned';
    DrillDownPageID = "Not. Temp. Receip. assigned";
    LookupPageID = "Not. Temp. Receip. assigned";

    fields
    {
        field(10; "Notification Template Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Notification Template Code';
            TableRelation = "Notification Template Header";
        }
        field(20; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(30; "User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'User ID';
            TableRelation = "User Setup"."User ID";
        }
        field(40; "Receiver Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Receiver Type';
            OptionCaption = 'Action necessary,Information';
            OptionMembers = "Action necessary",Information;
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

