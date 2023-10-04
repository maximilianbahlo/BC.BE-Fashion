/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407830 "BET FN Providing Setup"
{
    // beterna MTH 25.07.18 Erstellt für Komponentenbeistellung (KBS)

    Caption = 'Providing Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(10; "Component Providing active"; Boolean)
        {
            Caption = 'Component Providing active';
            DataClassification = CustomerContent;
        }
        field(20; "Comp. neg.Adj. GenB.Post. Grp."; Code[20])
        {
            Caption = 'Component neg. Adjustment Gen. Business Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "Gen. Business Posting Group";
        }
        field(21; "Comp. neg.Adj. Reason Code"; Code[20])
        {
            Caption = 'Component negative Adjustment Reason Code';
            DataClassification = CustomerContent;
            TableRelation = "Reason Code";
        }
        field(30; "Prod. Component Location Code"; Code[10])
        {
            Caption = 'Prod. Component Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(40; "Purch. Component Order Type"; Code[10])
        {
            Caption = 'Purch. Component Order Type';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
        }
        field(50; "Component Providing Nos."; Code[20])
        {
            Caption = 'Component Providings';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(51; "Unit Cost Type"; Option)
        {
            Caption = 'Unit Cost Type';
            DataClassification = CustomerContent;
            OptionCaption = 'Season,Date';
            OptionMembers = Season,Date;

            trigger OnValidate()
            var
                BETFNUnitCostMgt: Codeunit "BET FN Unit Cost Mgt.";
                UnitCostLinesExistsErr: Label 'Value cannot be changed because lines exist.';
            begin
                if Rec."Unit Cost Type" <> xRec."Unit Cost Type" then
                    if BETFNUnitCostMgt.ExistsFNUnitCosts() then
                        Error(UnitCostLinesExistsErr);
            end;
        }
        field(52; "Post Consumption with NAS"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Consumption with NAS';
        }
        field(53; "Enable Standard Bom Component"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Enable Standard Bom Component';
        }
        field(54; "Comp. Transfer GenB.Post. Grp."; Code[20])
        {
            Caption = 'Component Transfer Gen. Business Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "Gen. Business Posting Group";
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