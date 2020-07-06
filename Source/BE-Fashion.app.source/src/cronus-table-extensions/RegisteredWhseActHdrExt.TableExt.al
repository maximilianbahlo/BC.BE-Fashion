tableextension 5232689 "Registered Whse. Act. Hdr. Ext" extends "Registered Whse. Activity Hdr."
{
    // Fashion WHS
    // Fashion MDE BEDAV FL 09.02.16 Felder 5232654f

    fields
    {
        field(5232650; "Process Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type';
            Description = 'FN WHS';
            OptionCaption = ' ,Stacking,Whse. Replenishment,Transfer,Picking';
            OptionMembers = " ",Stacking,"Whse. Replenishment",Transfer,Pick;
        }
        field(5232654; "Transport Medium"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Medium';
            Description = 'FN MDE';
            TableRelation = "Transport Medium".Code;
        }
        field(5232655; "Transport Medium Description"; Text[30])
        {

            CalcFormula = Lookup ("Transport Medium".Description WHERE(Code = FIELD("Transport Medium")));
            Caption = 'Transport Medium Description';
            Description = 'FN MDE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232656; "Whse. Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Status';
            Description = 'FN MDE';
            OptionCaption = ' ,Released for De-Stacking';
            OptionMembers = " ","Released for De-Stacking";
        }
        field(5232657; "No. of Whse. Activity Requests"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count ("Regist. Whse. Activity Request" WHERE("Activity Type" = FIELD(Type),
                                                                        "No." = FIELD("No.")));
            Caption = 'No. of Whse. Activity Requests';
            Description = 'FN MDE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232658; "Whse. Replenishment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Replenishment No.';
            Description = 'FN WHS';
        }
        field(5232659; "Whse. Replenishment from Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Replenishment from Zone';
            Description = 'FN WHS';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5232690; "Registering Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Registering Time';
            Description = 'FN WHS';
        }
        field(5232691; "Registering by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Registering by User';
            Description = 'FN WHS, USC 15.07.14 Code20 => Code50';
        }
        field(5407519; "Total Quantity Outstanding"; Decimal)
        {

            CalcFormula = Sum ("Warehouse Activity Line"."Qty. Outstanding" WHERE("Activity Type" = FIELD(Type),
                                                                                  "No." = FIELD("No.")));
            Caption = 'Total Quantity Outstanding';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407520; "Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Warehouse Activity Line".Quantity WHERE("Activity Type" = FIELD(Type),
                                                                        "No." = FIELD("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407527; "Pick to Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            AccessByPermission = TableData "Warehouse Source Filter" = R;
            Caption = 'Pick to Bin Code';
            Description = 'FN WHS';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5407528; "No. of 2. Step Whse. Shpt. Doc"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count ("Warehouse Shipment Header" WHERE("2 Step Multip. Whse. Act. Doc." = FIELD("Whse. Activity No.")));
            Caption = 'No. of 2. Step Whse. Shpt. Doc';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
