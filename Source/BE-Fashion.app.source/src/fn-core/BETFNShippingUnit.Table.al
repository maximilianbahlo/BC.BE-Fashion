/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5407698 "BET FN Shipping Unit"
{
    Caption = 'Shipping Unit';
    DrillDownPageID = "BET FN Shipping Units";
    LookupPageID = "BET FN Shipping Units";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(10; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(20; "Length (inside) cm"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Length (inside) cm';

            trigger OnValidate()
            begin
                UpdateVolume(Rec);
            end;
        }
        field(30; "Width (inside) cm"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Width (inside) cm';

            trigger OnValidate()
            begin
                UpdateVolume(Rec);
            end;
        }
        field(40; "Height (inside) cm"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Height (inside) cm';

            trigger OnValidate()
            begin
                UpdateVolume(Rec);
            end;
        }
        field(50; "Weight kg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Weight kg';
        }
        field(60; Volume; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Volume m³ ';
            DecimalPlaces = 5 : 5;
            Editable = false;
        }
        field(70; "Type of Calculation"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type of Calculation';
            OptionCaption = 'Weight,Volume,No. of Shipping Units';
            OptionMembers = Weight,Volume,"No. of Shipping Units";
        }
        field(71; "Basis of Calculation"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Basis of Calculation';
            OptionCaption = 'Shipping Unit,Per Shipping';
            OptionMembers = "Per Shipping Unit","Per Shipping";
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
    }

    trigger OnInsert()
    begin
        TestField(Code);
        case "Type of Calculation" of
            "Type of Calculation"::Volume:
                TestField(Volume);

            "Type of Calculation"::"No. of Shipping Units":
                TestField("Basis of Calculation", "Basis of Calculation"::"Per Shipping Unit");
        end;
    end;

    trigger OnModify()
    begin
        case "Type of Calculation" of
            "Type of Calculation"::Volume:
                TestField(Volume);

            "Type of Calculation"::"No. of Shipping Units":
                TestField("Basis of Calculation", "Basis of Calculation"::"Per Shipping Unit");
        end;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    local procedure UpdateVolume(var ShippingUnit_PT: Record "BET FN Shipping Unit")
    begin
        //Volumen in m³ !
        ShippingUnit_PT.Volume := (ShippingUnit_PT."Length (inside) cm" * ShippingUnit_PT."Width (inside) cm" * ShippingUnit_PT."Height (inside) cm") / 1000000;
    end;
}

