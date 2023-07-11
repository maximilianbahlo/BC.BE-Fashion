/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079445 "BET FN EDI Colour Conversion"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'EDI Colour Conversion';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No. internal"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No. internal';
            TableRelation = Vendor;
        }
        field(10; "Vendor Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour';
            Description = '10 -> 35 USC 02.10.13';
        }
        field(11; "Vendor Colour Text"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Text';
            Description = 'BEDAV USC 21.10.15 Text30 => Text50';
        }
        field(12; "Colour (internal)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour (internal)';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colour".Code;
        }
        field(13; "Colour Text (internal)"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colour".Description WHERE(Code = FIELD("Colour (internal)")));
            Caption = 'Colour Text (internal)';
            Description = 'BEDAV USC 21.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(320; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No. internal")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(321; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(5407700; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'BEDAV CZ 11.02.16';
            TableRelation = "BET FN EDI Partner";
        }
        field(5407701; "Vendor Colour (internal)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code (internal)';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407702; "Vendor Colour Descr. (int.)"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Descr. (int.)';
            Description = 'BEDAV CZ 11.02.16';
            ObsoleteState = Pending;
            ObsoleteReason = '#26370 Pending removal - field will be replaced by new field Vendor Colour Descr. (int.) 2';
            ObsoleteTag = '22.2';
        }
        field(5407703; "Vendor Colour Descr. (int.) 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Descr. (int.) 2';
            Description = 'BEDAV CZ 11.02.16';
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