/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5232667 "BET FN Shipping Agent Serv Opt"
{
    Caption = 'Shipping Agent Service Option';
    // DrillDownPageID = "BET FN Shipping Agt Serv Opts";
    // LookupPageID = "BET FN Shipping Agt Serv Opts";
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = 'Removed';
    ObsoleteTag = '23.0';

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
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
        }
        field(3; Description; Text[100])
        {
            CalcFormula = lookup("Shipping Agent Services".Description where("Shipping Agent Code" = field("Shipping Agent Code"),
                                                                              Code = field(Code)));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Insurance Amount"; Decimal)
        {
            BlankZero = true;
            Caption = 'Insurance Amount';
        }
        field(20; "Return Label Code"; Code[10])
        {
            Caption = 'Return Label Code';
            // TableRelation = "BET FN Shipping Agent Serv Opt".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(21; "Is Return Label"; Boolean)
        {
            Caption = 'Is Return Label';
        }
        field(1000; "DHL Express Service Type"; Text[1])
        {
            Caption = 'DHL Express Service Type';
            Description = 'DHL Express';
        }
        field(1010; "DHL Ex. Transport Insurance"; Boolean)
        {
            Caption = 'DHL Express Transport Insurance';
            Description = 'II';
        }
        field(1020; "DHL Ex. Early Delivery before8"; Boolean)
        {
            Caption = 'DHL Express Early Delivery before 8:00am';
            Description = 'TB';
        }
        field(1030; "DHL Ex. Evening Delivery 17-22"; Boolean)
        {
            Caption = 'DHL Express Evening Delivery 17:00-22:00';
            Description = 'TD';
        }
        field(1040; "DHL Ex. Saturday deliv. natio."; Boolean)
        {
            Caption = 'DHL Express Saturday Delivery national';
            Description = 'AG';
        }
        field(1041; "DHL Ex. Saturday deliv. inter."; Boolean)
        {
            Caption = 'DHL Express Saturday Delivery international';
            Description = 'AA';
        }
        field(1050; "DHL Ex.Sundays/Holidays Deliv."; Boolean)
        {
            Caption = 'DHL Express Sundays and Holidays Delivery';
            Description = 'AC';
        }
        field(1060; "DHL Ex. Late Pickup"; Boolean)
        {
            Caption = 'DHL Express Late Pickup';
            Description = 'QD';
        }
        field(1070; "DHL Ex. Saturday Pickup"; Boolean)
        {
            Caption = 'DHL Express Saturday Pickup';
            Description = 'AB';
        }
        field(1080; "DHL Ex. Hold for Collection"; Boolean)
        {
            Caption = 'DHL Express Hold for Collection';
            Description = 'LX';
        }
        field(1090; "DHL Ex. Neutral Delivery"; Boolean)
        {
            Caption = 'DHL Express Neutral Delivery';
            Description = 'NN';
        }
        field(1100; "DHL Ex. Duties and Taxes Paid"; Boolean)
        {
            Caption = 'DHL Express Duties and Taxes Paid';
            Description = 'DD';
        }
        field(1110; "DHL Ex. Import Billing"; Boolean)
        {
            Caption = 'DHL Express Duties and Taxes Paid';
            Description = 'DT';
        }
        field(1120; "DHL Ex. Deliv. on Appointment"; Boolean)
        {
            Caption = 'DHL Express Delivery on Appointment';
            Description = 'TE';
        }
        field(1130; "DHL Ex. Data Staging"; Enum "BET FN DHL Exps Data Staging")
        {
            Caption = 'DHL Express Data Staging';
            Description = 'PT,PU,PV,PW';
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

