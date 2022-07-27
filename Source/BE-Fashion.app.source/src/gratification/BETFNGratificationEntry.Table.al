/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079244 "BET FN Gratification Entry"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet
    // BEDAV HW 27.10.15 - ID(565) Lookup/DrilldownPageID 5232702 statt 5079249

    Caption = 'Gratification Entry';
    DataCaptionFields = "Document No.";
    DrillDownPageID = "BET FN Gratification Entries";
    LookupPageID = "BET FN Gratification Entries";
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
        field(21; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(22; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(23; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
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
        field(26; "Gratification Amount (Exp.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gratification Amount (Exp.)';
        }
        field(27; Open; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Open';
        }
        field(28; "Gratification Amount (Actual)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gratification Amount (Actual)';
        }
        field(29; "Destination Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Document No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item Ledger Entry No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Contact No.", "Item Ledger Entry Posting Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Gratification Amount (Exp.)", "Gratification Amount (Actual)";
        }
        key(Key4; "Document No.", "Contact No.")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Gratification Amount (Exp.)";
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

