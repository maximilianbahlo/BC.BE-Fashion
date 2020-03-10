table 5407834 "Comp. Providing Detail Line"
{
    // beterna MTH 25.07.18 erstellt für Komponentenbeistellung (KBS)

    Caption = 'Comp. Providing Detail Line';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Component Providing Header"."No.";
        }
        field(2; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(10; "Purch. Comp. Document Type"; Option)
        {
            Caption = 'Purch. Comp. Document Type';
            DataClassification = ToBeClassified;
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(11; "Purch. Comp. Document No."; Code[20])
        {
            Caption = 'Purch. Comp. Document No.';
            DataClassification = ToBeClassified;
        }
        field(12; "Purch. Comp. Document Line No."; Integer)
        {
            Caption = 'Purch. Comp. Document Line No.';
            DataClassification = ToBeClassified;
        }
        field(13; "Purch. Comp. Line No."; Integer)
        {
            Caption = 'Purch. Comp. Line No.';
            DataClassification = ToBeClassified;
        }
        field(20; "Quantity Provided"; Decimal)
        {
            Caption = 'Quantity Provided';
            DataClassification = ToBeClassified;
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
        PurchaseComponentLine_LT: Record "Purchase Component Line";
    begin
        if PurchaseComponentLine_LT.Get("Purch. Comp. Document Type", "Purch. Comp. Document No.", "Purch. Comp. Document Line No.", "Purch. Comp. Line No.") then begin
            PurchaseComponentLine_LT."In Providing Document" := false;
            PurchaseComponentLine_LT.Modify();
        end;
    end;
}

