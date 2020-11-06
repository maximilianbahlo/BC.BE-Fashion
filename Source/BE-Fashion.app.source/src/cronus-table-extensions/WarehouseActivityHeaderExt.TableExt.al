/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232575 "Warehouse Activity Header Ext" extends "Warehouse Activity Header"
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
        field(5232650; "Process Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type';
            Description = 'FN WHS';
            OptionCaption = ' ,Stacking,Whse. Replenishment,Transfer,Picking';
            OptionMembers = " ",Stacking,"Whse. Replenishment",Transfer,Pick;

            trigger OnValidate()
            var
                WarehouseActivityHeaderFunc_LC: Codeunit "Warehouse Activity Header Func";
            begin
                // Fashion WHS...
                WarehouseActivityHeaderFunc_LC.UpdateLines_FN(Rec, FieldNo("Process Type"));

                // BEDAV FL 07.04.16...
                if "Process Type" <> "Process Type"::Pick then
                    Validate("Pick to Bin Code", '');
                // ... BEDAV FL 07.04.16
                // ...Fashion WHS
            end;
        }
        field(5232651; "Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Date';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232652; "Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Time';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232653; "Created by user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by user';
            Description = 'FN WHS';
            Editable = false;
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

            CalcFormula = Lookup("Transport Medium".Description WHERE(Code = FIELD("Transport Medium")));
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
            OptionCaption = 'Open,Released for Stacking,Released for Destacking';
            OptionMembers = Open,"Released for Stacking","Released for Destacking";

            trigger OnValidate()
            var
                WarehouseActivityRequest_LT: Record "Warehouse Activity Request";
            begin
                // Fashion BEDAV FL 30.03.16...
                if (xRec."Whse. Status" = xRec."Whse. Status"::"Released for Stacking") and ("Whse. Status" = "Whse. Status"::"Released for Destacking") then
                    WarehouseActivityRequest_LT.CancelQuantities(Rec, '', '', '', '', CurrFieldNo = FieldNo("Whse. Status"));
                // ...Fashion BEDAV FL 30.03.16
            end;
        }
        field(5232657; "No. of Whse. Activity Requests"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Activity Request" WHERE("Activity Type" = FIELD(Type),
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

            trigger OnValidate()
            var
                WarehouseActivityRequest_LT: Record "Warehouse Activity Request";
            begin
                // Fashion WHS BEDAV FL 21.03.16...
                WarehouseActivityRequest_LT.UpdateWhseActivityRequestLine(Rec, FieldNo("Whse. Replenishment from Zone"));
                // ...Fashion WhS BEDAV FL 21.03.16
            end;
        }
        field(5232660; "Qty. of Whse. Activity Req."; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Activity Request"."Qty. Outstanding" WHERE("Activity Type" = FIELD(Type),
                                                                                     "No." = FIELD("No.")));
            Caption = 'Qty. of Whse. Activity Req.';
            DecimalPlaces = 0 : 2;
            Description = 'FN MDE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407518; "MDE Sorting Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'MDE Sorting Sequence';
            Description = 'FN BEDAV MDE FL 09.03.16 --> nur in Temp. Fkt. verwenden!!.';
        }
        field(5407519; "Total Quantity Outstanding"; Decimal)
        {

            CalcFormula = Sum("Warehouse Activity Line"."Qty. Outstanding" WHERE("Activity Type" = FIELD(Type),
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
            CalcFormula = Sum("Warehouse Activity Line".Quantity WHERE("Activity Type" = FIELD(Type),
                                                                        "No." = FIELD("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407521; "Total Quantity Outstanding Rep"; Decimal)
        {

            CalcFormula = Sum("Warehouse Activity Request"."Qty. Outstanding" WHERE("Activity Type" = FIELD(Type),
                                                                                     "No." = FIELD("No.")));
            Caption = 'Total Quantity Outstanding Rep';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407522; "Total Quantity Repl."; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Activity Request".Quantity WHERE("Activity Type" = FIELD(Type),
                                                                           "No." = FIELD("No.")));
            Caption = 'Total Quantity Repl.';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407523; "Total Quantity Take"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Activity Line".Quantity WHERE("Activity Type" = FIELD(Type),
                                                                        "No." = FIELD("No."),
                                                                        "Action Type" = CONST(Take)));
            Caption = 'Total Quantity Take';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407524; "Total Quantity Place"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Activity Line".Quantity WHERE("Activity Type" = FIELD(Type),
                                                                        "No." = FIELD("No."),
                                                                        "Action Type" = CONST(Place)));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407525; "Total Quantity Outstand. Take"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Activity Line"."Qty. Outstanding" WHERE("Activity Type" = FIELD(Type),
                                                                                  "No." = FIELD("No."),
                                                                                  "Action Type" = CONST(Take)));
            Caption = 'Total Quantity Outstand. Take';
            DecimalPlaces = 0 : 5;
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407526; "Total Quantity Outstand. Place"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Activity Line"."Qty. Outstanding" WHERE("Activity Type" = FIELD(Type),
                                                                                  "No." = FIELD("No."),
                                                                                  "Action Type" = CONST(Place)));
            Caption = 'Total Quantity Outstand. Place';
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

            trigger OnValidate()
            begin
                // Fashion WHS BEDAV FL 07.04.16...
                if "Pick to Bin Code" <> '' then
                    TestField("Process Type", "Process Type"::Pick);
                // ...Fashion BEDAV WHS FL 07.04.16
            end;
        }
        field(5407528; "No. of 2. Step Whse. Shpt. Doc"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Shipment Header" WHERE("2 Step Multip. Whse. Act. Doc." = FIELD("No.")));
            Caption = 'No. of 2. Step Whse. Shpt. Doc';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        #region [pmde]
        field(5407530; "Picking Type"; Option)
        {
            Caption = 'Picking Type';
            DataClassification = ToBeClassified;
            Description = 'beterna SFI 09.04.20 PMDE';
            OptionCaption = 'Single Order,Multi Order,One Order Item';
            OptionMembers = "Single Order","Multi Order","One Item Order";
        }
        field(5407531; "Whse. Document Type"; Option)
        {
            Caption = 'Whse. Document Type';
            DataClassification = ToBeClassified;
            Description = 'beterna SFI 15.04.20 PMDE';
            Editable = false;
            OptionCaption = ' ,Receipt,Shipment,Internal Put-away,Internal Pick,Production,Movement Worksheet,,Assembly';
            OptionMembers = " ",Receipt,Shipment,"Internal Put-away","Internal Pick",Production,"Movement Worksheet",,Assembly;
        }
        field(5407532; "Whse. Document No."; Code[20])
        {
            Caption = 'Whse. Document No.';
            DataClassification = ToBeClassified;
            Description = 'beterna SFI 15.04.20 PMDE';
            Editable = false;
            TableRelation = IF ("Whse. Document Type" = CONST(Receipt)) "Posted Whse. Receipt Header"."No." WHERE("No." = FIELD("Whse. Document No."))
            ELSE
            IF ("Whse. Document Type" = CONST(Shipment)) "Warehouse Shipment Header"."No." WHERE("No." = FIELD("Whse. Document No."))
            ELSE
            IF ("Whse. Document Type" = CONST("Internal Put-away")) "Whse. Internal Put-away Header"."No." WHERE("No." = FIELD("Whse. Document No."))
            ELSE
            IF ("Whse. Document Type" = CONST("Internal Pick")) "Whse. Internal Pick Header"."No." WHERE("No." = FIELD("Whse. Document No."))
            ELSE
            IF ("Whse. Document Type" = CONST(Production)) "Production Order"."No." WHERE("No." = FIELD("Whse. Document No."))
            ELSE
            IF ("Whse. Document Type" = CONST(Assembly)) "Assembly Header"."No." WHERE("Document Type" = CONST(Order),
                                                                                                           "No." = FIELD("Whse. Document No."));
        }
        field(5407533; "Picking Carriage No."; Code[10])
        {
            Caption = 'Picking Carriage No.';
            DataClassification = ToBeClassified;
            Description = 'beterna SFI 21.04.20 PMDE';
            TableRelation = "Picking Carriage Header"."No.";
        }
        #endregion [pmde]
    }
}
