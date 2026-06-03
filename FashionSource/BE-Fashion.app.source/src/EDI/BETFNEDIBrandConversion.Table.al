/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079449 "BET FN EDI Brand Conversion"
{
    Caption = 'EDI Brand Conversion';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN EDI Brand Conversion";
    DrillDownPageId = "BET FN EDI Brand Conversion";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Vendor No. internal"; Code[20])
        {
            Caption = 'Vendor No. internal';
            TableRelation = Vendor;
            ToolTip = 'Specifies the internal Vendor No.';
        }
        field(10; "Vendor Brand"; Code[35])
        {
            Caption = 'Vendor Brand';
            ToolTip = 'Specifies the Vendor Brand.';
        }
        field(12; "Brand (internal)"; Code[10])
        {
            Caption = 'Brand (internal)';
            TableRelation = if ("Use Master Data Directly" = const(true)) "BET FN Brand".Code
            else
            "BET FN Brands Assigned"."Brand Code" where("Vendor No." = field("Vendor No. internal"));
            ToolTip = 'Specifies the Brand (internal).';
        }
        field(320; "Vendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No. internal")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(321; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(5407700; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(5407701; "Use Master Data Directly"; Boolean)
        {
            Caption = 'Use Master Data Directly';
            ToolTip = 'Specifies if Master Data should be used directly.';

        }
    }

    keys
    {
        key(Key1; "Vendor No. internal", "Vendor Brand")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
    trigger OnInsert()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        Validate("Use Master Data Directly", BETFNFashionSetup."Use Master Data Directly");
    end;
}