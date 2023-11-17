/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
table 5079268 "BET FN Shipping Cost"
{
    Caption = 'Shipping Cost';
    DrillDownPageId = "BET FN Shipping Costs";
    LookupPageId = "BET FN Shipping Costs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Type of Calculation"; Option)
        {
            Caption = 'Type of Calculation';
            OptionCaption = 'Weight,Volume,No. of Shipping Units';
            OptionMembers = Weight,Volume,"No. of Shipping Units";
        }
        field(2; "Shipping Agent Code"; Code[20])
        {
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(3; "Shipping Agent Service Code"; Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
        }
        field(4; "Shipping Unit"; Code[10])
        {
            Caption = 'Shipping Unit';
            TableRelation = "BET FN Shipping Unit";

            trigger OnValidate()
            begin
                TestField("Type of Calculation", "Type of Calculation"::"No. of Shipping Units");
            end;
        }
        field(5; "Country Code"; Code[10])
        {
            Caption = 'Country Code';
            TableRelation = "Country/Region";
        }
        field(6; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(7; "Weightto/Volumeto/No.ofShUnit"; Decimal)
        {
            Caption = 'Weight to / Volume to / To No. of Shipping Unit;ENU=Weight to (kg)';
            DecimalPlaces = 1 : 1;
        }
        field(8; Costs; Decimal)
        {
            Caption = 'Costs';
            DecimalPlaces = 2 : 2;
        }
        field(20; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(21; "Cash on Delivery"; Decimal)
        {
            Caption = 'Cash on Delivery';
            Enabled = false;
        }
        field(22; "Inland/Abroad"; Option)
        {
            Caption = 'Inland/Abroad';
            OptionCaption = 'Inland,Abroad';
            OptionMembers = Inland,Abroad;
        }
        field(23; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Description = 'FF';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Type of Calculation", "Shipping Agent Code", "Shipping Agent Service Code", "Shipping Unit", "Country Code", "Weightto/Volumeto/No.ofShUnit", "Currency Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        case "Type of Calculation" of
            "Type of Calculation"::"No. of Shipping Units":
                TestField("Shipping Unit");
            else
                TestField("Shipping Unit", '');
        end;

        TestField("Shipping Agent Code");
        TestField("Country Code");
        TestField("Weightto/Volumeto/No.ofShUnit");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

