/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407725 "BET FN EDI Charge Sign"
{
    Caption = 'EDI Charge Sign';
    DrillDownPageID = "BET FN EDI Charge Signs";
    LookupPageID = "BET FN EDI Charge Signs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; "Charge Sign"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Sign';
        }
        field(3; "Decimal Buffer"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Decimal Buffer';
            Description = 'Temporär';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", "Charge Sign")
        {
        }
    }

    procedure GetEDIChargeSign(ChargeSignCode_P: Code[10]): Text[3]
    var
        EDIChargeSign_LT: Record "BET FN EDI Charge Sign";
    begin
        if EDIChargeSign_LT.Get(ChargeSignCode_P) then
            exit(EDIChargeSign_LT."Charge Sign")
        else
            exit('');
    end;
}