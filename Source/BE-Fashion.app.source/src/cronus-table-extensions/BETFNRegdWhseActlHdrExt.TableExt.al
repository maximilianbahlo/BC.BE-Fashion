/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232689 "BET FN Regd Whse Actl Hdr Ext" extends "Registered Whse. Activity Hdr."
{
    // Fashion WHS
    // Fashion MDE BEDAV FL 09.02.16 Felder 5232654f

    fields
    {
        field(5232650; "BET FN Process Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type';
            OptionCaption = ' ,Stacking,Whse. Replenishment,Transfer,Picking';
            OptionMembers = " ",Stacking,"Whse. Replenishment",Transfer,Pick;
        }
        field(5232654; "BET FN Transport Medium"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Medium';
            Description = 'FN MDE';
            TableRelation = "BET FN Transport Medium".Code;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5232655; "BET FN Transport Medium Desc"; Text[30])
        {

            CalcFormula = Lookup("BET FN Transport Medium".Description WHERE(Code = FIELD("BET FN Transport Medium")));
            Caption = 'Transport Medium Description';
            Description = 'FN MDE';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5232656; "BET FN Warehouse Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Status';
            Description = 'FN MDE';
            OptionCaption = ' ,Released for De-Stacking';
            OptionMembers = " ","Released for De-Stacking";
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5232657; "BET FN No Of Whse Activ Rqsts"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Regd Whse Activ Rqst" WHERE("Activity Type" = FIELD(Type),
                                                                        "No." = FIELD("No.")));
            Caption = 'No. of Whse. Activity Requests';
            Description = 'FN MDE';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5232658; "BET FN Warehouse Rplnsht No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Replenishment No.';
        }
        field(5232659; "BET FN Whse Rplnsht Frm Zn"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Replenishment from Zone';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5232690; "BET FN Registering Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Registering Time';
        }
        field(5232691; "BET FN Registering By User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Registering by User';
        }
        field(5407519; "BET FN Total Quantity Outstd"; Decimal)
        {
            CalcFormula = Sum("Warehouse Activity Line"."Qty. Outstanding" WHERE("Activity Type" = FIELD(Type),
                                                                                  "No." = FIELD("No.")));
            Caption = 'Total Quantity Outstanding';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407520; "BET FN Total Quantity"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("Warehouse Activity Line".Quantity WHERE("Activity Type" = FIELD(Type),
                                                                        "No." = FIELD("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407527; "BET FN Pick To Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            AccessByPermission = TableData "Warehouse Source Filter" = R;
            Caption = 'Pick to Bin Code';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5407528; "BET FN No Of 2MP Whse Shpt Doc"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("Warehouse Shipment Header" WHERE("BET FN 2MP Whse Activ Doc" = FIELD("Whse. Activity No.")));
            Caption = 'No. of 2. Step Whse. Shpt. Doc';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        #region [pmde]
        field(5407530; "BET FN Picking Type"; Option)
        {
            Caption = 'Picking Type';
            DataClassification = CustomerContent;
            OptionCaption = 'Single Order,Multi Order,One Item Order';
            OptionMembers = "Single Order","Multi Order","One Item Order";
        }
        field(5407531; "BET FN Whse Document Type"; Option)
        {
            Caption = 'Whse. Document Type';
            DataClassification = CustomerContent;
            Editable = false;
            OptionCaption = ' ,Receipt,Shipment,Internal Put-away,Internal Pick,Production,Movement Worksheet,,Assembly';
            OptionMembers = " ",Receipt,Shipment,"Internal Put-away","Internal Pick",Production,"Movement Worksheet",,Assembly;
        }
        field(5407532; "BET FN Whse Document No"; Code[20])
        {
            Caption = 'Whse. Document No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = if ("BET FN Whse Document Type" = CONST(Receipt)) "Posted Whse. Receipt Header"."No." WHERE("No." = FIELD("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = CONST(Shipment)) "Warehouse Shipment Header"."No." WHERE("No." = FIELD("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = CONST("Internal Put-away")) "Whse. Internal Put-away Header"."No." WHERE("No." = FIELD("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = CONST("Internal Pick")) "Whse. Internal Pick Header"."No." WHERE("No." = FIELD("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = CONST(Production)) "Production Order"."No." WHERE("No." = FIELD("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = CONST(Assembly)) "Assembly Header"."No." WHERE("Document Type" = CONST(Order),
                                                                                                           "No." = FIELD("BET FN Whse Document No"));
        }
        field(5407533; "BET FN Picking Carriage No"; Code[10])
        {
            Caption = 'Picking Carriage No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Picking Carriage Header"."No.";
        }
        #endregion [pmde]
    }
}
