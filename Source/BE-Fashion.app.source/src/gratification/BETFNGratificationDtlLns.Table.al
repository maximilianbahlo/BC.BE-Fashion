/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079249 "BET FN Gratification Dtl Lns"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Gratification Detail Lines';
    DataCaptionFields = "Document No.";
    DrillDownPageId = "BET FN Gratification Dtl Lns";
    LookupPageId = "BET FN Gratification Dtl Lns";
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
        field(24; "Value Entry No."; Integer)
        {
            Caption = 'Value Entry No.';
        }
        field(25; "Gratification %"; Decimal)
        {
            Caption = 'Gratification %';
            ToolTip = 'Specifies the Gratification %.';
        }
        field(26; "Gratification Amount (LCY)"; Decimal)
        {
            Caption = 'Gratification Amount (LCY)';
            ToolTip = 'Specifies the Gratification Amount (LCY).';
        }
        field(30; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(31; Status; Option)
        {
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Document No.", "Contact No.")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "Sales (LCY)";
        }
        key(Key4; "Document No.", "Value Entry No.")
        {
            MaintainSiftIndex = false;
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

