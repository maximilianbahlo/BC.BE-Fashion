/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407830 "BET FN Providing Setup"
{

    Caption = 'Providing Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }
        field(10; "Component Providing active"; Boolean)
        {
            Caption = 'Component Providing active';
            ToolTip = 'Specifies the Component Providing active.';
        }
        field(20; "Comp. neg.Adj. GenB.Post. Grp."; Code[20])
        {
            Caption = 'Component neg. Adjustment Gen. Business Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Comp. neg.Adj. GenB.Post. Grp.';
        }
        field(21; "Comp. neg.Adj. Reason Code"; Code[20])
        {
            Caption = 'Component negative Adjustment Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Comp. neg.Adj. Reason Code.';
        }
        field(30; "Prod. Component Location Code"; Code[10])
        {
            Caption = 'Prod. Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Prod. Component Location Code.';
        }
        field(40; "Purch. Component Order Type"; Code[10])
        {
            Caption = 'Purch. Component Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the Purch. Component Order Type.';
        }
        field(50; "Component Providing Nos."; Code[20])
        {
            Caption = 'Component Providings';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Component Providing number-series.';
        }
        field(51; "Unit Cost Type"; Option)
        {
            Caption = 'Unit Cost Type';
            OptionCaption = 'Season,Date';
            OptionMembers = Season,Date;
            ToolTip = 'Specifies the Unit Cost Type.';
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
            Caption = 'Post Consumption with NAS';
            ToolTip = 'Specifies the Post Consumption with NAS.';
        }
        field(53; "Enable Standard Bom Component"; Boolean)
        {
            Caption = 'Enable Standard Bom Component';
            ToolTip = 'Specifies the value of the Enable Standard Bom Component field.';
        }
        field(54; "Comp. Transfer GenB.Post. Grp."; Code[20])
        {
            Caption = 'Component Transfer Gen. Business Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Comp. Transfer GenB.Post. Grp.';
        }
        field(55; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            TableRelation = "Item Journal Template".Name;
            ToolTip = 'Specifies the Component Providing Journal Template Name.';
        }
        field(56; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Journal Template Name"));
            ToolTip = 'Specifies the Component Providing Journal Batch Name.';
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