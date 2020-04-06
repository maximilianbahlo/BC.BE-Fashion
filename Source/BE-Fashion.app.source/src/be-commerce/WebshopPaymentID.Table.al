table 5407565 "Webshop Payment ID"
{
    // BE.Commerce

    Caption = 'Webshop Payment ID';
    DataCaptionFields = "Payment ID";
    DrillDownPageID = "Webshop Payment IDs";
    LookupPageID = "Webshop Payment IDs";

    fields
    {
        field(1; "Payment ID"; Code[10])
        {
            Caption = 'Payment ID';
            NotBlank = true;
        }
        field(2; "Webshop Channel Code"; Code[20])
        {
            Caption = 'Webshop Channel Code';
            TableRelation = "Webshop Channel";
        }
        field(12; "Payment ID necessary"; Boolean)
        {
            Caption = 'Payment ID necessary';
        }
        field(13; "Payment Methode Code"; Code[10])
        {
            Caption = 'Payment Methode Code';
            TableRelation = "Payment Method".Code;
        }
        field(100; "Payment Cost Type"; Option)
        {
            Caption = 'Payment Cost Type';
            OptionCaption = ' ,G/L Account,Resource';
            OptionMembers = " ","G/L Account",Resource;

            trigger OnValidate()
            begin
                if "Payment Cost Type" = "Payment Cost Type"::" " then
                    "Payment Cost No." := '';
            end;
        }
        field(101; "Payment Cost No."; Code[20])
        {
            Caption = 'Payment Cost No.';
            TableRelation = IF ("Payment Cost Type" = CONST("G/L Account")) "G/L Account"
            ELSE
            IF ("Payment Cost Type" = CONST(Resource)) Resource;
        }
    }

    keys
    {
        key(Key1; "Payment ID", "Webshop Channel Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

