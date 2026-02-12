/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
table 5079335 "BET FN Consignment Invoice Ent"
{
    Caption = 'Consignment Invoice Entry';
    DrillDownPageId = "BET FN Consignment Invoice Ent";
    LookupPageId = "BET FN Consignment Invoice Ent";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    fields
    {
        field(1; "Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Document Type.';
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = field("Document Type"));
            ToolTip = 'Specifies the Document No.';
        }
        field(3; "Document Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Document Line No.';
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(5; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            ToolTip = 'Specifies the Item Ledger Entry No.';
        }
        field(6; "Consigm. Invoice Qty."; Decimal)
        {
            Caption = 'Consigm. Invoice Qty.';
            ToolTip = 'Specifies the Consignment Invoice Qty.';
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

