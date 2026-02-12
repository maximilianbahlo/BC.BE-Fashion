/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407725 "BET FN EDI Charge Sign"
{
    Caption = 'EDI Charge Sign';
    DrillDownPageId = "BET FN EDI Charge Signs";
    LookupPageId = "BET FN EDI Charge Signs";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN EDI Charge Sign" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; "Charge Sign"; Text[3])
        {
            Caption = 'Charge Sign';
            ToolTip = 'Specifies the Charge Sign.';
        }
        field(3; "Decimal Buffer"; Decimal)
        {
            Caption = 'Decimal Buffer';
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