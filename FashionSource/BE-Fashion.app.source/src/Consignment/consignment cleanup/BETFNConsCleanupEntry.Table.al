table 5079453 "BET FN Cons. Cleanup Entry"
{
    Caption = 'Consignment Cleanup Entry';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    LookupPageId = "BET FN Cons. Cleanup Entries";
    DrillDownPageId = "BET FN Cons. Cleanup Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            BlankZero = true;
            NotBlank = true;
            ToolTip = 'The entry number of the consignment cleanup entry.';
            AutoIncrement = true;
        }

        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            Editable = false;
            TableRelation = "Vendor"."No.";
            ToolTip = 'The vendor number of the source item ledger entry.';
        }

        field(11; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            Editable = false;
            ToolTip = 'The posting date of the cleanup document.';
        }

        field(12; "Document Type"; Enum "BET FN Cons. Cleanup Doc. Type")
        {
            Caption = 'Document Type';
            Editable = false;
            ToolTip = 'The type of the cleanup document.';
        }

        field(13; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            TableRelation = if ("Document Type" = const("Document Type"::"Purchase Invoice")) "Purch. Inv. Header"."No." else if ("Document Type" = const("Document Type"::"Purchase Credit Memo")) "Purch. Cr. Memo Hdr."."No.";
            ToolTip = 'The document no. of the cleanup document.';
        }

        field(14; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            Editable = false;
            BlankZero = true;
            TableRelation = if ("Document Type" = const("Document Type"::"Purchase Invoice")) "Purch. Inv. Line"."Line No." where("Document No." = field("Document No.")) else if ("Document Type" = const("Document Type"::"Purchase Credit Memo")) "Purch. Cr. Memo Line"."Line No." where("Document No." = field("Document No."));
            ToolTip = 'The document line no. of the cleanup document.';
        }

        field(15; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            BlankZero = true;
            Editable = false;
            TableRelation = "Item Ledger Entry"."Entry No.";
            ToolTip = 'The entry number of the source item ledger entry.';
        }

        field(16; "Quantity to clean up"; Decimal)
        {
            Caption = 'Quantity to clean up';
            Editable = false;
            ToolTip = 'The quantity to clean up.';
            DecimalPlaces = 0 : 5;
        }

        field(17; "Quantity Cleaned up"; Decimal)
        {
            Caption = 'Quantity';
            Editable = false;
            ToolTip = 'The quantity that was cleaned up.';
            DecimalPlaces = 0 : 5;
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
        }
    }
}