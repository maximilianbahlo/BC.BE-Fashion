/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232575 "BET FN Warehouse Activ Hdr Ext" extends "Warehouse Activity Header"
{
    // Fashion WHS
    // Fashion MDE BEDAV FL 09.02.16 Felder 5232654f
    // 
    // BEDAV FL 18.03.16 Löschen Nachschubzeilen
    // BEDAV CLI 06.04.16 Prüfung Lagermitarbeiter
    // beterna USC 11.04.2017 in Fkt. DeleteWhseActivHeader fehlendes BEGIN und END ergänzt (#898)
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN und OnBeforeGetUserLocation_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Code-Isolierung: - FN-Events vom 21.03.19 durch Standard-Events aus zukünftigem Release ersetzt
    // beterna CLI 01.08.19 Code-Isolierung: - FN-Funktionen in COD5138725 "Warehouse Activity Header Func" ausgelagert, Funktionsaufrufe angepasst:
    //                                             - UpdateLines_FN
    //                                       - Funktionenaufgrund Nichtverwendung gelöscht:
    //                                       - ReopenDocument_FN
    //                                       - ReleaseStackingDocument_FN
    //                                       - ReleaseDeStackingDocument_FN
    // beterna CLI 09.08.19 Code-Isolierung: - Feld 5407550 Do not show Delete Message
    //                                       - Fkt. SetDontShowDeleteMessage_FN gelöscht
    // beterna KWE 20.08.2019 - "OnAfterDeleteWhseActivHeader_FN" angelegt und FN-Code in COD5407789 ausgelagert
    //                        - "OnInsert" in COD5407789 ausgelagert
    //                        - FN-Code aus "DeleteWhseActivHeader" in COD5232646 ausgelagert

    fields
    {
        field(5232650; "BET FN Process Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type';
            OptionCaption = ' ,Stacking,Whse. Replenishment,Transfer,Picking';
            OptionMembers = " ",Stacking,"Whse. Replenishment",Transfer,Pick;

            trigger OnValidate()
            var
                WarehouseActivityHeaderFunc_LC: Codeunit "BET FN Whse Activ Hdr Func";
            begin
                // Fashion WHS...
                WarehouseActivityHeaderFunc_LC.UpdateLines_FN(Rec, FieldNo("BET FN Process Type"));

                // BEDAV FL 07.04.16...
                if "BET FN Process Type" <> "BET FN Process Type"::Pick then
                    Validate("BET FN Pick To Bin Code", '');
                // ... BEDAV FL 07.04.16
                // ...Fashion WHS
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
        }
        field(5232652; "BET FN Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Time';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5232653; "BET FN Created By User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by user';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#15009 Pending removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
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

            CalcFormula = lookup("BET FN Transport Medium".Description where(Code = field("BET FN Transport Medium")));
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
            OptionCaption = 'Open,Released for Stacking,Released for Destacking';
            OptionMembers = Open,"Released for Stacking","Released for Destacking";
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';

            trigger OnValidate()
            var
                WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
            begin
                // Fashion BEDAV FL 30.03.16...
                if (xRec."BET FN Warehouse Status" = xRec."BET FN Warehouse Status"::"Released for Stacking") and ("BET FN Warehouse Status" = "BET FN Warehouse Status"::"Released for Destacking") then
                    WarehouseActivityRequest_LT.CancelQuantities(Rec, '', '', '', '', CurrFieldNo = FieldNo("BET FN Warehouse Status"));
                // ...Fashion BEDAV FL 30.03.16
            end;
        }
        field(5232657; "BET FN No Of Whse Activ Rqsts"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Warehouse Activity Rqst" where("Activity Type" = field(Type),
                                                                    "No." = field("No.")));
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
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));

            trigger OnValidate()
            var
                WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
            begin
                // Fashion WHS BEDAV FL 21.03.16...
                WarehouseActivityRequest_LT.UpdateWhseActivityRequestLine(Rec, FieldNo("BET FN Whse Rplnsht Frm Zn"));
                // ...Fashion WhS BEDAV FL 21.03.16
            end;
        }
        field(5232660; "BET FN Qty Of Whse Activ Rqsts"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Warehouse Activity Rqst"."Qty. Outstanding" where("Activity Type" = field(Type),
                                                                                     "No." = field("No.")));
            Caption = 'Qty. of Whse. Activity Req.';
            DecimalPlaces = 0 : 2;
            Description = 'FN MDE';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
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
                                                                        "Action Type" = const(Take)));
            Caption = 'Total Quantity Take';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407524; "BET FN Total Quantity Place"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Activity Line".Quantity where("Activity Type" = field(Type),
                                                                        "No." = field("No."),
                                                                        "Action Type" = const(Place)));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407525; "BET FN Total Qty Outstd Take"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Activity Line"."Qty. Outstanding" where("Activity Type" = field(Type),
                                                                                  "No." = field("No."),
                                                                                  "Action Type" = const(Take)));
            Caption = 'Total Quantity Outstand. Take';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407526; "BET FN Total Qty Outstd Plc"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Activity Line"."Qty. Outstanding" where("Activity Type" = field(Type),
                                                                                  "No." = field("No."),
                                                                                  "Action Type" = const(Place)));
            Caption = 'Total Quantity Outstand. Place';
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

            trigger OnValidate()
            begin
                // Fashion WHS BEDAV FL 07.04.16...
                if "BET FN Pick To Bin Code" <> '' then
                    TestField("BET FN Process Type", "BET FN Process Type"::Pick);
                // ...Fashion BEDAV WHS FL 07.04.16
            end;
        }
        field(5407528; "BET FN No Of 2MP Whse Shpt Doc"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Warehouse Shipment Header" where("BET FN 2MP Whse Activ Doc" = field("No.")));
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
            OptionCaption = 'Single Order,Multi Order,One Order Item';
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

    keys
    {
        // Fashion Keys:
        // key(Key4; "MDE Sorting Sequence")
        // {
        // }
        // key(Key5; "Location Code", "Created Date")
        // {
        // }
        // key(Key6; "Assigned User ID")
        // {
        // }
        key("BET FN Key1"; "BET FN MDE Sorting Sequence")
        {
        }
    }
}
