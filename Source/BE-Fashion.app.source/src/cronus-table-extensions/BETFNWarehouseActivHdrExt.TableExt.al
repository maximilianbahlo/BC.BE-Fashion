/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232575 "BET FN Warehouse Activ Hdr Ext" extends "Warehouse Activity Header"
{
    fields
    {
        field(5232650; "BET FN Process Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type';
            OptionCaption = ' ,Stacking,Whse. Replenishment,Transfer,Picking';
            OptionMembers = " ",Stacking,"Whse. Replenishment",Transfer,Pick;
            ToolTip = 'Specifies the Process Type.';
            trigger OnValidate()
            var
                WarehouseActivityHeaderFunc_LC: Codeunit "BET FN Whse Activ Hdr Func";
            begin
                WarehouseActivityHeaderFunc_LC.UpdateLines_FN(Rec, FieldNo("BET FN Process Type"));
                if "BET FN Process Type" <> "BET FN Process Type"::Pick then
                    Validate("BET FN Pick To Bin Code", '');
            end;
        }
        field(5232651; "BET FN Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Date';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
            ToolTip = 'Specifies the creation date.';
        }
        field(5232652; "BET FN Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Time';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
            ToolTip = 'Specifies the Creation Time.';
        }
        field(5232653; "BET FN Created By User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by user';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
            ToolTip = 'Specifies the creating user.';
        }
        field(5232654; "BET FN Transport Medium"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Medium';
            Description = 'FN MDE';
            TableRelation = "BET FN Transport Medium".Code;
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '23.0';
        }
        field(5232656; "BET FN Warehouse Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Status';
            Description = 'FN MDE';
            OptionCaption = 'Open,Released for Stacking,Released for Destacking';
            OptionMembers = Open,"Released for Stacking","Released for Destacking";
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '23.0';
        }
        field(5232658; "BET FN Warehouse Rplnsht No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Replenishment No.';
            ToolTip = 'Specifies the Whse. Replenishment No.';
        }
        field(5232659; "BET FN Whse Rplnsht Frm Zn"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Replenishment from Zone';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the "Whse. Replenishment from Zone".';
            trigger OnValidate()
            var
                WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
            begin
                WarehouseActivityRequest_LT.UpdateWhseActivityRequestLine(Rec, FieldNo("BET FN Whse Rplnsht Frm Zn"));
            end;
        }
        field(5407518; "BET FN MDE Sorting Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'MDE Sorting Sequence';
            Description = 'FN BEDAV MDE FL 09.03.16 --> nur in Temp. Fkt. verwenden!!.';
        }
        field(5407519; "BET FN Total Quantity Outstd"; Decimal)
        {

            CalcFormula = sum("Warehouse Activity Line"."Qty. Outstanding" where("Activity Type" = field(Type),
                                                                                  "No." = field("No.")));
            Caption = 'Total Quantity Outstanding';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity Outstanding.';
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
            ToolTip = 'Specifies the Total Quantity.';
        }
        field(5407521; "BET FN Tot Qty Outstd Rplnsht"; Decimal)
        {

            CalcFormula = sum("BET FN Warehouse Activity Rqst"."Qty. Outstanding" where("Activity Type" = field(Type),
                                                                                     "No." = field("No.")));
            Caption = 'Total Quantity Outstanding Rep';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407522; "BET FN Total Quantity Rplnsht"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Warehouse Activity Rqst".Quantity where("Activity Type" = field(Type),
                                                                           "No." = field("No.")));
            Caption = 'Total Quantity Repl.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407523; "BET FN Total Quantity Take"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Activity Line".Quantity where("Activity Type" = field(Type),
                                                                        "No." = field("No."),
                                                                        "Action Type" = filter(Take | " ")));
            Caption = 'Total Quantity Take';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity Take.';
        }
        field(5407524; "BET FN Total Quantity Place"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Activity Line".Quantity where("Activity Type" = field(Type),
                                                                        "No." = field("No."),
                                                                        "Action Type" = filter(Place | " ")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity.';
        }
        field(5407525; "BET FN Total Qty Outstd Take"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Activity Line"."Qty. Outstanding" where("Activity Type" = field(Type),
                                                                                  "No." = field("No."),
                                                                                  "Action Type" = filter(Take | " ")));
            Caption = 'Total Quantity Outstand. Take';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity Outstand. Take.';
        }
        field(5407526; "BET FN Total Qty Outstd Plc"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Activity Line"."Qty. Outstanding" where("Activity Type" = field(Type),
                                                                                  "No." = field("No."),
                                                                                  "Action Type" = filter(Place | " ")));
            Caption = 'Total Quantity Outstand. Place';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity Outstand. Place.';
        }
        field(5407527; "BET FN Pick To Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            AccessByPermission = tabledata "Warehouse Source Filter" = R;
            Caption = 'Pick to Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));

            trigger OnValidate()
            begin
                if "BET FN Pick To Bin Code" <> '' then
                    TestField("BET FN Process Type", "BET FN Process Type"::Pick);
            end;
        }
        #region [pmde]
        field(5407530; "BET FN Picking Type"; Option)
        {
            Caption = 'Picking Type';
            DataClassification = CustomerContent;
            OptionCaption = 'Single Order,Multi Order,One Order Item';
            OptionMembers = "Single Order","Multi Order","One Item Order";
            ToolTip = 'Specifies the Picking Type.';
        }
        field(5407531; "BET FN Whse Document Type"; Option)
        {
            Caption = 'Whse. Document Type';
            DataClassification = CustomerContent;
            Editable = false;
            OptionCaption = ' ,Receipt,Shipment,Internal Put-away,Internal Pick,Production,Movement Worksheet,,Assembly';
            OptionMembers = " ",Receipt,Shipment,"Internal Put-away","Internal Pick",Production,"Movement Worksheet",,Assembly;
            ToolTip = 'Specifies the Warehouse Document Type.';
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
            ToolTip = 'Specifies the Warehouse Document No.';
        }
        field(5407533; "BET FN Picking Carriage No"; Code[10])
        {
            Caption = 'Picking Carriage No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Picking Carriage Header"."No.";
            ToolTip = 'Specifies the Picking Carriage No.';
        }
        #endregion [pmde]
    }

    keys
    {
        key("BET FN Key1"; "BET FN MDE Sorting Sequence")
        {
        }
    }
}
