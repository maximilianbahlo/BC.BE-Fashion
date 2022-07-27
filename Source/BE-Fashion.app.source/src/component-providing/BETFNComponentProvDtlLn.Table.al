/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407834 "BET FN Component Prov Dtl Ln"
{
    // beterna MTH 25.07.18 erstellt für Komponentenbeistellung (KBS)

    Caption = 'Comp. Providing Detail Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        field(2; "Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Line No.';
        }
        field(3; "Line No."; Integer)
        {

            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(10; "Purch. Comp. Document Type"; Enum "Purchase Document Type")
        {

            Caption = 'Purch. Comp. Document Type';
            DataClassification = CustomerContent;
        }
        field(11; "Purch. Comp. Document No."; Code[20])
        {

            Caption = 'Purch. Comp. Document No.';
            DataClassification = CustomerContent;
        }
        field(12; "Purch. Comp. Document Line No."; Integer)
        {

            Caption = 'Purch. Comp. Document Line No.';
            DataClassification = CustomerContent;
        }
        field(13; "Purch. Comp. Line No."; Integer)
        {

            Caption = 'Purch. Comp. Line No.';
            DataClassification = CustomerContent;
        }
        field(20; "Quantity Provided"; Decimal)
        {

            Caption = 'Quantity Provided';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
    begin
        if PurchaseComponentLine_LT.Get("Purch. Comp. Document Type", "Purch. Comp. Document No.", "Purch. Comp. Document Line No.", "Purch. Comp. Line No.") then begin
            PurchaseComponentLine_LT."In Providing Document" := false;
            PurchaseComponentLine_LT.Modify();
        end;
    end;
}

