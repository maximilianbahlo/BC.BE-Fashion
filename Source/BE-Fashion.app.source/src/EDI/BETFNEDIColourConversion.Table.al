/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079445 "BET FN EDI Colour Conversion"
{

    Caption = 'EDI Colour Conversion';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN EDI Colour Conversion";
    DrillDownPageId = "BET FN EDI Colour Conversion";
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
        field(10; "Vendor Colour"; Code[35])
        {
            Caption = 'Vendor Colour';
            ToolTip = 'Specifies the Vendor Colour.';
        }
        field(11; "Vendor Colour Text"; Text[50])
        {
            Caption = 'Vendor Colour Text';
            ToolTip = 'Specifies the Vendor Colour Text.';
        }
        field(12; "Colour (internal)"; Code[35])
        {
            Caption = 'Colour (internal)';
            TableRelation = "BET FN Colour".Code;
            ToolTip = 'Specifies the Colour (internal).';
        }
        field(13; "Colour Text (internal)"; Text[50])
        {

            CalcFormula = lookup("BET FN Colour".Description where(Code = field("Colour (internal)")));
            Caption = 'Colour Text (internal)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Text (internal).';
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
            ToolTip = 'Specifies the Creation Date.';
        }
        field(5407700; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(5407701; "Vendor Colour (internal)"; Code[35])
        {
            Caption = 'Vendor Colour Code (internal)';
        }
        field(5407702; "Vendor Colour Descr. (int.)"; Text[30])
        {
            Caption = 'Vendor Colour Descr. (int.)';
            ObsoleteState = Removed;
            ObsoleteReason = '#26370 Removed - field will be replaced by new field Vendor Colour Descr. (int.) 2';
            ObsoleteTag = '22.2';
        }
        field(5407703; "Vendor Colour Descr. (int.) 2"; Text[50])
        {
            Caption = 'Vendor Colour Descr. (int.) 2';
        }
    }

    keys
    {
        key(Key1; "Vendor No. internal", "Vendor Colour", "Vendor Colour Text")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}