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
            ToolTip = 'Specifies the Process Type.';
        }
        field(5232654; "BET FN Transport Medium"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Medium';
            Description = 'FN MDE';
            TableRelation = "BET FN Transport Medium".Code;
            ObsoleteState = Removed;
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
            ObsoleteState = Removed;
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
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the "Whse. Replenishment from Zone".';
        }
        field(5232690; "BET FN Registering Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Registering Time';
            ToolTip = 'Specifies the Registering Time.';
        }
        field(5232691; "BET FN Registering By User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Registering by User';
            ToolTip = 'Specifies the user that has registered the document.';
        }
        field(5407519; "BET FN Total Quantity Outstd"; Decimal)
        {
            CalcFormula = sum("Warehouse Activity Line"."Qty. Outstanding" where("Activity Type" = field(Type),
                                                                                  "No." = field("No.")));
            Caption = 'Total Quantity Outstanding';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407520; "BET FN Total Quantity"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Warehouse Activity Line".Quantity where("Activity Type" = field(Type),
                                                                        "No." = field("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407527; "BET FN Pick To Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            AccessByPermission = tabledata "Warehouse Source Filter" = R;
            Caption = 'Pick to Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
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
            TableRelation = if ("BET FN Whse Document Type" = const(Receipt)) "Posted Whse. Receipt Header"."No." where("No." = field("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = const(Shipment)) "Warehouse Shipment Header"."No." where("No." = field("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = const("Internal Put-away")) "Whse. Internal Put-away Header"."No." where("No." = field("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = const("Internal Pick")) "Whse. Internal Pick Header"."No." where("No." = field("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = const(Production)) "Production Order"."No." where("No." = field("BET FN Whse Document No"))
            else
            if ("BET FN Whse Document Type" = const(Assembly)) "Assembly Header"."No." where("Document Type" = const(Order),
                                                                                                           "No." = field("BET FN Whse Document No"));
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
