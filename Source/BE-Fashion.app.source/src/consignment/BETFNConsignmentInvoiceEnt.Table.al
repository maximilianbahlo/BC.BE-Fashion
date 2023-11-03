/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
table 5079335 "BET FN Consignment Invoice Ent"
{
    Caption = 'Consignment Invoice Entry';
    DrillDownPageID = "BET FN Consignment Invoice Ent";
    LookupPageID = "BET FN Consignment Invoice Ent";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Enum "Purchase Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(2; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = field("Document Type"));
        }
        field(3; "Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(5; "Item Ledger Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Ledger Entry No.';
        }
        field(6; "Consigm. Invoice Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Consigm. Invoice Qty.';
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

