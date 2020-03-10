table 5407725 "EDI Charge Sign "
{
    Caption = 'EDI Charge Sign';
    DrillDownPageID = "EDI Charge Signs";
    LookupPageID = "EDI Charge Signs";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; "Charge Sign"; Text[3])
        {
            Caption = 'Charge Sign';
        }
        field(99999; "Decimal Buffer"; Decimal)
        {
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

    [Scope('OnPrem')]
    procedure GetEDIChargeSign(ChargeSignCode_P: Code[10]): Text[3]
    var
        EDIChargeSign_LT: Record "EDI Charge Sign ";
    begin
        if EDIChargeSign_LT.Get(ChargeSignCode_P) then
            exit(EDIChargeSign_LT."Charge Sign")
        else
            exit('');
    end;
}

