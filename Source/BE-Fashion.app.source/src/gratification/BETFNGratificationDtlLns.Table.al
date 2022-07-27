/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079249 "BET FN Gratification Dtl Lns"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Gratification Detail Lines';
    DataCaptionFields = "Document No.";
    DrillDownPageID = "BET FN Gratification Dtl Lns";
    LookupPageID = "BET FN Gratification Dtl Lns";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Gratification Header";
        }
        field(2; "Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
        }
        field(3; "Item Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
        }
        field(4; "Sales (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Sales (LCY)';
        }
        field(5; "Item Ledger Entry Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry Posting Date';
        }
        field(6; "Company Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Company Name';
            TableRelation = Company;
        }
        field(7; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'current,historical';
            OptionMembers = current,historical;
        }
        field(24; "Value Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Value Entry No.';
        }
        field(25; "Gratification %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gratification %';
        }
        field(26; "Gratification Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gratification Amount (LCY)';
        }
        field(30; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(31; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Released,Posted';
            OptionMembers = Open,Released,Posted;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; Status, "Item Ledger Entry No.", "Document No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Document No.", "Contact No.")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Sales (LCY)";
        }
        key(Key4; "Document No.", "Value Entry No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

