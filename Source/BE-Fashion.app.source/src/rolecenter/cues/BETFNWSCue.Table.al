/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5407542 "BET FN WS Cue"
{
    // [be-commerce]
    // BEDAV SF 17.04.15 new fields 2007..2010
    // BEDAV SF 16.02.16 new fields 2011

    Caption = 'Webshop Cue';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(1000; "No. of Item Release Errors"; Integer)
        {

            CalcFormula = Count("BET FN Item Event Journal" WHERE(Error = CONST(true),
                                                            Checked = CONST(false)));
            Caption = 'No. of Item Release Errors';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1001; "No. of open Webshop Changes"; Integer)
        {

            CalcFormula = Count("BET FN WS Change Queue" WHERE(Skip = CONST(false),
                                                              "No. of HTTP Requests" = CONST(0)));
            Caption = 'No. of open Webshop Changes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2000; "No. of created Webshop Orders"; Integer)
        {

            CalcFormula = Count("BET FN WS Document Header Arch" WHERE("Has Error" = CONST(false),
                                                                       "Document created" = CONST(true),
                                                                       "Document Type" = CONST(Order)));
            Caption = 'No. of created Webshop Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2001; "No. of created Webshop Returns"; Integer)
        {

            CalcFormula = Count("BET FN WS Document Header Arch" WHERE("Has Error" = CONST(false),
                                                                       "Document created" = CONST(true),
                                                                       "Document Type" = CONST("Return Order")));
            Caption = 'No. of created Webshop Returns';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2002; "No. of Errors Webshop Orders"; Integer)
        {

            CalcFormula = Count("BET FN WS Document Header" WHERE("Has Error" = CONST(true),
                                                                 "Order Type" = CONST(1)));
            Caption = 'No. of Errors Webshop Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2003; "No. of Errors Webshop Returns"; Integer)
        {

            CalcFormula = Count("BET FN WS Document Header" WHERE("Has Error" = CONST(true),
                                                                 "Order Type" = CONST(2)));
            Caption = 'No. of Errors Webshop Returns';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2004; "No. of Errors Webshop Contacts"; Integer)
        {

            CalcFormula = Count("BET FN WS Contact" WHERE("Has Error" = CONST(true),
                                                         Skip = CONST(false)));
            Caption = 'No. of Errors Webshop Contacts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2005; "No. of created Webshop Res."; Integer)
        {

            CalcFormula = Count("BET FN WS Document Header Arch" WHERE("Has Error" = CONST(false),
                                                                       "Document created" = CONST(true),
                                                                       "Document Type" = CONST(Reservation)));
            Caption = 'No. of created Webshop Reservations';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2006; "No. of Errors Webshop Res."; Integer)
        {

            CalcFormula = Count("BET FN WS Document Header" WHERE("Has Error" = CONST(true),
                                                                 "Order Type" = CONST(3)));
            Caption = 'No. of Errors Webshop Reservations';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2007; "No. Webshop Orders to create"; Integer)
        {

            CalcFormula = Count("BET FN WS Document Header" WHERE(orderType = CONST('1'),
                                                                 "Has Error" = CONST(false),
                                                                 Skip = CONST(false)));
            Caption = 'No. Webshop Orders to create';
            Description = 'BEDAV SF 17.04.15';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2008; "No. Webshop Contacts to create"; Integer)
        {

            CalcFormula = Count("BET FN WS Contact" WHERE("Has Error" = CONST(false),
                                                         Skip = CONST(false),
                                                         "Contact Created" = CONST(false),
                                                         "Contact Modified" = CONST(false)));
            Caption = 'No. Webshop Contacts to create';
            Description = 'BEDAV SF 17.04.15';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2009; "No. Webshop Returns to create"; Integer)
        {

            CalcFormula = Count("BET FN WS Document Header" WHERE(orderType = CONST('2'),
                                                                 "Has Error" = CONST(false),
                                                                 Skip = CONST(false)));
            Caption = 'No. Webshop Returns to create';
            Description = 'BEDAV SF 17.04.15';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2010; "No. Webshop Res. to create"; Integer)
        {

            CalcFormula = Count("BET FN WS Document Header" WHERE(orderType = CONST('3'),
                                                                 "Has Error" = CONST(false),
                                                                 Skip = CONST(false)));
            Caption = 'No. Webshop Res. to create';
            Description = 'BEDAV SF 17.04.15';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2011; "No.of Error Webshop Import Try"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN WS Event Journal" WHERE("Has Error" = CONST(true),
                                                               "Error Checked" = CONST(false)));
            Caption = 'No.of Error Webshop Import Try';
            Description = 'BEDAV SF 16.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

