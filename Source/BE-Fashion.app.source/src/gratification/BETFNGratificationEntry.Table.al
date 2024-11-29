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
    DrillDownPageId = "BET FN Gratification Entries";
    LookupPageId = "BET FN Gratification Entries";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Gratification Header";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            ToolTip = 'Specifies the Contact No.';
        }
        field(3; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            ToolTip = 'Specifies the Item Ledger Entry No.';
        }
        field(4; "Sales (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Sales (LCY)';
            ToolTip = 'Specifies the Sales (LCY).';
        }
        field(5; "Item Ledger Entry Posting Date"; Date)
        {
            Caption = 'Item Ledger Entry Posting Date';
            ToolTip = 'Specifies the Item Ledger Entry Posting Date.';
        }
        field(6; "Company Name"; Text[30])
        {
            Caption = 'Company Name';
            TableRelation = Company;
        }
        field(7; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'current,historical';
            OptionMembers = current,historical;
        }
        field(21; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(22; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
        }
        field(23; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(24; "Value Entry No."; Integer)
        {
            Caption = 'Value Entry No.';
        }
        field(25; "Gratification %"; Decimal)
        {
            Caption = 'Gratification %';
        }
        field(26; "Gratification Amount (Exp.)"; Decimal)
        {
            Caption = 'Gratification Amount (Exp.)';
            ToolTip = 'Specifies the Gratification Amount (Exp.).';
        }
        field(27; Open; Boolean)
        {
            Caption = 'Open';
        }
        field(28; "Gratification Amount (Actual)"; Decimal)
        {
            Caption = 'Gratification Amount (Actual)';
            ToolTip = 'Specifies the Gratification Amount (Actual).';
        }
        field(29; "Destination Document No."; Code[20])
        {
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Contact No.", "Item Ledger Entry Posting Date")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "Gratification Amount (Exp.)", "Gratification Amount (Actual)";
        }
        key(Key4; "Document No.", "Contact No.")
        {
            MaintainSiftIndex = false;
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

