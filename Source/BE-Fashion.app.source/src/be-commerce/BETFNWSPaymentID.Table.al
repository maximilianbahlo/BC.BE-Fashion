/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407565 "BET FN WS Payment ID"
{
    // [be-commerce]

    Caption = 'Webshop Payment ID';
    DataCaptionFields = "Payment ID";
    DrillDownPageID = "BET FN WS Payment IDs";
    LookupPageID = "BET FN WS Payment IDs";

    fields
    {
        field(1; "Payment ID"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment ID';
            NotBlank = true;
        }
        field(2; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel";
        }
        field(12; "Payment ID necessary"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Payment ID necessary';
        }
        field(13; "Payment Methode Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Methode Code';
            TableRelation = "Payment Method".Code;
        }
        field(100; "Payment Cost Type"; Option)
        {
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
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

