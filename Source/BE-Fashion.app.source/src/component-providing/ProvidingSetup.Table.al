table 5407830 "Providing Setup"
{
    // beterna MTH 25.07.18 Erstellt für Komponentenbeistellung (KBS)

    Caption = 'Providing Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(10; "Component Providing active"; Boolean)
        {
            Caption = 'Component Providing active';
            DataClassification = ToBeClassified;
        }
        field(20; "Comp. neg.Adj. GenB.Post. Grp."; Code[20])
        {
            Caption = 'Component neg. Adjustment Gen. Business Posting Group';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Business Posting Group";
        }
        field(21; "Comp. neg.Adj. Reason Code"; Code[20])
        {
            Caption = 'Component negative Adjustment Reason Code';
            DataClassification = ToBeClassified;
            TableRelation = "Reason Code";
        }
        field(30; "Prod. Component Location Code"; Code[10])
        {
            Caption = 'Prod. Component Location Code';
            DataClassification = ToBeClassified;
            TableRelation = Location;
        }
        field(40; "Purch. Component Order Type"; Code[10])
        {
            Caption = 'Purch. Component Order Type';
            DataClassification = ToBeClassified;
            TableRelation = "Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(50; "Component Providing Nos."; Code[20])
        {
            Caption = 'Component Providings';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

