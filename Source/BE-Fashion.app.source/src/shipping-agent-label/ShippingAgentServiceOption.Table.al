table 5232667 "Shipping Agent Service Option"
{
    // beterna bsf 29.10.2018 Objekt angelegt

    Caption = 'Shipping Agent Service Option';
    DrillDownPageID = "Shipping Agent Service Options";
    LookupPageID = "Shipping Agent Service Options";

    fields
    {
        field(1; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            NotBlank = true;
            TableRelation = "Shipping Agent";
        }
        field(2; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(3; Description; Text[100])
        {
            CalcFormula = Lookup ("Shipping Agent Services".Description WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"),
                                                                              Code = FIELD(Code)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Insurance Amount"; Decimal)
        {
            BlankZero = true;
            Caption = 'Insurance Amount';
            DataClassification = ToBeClassified;
        }
        field(20; "Return Label Code"; Code[10])
        {
            Caption = 'Return Label Code';
            DataClassification = ToBeClassified;
            TableRelation = "Shipping Agent Service Option".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(21; "Is Return Label"; Boolean)
        {
            Caption = 'Is Return Label';
            DataClassification = ToBeClassified;
        }
        field(1000; "DHL Express Service Type"; Text[1])
        {
            Caption = 'DHL Express Service Type';
            DataClassification = ToBeClassified;
            Description = 'DHL Express';
        }
        field(1010; "DHL Ex. Transport Insurance"; Boolean)
        {
            Caption = 'DHL Express Transport Insurance';
            DataClassification = ToBeClassified;
            Description = 'II';
        }
        field(1020; "DHL Ex. Early Delivery before8"; Boolean)
        {
            Caption = 'DHL Express Early Delivery before 8:00am';
            DataClassification = ToBeClassified;
            Description = 'TB';
        }
        field(1030; "DHL Ex. Evening Delivery 17-22"; Boolean)
        {
            Caption = 'DHL Express Evening Delivery 17:00-22:00';
            DataClassification = ToBeClassified;
            Description = 'TD';
        }
        field(1040; "DHL Ex. Saturday deliv. natio."; Boolean)
        {
            Caption = 'DHL Express Saturday Delivery national';
            DataClassification = ToBeClassified;
            Description = 'AG';
        }
        field(1041; "DHL Ex. Saturday deliv. inter."; Boolean)
        {
            Caption = 'DHL Express Saturday Delivery international';
            DataClassification = ToBeClassified;
            Description = 'AA';
        }
        field(1050; "DHL Ex.Sundays/Holidays Deliv."; Boolean)
        {
            Caption = 'DHL Express Sundays and Holidays Delivery';
            DataClassification = ToBeClassified;
            Description = 'AC';
        }
        field(1060; "DHL Ex. Late Pickup"; Boolean)
        {
            Caption = 'DHL Express Late Pickup';
            DataClassification = ToBeClassified;
            Description = 'QD';
        }
        field(1070; "DHL Ex. Saturday Pickup"; Boolean)
        {
            Caption = 'DHL Express Saturday Pickup';
            DataClassification = ToBeClassified;
            Description = 'AB';
        }
        field(1080; "DHL Ex. Hold for Collection"; Boolean)
        {
            Caption = 'DHL Express Hold for Collection';
            DataClassification = ToBeClassified;
            Description = 'LX';
        }
        field(1090; "DHL Ex. Neutral Delivery"; Boolean)
        {
            Caption = 'DHL Express Neutral Delivery';
            DataClassification = ToBeClassified;
            Description = 'NN';
        }
        field(1100; "DHL Ex. Duties and Taxes Paid"; Boolean)
        {
            Caption = 'DHL Express Duties and Taxes Paid';
            DataClassification = ToBeClassified;
            Description = 'DD';
        }
        field(1110; "DHL Ex. Import Billing"; Boolean)
        {
            Caption = 'DHL Express Duties and Taxes Paid';
            DataClassification = ToBeClassified;
            Description = 'DT';
        }
        field(1120; "DHL Ex. Deliv. on Appointment"; Boolean)
        {
            Caption = 'DHL Express Delivery on Appointment';
            DataClassification = ToBeClassified;
            Description = 'TE';
        }
        field(1130; "DHL Ex. Data Staging"; Option)
        {
            Caption = 'DHL Express Data Staging';
            DataClassification = ToBeClassified;
            Description = 'PT,PU,PV,PW';
            OptionCaption = ' ,3 Months,6 Months,12 Months,24 Months';
            OptionMembers = " ","3 Months","6 Months","12 Months","24 Months";
        }
    }

    keys
    {
        key(Key1; "Shipping Agent Code", "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

