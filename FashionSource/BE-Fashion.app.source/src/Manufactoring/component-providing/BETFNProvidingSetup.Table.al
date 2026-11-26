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
    LookupPageId = "BET FN Providing Setup";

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
            ToolTip = 'Specifies whether the Component Providing functionality is active.';
            trigger OnValidate()
            var
                BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
            begin
                BETFNComponentProvidingMgt.HandleComponentProvidingActivation(Rec, xRec);
            end;
        }
        field(20; "Comp. neg.Adj. GenB.Post. Grp."; Code[20])
        {
            Caption = 'Component neg. Adjustment Gen. Business Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Gen. Business Posting Group used for negative adjustment postings of components.';
        }
        field(21; "Comp. neg.Adj. Reason Code"; Code[20])
        {
            Caption = 'Component negative Adjustment Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code used for negative adjustment postings of components.';
        }
        field(30; "Prod. Component Location Code"; Code[10])
        {
            Caption = 'Prod. Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code where production components are stored.';
        }
        field(40; "Purch. Component Order Type"; Code[10])
        {
            Caption = 'Purch. Component Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the Order Type used for purchase orders of components.';
        }
        field(50; "Component Providing Nos."; Code[20])
        {
            Caption = 'Component Providings';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number series used for Component Providings.';
        }
        field(51; "Unit Cost Type"; Option)
        {
            Caption = 'Unit Cost Type';
            OptionCaption = 'Season,Date';
            OptionMembers = Season,Date;
            ToolTip = 'Specifies how the unit cost is determined, either by season or by date.';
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
            ToolTip = 'Specifies whether consumption is posted using NAS (Application Server).';
        }
        field(53; "Enable Standard Bom Component"; Boolean)
        {
            Caption = 'Enable Standard Bom Component';
            ToolTip = 'Specifies whether standard BOM components are enabled.';
        }
        field(54; "Comp. Transfer GenB.Post. Grp."; Code[20])
        {
            Caption = 'Component Transfer Gen. Business Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Gen. Business Posting Group used for component transfer postings.';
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
        field(57; "Enable Ext. Comp. Prov. Logic"; Boolean)
        {
            Caption = 'Enable Extended Component Providing Logic';
            ToolTip = 'Specifies whether the extended branch logic for component selection, posting entry transparency, and completion consumption is active.';
        }
        field(58; "Comp. neg.Adj. Nos."; Code[20])
        {
            Caption = 'Component neg. Adjustment Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the number series used for the document number of negative adjustment postings of components when a purchase order is finished. If the field is empty, the document number KBS is used.';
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