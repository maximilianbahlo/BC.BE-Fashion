namespace BeTerna.Fashion.Inventory.Lot.Document;

using Microsoft.Purchases.Document;
using System.Security.User;

table 5618867 "Purch Order Matrix Rec Lock"
{
    Caption = 'Matrix Record Lock';
    DataClassification = CustomerContent;
    AllowInCustomizations = AsReadOnly;
    DrillDownPageId = "Purch Order Matrix Rec Locks";
    LookupPageId = "Purch Order Matrix Rec Locks";
    Access = Public;
    DataPerCompany = true;
    Extensible = true;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry no.';
        }
        field(2; "Source Type"; Enum "Purchase Document Type")
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the source type.';
        }
        field(3; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the source no.';
        }
        field(4; "User ID"; Code[50])
        {
            Caption = 'User ID';
            ToolTip = 'Specifies the User ID.';
            TableRelation = "User Setup"."User ID";
        }
        field(5; "Date/Time"; DateTime)
        {
            Caption = 'Date/Time';
            ToolTip = 'Specifies the date and time.';
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(key2; "Source No.", "Source Type")
        {
        }
    }
}
