/// <summary>
/// [edi]
/// Modules: 
/// </summary>
#pragma warning disable AS0103
table 5079443 "BET FN EDI Item Category Conv"
#pragma warning restore AS0103
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 09.12.2018 - Feld 33 Product Group Code im Zuge Upgrade auf BC130 gelöscht, Code angepasst

    ObsoleteState = Pending;
    ObsoleteReason = '#32422 Table will be replaced by "BET FN EDI Item Category Con"';
    ObsoleteTag = '25.0';

    Caption = 'EDI Item Category Conversion';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No. internal"; Code[20])
        {
            Caption = 'Vendor No. internal';
            TableRelation = Vendor;
            ToolTip = 'Specifies the internal Vendor No.';
        }
        field(20; "Vendor Item Category Code"; Code[35])
        {
            Caption = 'Vendor Item Category Code';
            Description = '10 -> 35 USC 02.10.13';
            ToolTip = 'Specifies the Vendor Item Category Code.';
        }
        field(21; "BTE Item Category Code"; Code[10])
        {
            Caption = 'BTE Item Category Code';
            ToolTip = 'Specifies the BTE Item Category Code.';
        }
        field(22; "MODA Item Category Code"; Code[10])
        {
            Caption = 'DTB Item Category Code';
            ToolTip = 'Specifies the MODA Item Category Code.';
        }
        field(30; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
            trigger OnValidate()
            begin
                // beterna CLI 09.12.2018...
                // if "Item Category Code" <> xRec."Item Category Code" then
                //  "Product Group Code" := '';
                // ...beterna CLI 09.12.2018
            end;
        }
        field(31; "BTE Item Category Text"; Text[50])
        {
            Caption = 'BTE Item Category Text';
            ToolTip = 'Specifies the BTE Item Category Text.';
        }
        field(32; "BTE Standard Item Category"; Boolean)
        {
            Caption = 'BTE Standard Item Category';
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
            Description = 'FN EDI';
            TableRelation = "BET FN EDI Partner";
        }
    }

    keys
    {
        key(Key1; "Vendor No. internal", "Vendor Item Category Code", "BTE Item Category Code", "MODA Item Category Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}