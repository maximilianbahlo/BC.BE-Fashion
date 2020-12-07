/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
table 5079272 "BET FN Redistribution Item"
{
    // BEDAV USC 22.07.15 Description: Text30 => Text50
    //                    Description 2: Text30 => Text50
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Redistribution Item';
    DataCaptionFields = "Document No.", "Item No.";
    DrillDownPageID = "BET FN Redistribution Item";
    LookupPageID = "BET FN Redistribution Item";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; Description; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Description 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Description 2"; Text[50])
        {

            CalcFormula = Lookup(Item."Description 2" WHERE("No." = FIELD("Item No.")));
            Caption = 'Description 2';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Redistribution Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Redistribution Date';
        }
        field(6; Inventory; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item No." = FIELD("Item No.")));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 1;
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Sales (Quantity)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = - Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                                 "Item No." = FIELD("Item No.")));
            Caption = 'Sales (Quantity)';
            DecimalPlaces = 0 : 1;
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Redistribution (Quantity)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Redistribution From To"."Redistribution (Quantity)" WHERE("Document No." = FIELD("Document No."),
                                                                                          "Item No." = FIELD("Item No.")));
            Caption = 'Redistribution (Quantity)';
            DecimalPlaces = 0 : 1;
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(10; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        RedistrRank_GT.Reset();
        RedistrRank_GT.SetRange("Document No.", "Document No.");
        RedistrRank_GT.DeleteAll();
        RedistrLine_GT.SetRange("Document No.", "Document No.");
        RedistrLine_GT.DeleteAll();
        Requirement2_GT.SetRange("Document No.", "Document No.");
        Requirement2_GT.DeleteAll();
        RedistrFromTo_GT.SetRange("Document No.", RedistrLine_GT."Document No.");
        RedistrFromTo_GT.DeleteAll();
    end;

    var
        RedistrFromTo_GT: Record "BET FN Redistribution From To";
        RedistrLine_GT: Record "BET FN Redistribution Variant";
        RedistrRank_GT: Record "BET FN Redistribution Ranking";
        Requirement2_GT: Record "BET FN Redistribution Reqt";
}

