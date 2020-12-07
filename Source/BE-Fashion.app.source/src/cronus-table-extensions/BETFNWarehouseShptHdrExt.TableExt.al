/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232682 "BET FN Warehouse Shpt Hdr Ext" extends "Warehouse Shipment Header"
{
    // Fashion Keys:
    // key(Key3; "Destination Type", "Destination No.")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key4; "Allocation Document No.")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key5; "Shipping Agent Code")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key6; "Source Type", "Source Subtype", "Source No.")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key7; "MDE Sorting Sequence")
    // {
    // }
    // key(Key8; "Shipment Date", "Document Status")
    // {
    // }

    // Fashion FK,MDE,SAL,WHS
    // 
    // BEDAV USC 15.10.14 Fehler in Fkt. FillWhseShpmtHeaderFieldsTrans_FN korrigiert
    // BEDAV USC 17.10.14 Performanceoptimierung in Fkt. CalcDeliveryStatus_FN vorgenommen
    // BEDAV LT 27.04.15 Field 5407517; FillWhseShpmtHeaderFields_FN
    // BEDAV SF 26.02.16 DeleteWhseShipFreightCost_FN  + Aufruf Delete Trigger
    // BEDAV MDE FL 09.03.16 Feld  5407518 "MDE Sorting Sequence" --> FN BEDAV MDE FL 09.03.16 --> nur in Temp. Fkt. verwenden!!!
    //                             Key "MDE Sorting Sequence"
    // Fashion WHS 14.03.16 Fkt. GetPickingZone(rec);
    // BEDAV SF 15.03.16 new fields 5079300..5079307, Vorauszahlung
    // BEDAV FL 24.06.15 Feld 5079201, inkl. Zuweisung
    // BEDAV FL 29.03.16 Fkt. GetAddInfoCommentsForWeightPage
    // BEDAV CLI 06.04.16 Prüfung Lagermitarbeiter
    // FN WHS Multipicking 2 Step FL 08.04.16 Felder 5407523f
    // BEDAV FL 26.04.16 Felder vom WA auf das Paket vererben
    // BEDAV DAN 17.11.16 Feld 5407519 Shipping Agent Name Feldlänge 30 -> 50
    // BEDAV FD 26.01.17 Field 5407528 Customer Block Reason Code
    //                   Field 5407529 Customer Block Reason Descript
    // BEDAV FD 30.01.17 Kommentierung bei Feld 5407529 korrigiert
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Code-Isolierung: - FN-Events vom 21.03.19 durch Standard-Events aus zukünftigem Release ersetzt
    // beterna CLI 30.07.19 Code-Isolierung: - FN-Funktionen in COD5079426 "Whse. Shpt. Header Functions" ausgelagert, Funktionsaufrufe angepasst:
    //                                             - FillWhseShpmtHeaderFields_FN
    //                                             - DeletePackages_FN
    //                                             - CalcDeliveryStatus_FN
    //                                             - FillWhseShpmtHeaderFieldsTrans_FN
    //                                             - UpdateWhsShptLines_FN
    //                                             - DeleteWhseShipFreightCost_FN
    //                                             - GetPickingZone_FN
    // beterna KWE 26.08.2019 - Shipping Agent Code - OnValidate(), Shipping Agent Service Code - OnValidate(),
    //                          OnDelete() in COD5407807 ausgelagert

    fields
    {
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079201; "BET FN Charge Forward"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge forward';
            Description = 'FN WHS';
        }
        field(5079211; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN';
            Editable = false;
        }
        field(5079212; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN';
            Editable = false;
        }
        field(5079213; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079215; "BET FN Source Document"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document';
            Description = 'FN';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
        }
        field(5079216; "BET FN Destination Type"; Enum "Warehouse Destination Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Type';
            Description = 'FN';
            Editable = false;
        }
        field(5079217; "BET FN Destination No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            Description = 'FN';
            Editable = false;
            TableRelation = IF ("BET FN Destination Type" = CONST(Customer)) Customer."No."
            ELSE
            IF ("BET FN Destination Type" = CONST(Vendor)) Vendor."No."
            ELSE
            IF ("BET FN Destination Type" = CONST(Location)) Location.Code;
        }
        field(5079218; "BET FN Customer Name"; Text[100])
        {

            CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("BET FN Destination No")));
            Caption = 'Customer Name';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079219; "BET FN Total Quantity Outstd"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."Qty. Outstanding" WHERE("No." = FIELD("No.")));
            Caption = 'Total Quantity Outstanding';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079222; "BET FN Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Shipment Line".Quantity WHERE("No." = FIELD("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079223; "BET FN Total Quantity To Ship"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Shipment Line"."Qty. to Ship" WHERE("No." = FIELD("No.")));
            Caption = 'Total Qty. To Ship';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079224; "BET FN Total Quantity Shipped"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Shipment Line"."Qty. Shipped" WHERE("No." = FIELD("No.")));
            Caption = 'Total Qty. Shipped';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079225; "BET FN Payment Terms Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Terms Code';
            Description = 'FN';
            TableRelation = "Payment Terms";
        }
        field(5079226; "BET FN Payment Method Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Method Code';
            Description = 'FN';
            TableRelation = "Payment Method";
        }
        field(5079227; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            TableRelation = Currency;
        }
        field(5079228; "BET FN Total Amount"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."BET FN Amount" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079229; "BET FN Total Amount LCY"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."BET FN Amount LCY" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount (LCY)';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079230; "BET FN Total Amount Qty To Shp"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."BET FN Amount Quantity To Ship" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount Qty. To Ship';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079231; "BET FN Tot Amt LCY Qty To Shp"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."BET FN Amount LCY Qty To Shp" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount (LCY) Qty.To Ship';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079232; "BET FN Picking List Printed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pickinglist Printed';
            Description = 'FN';
        }
        field(5079233; "BET FN First Print D Pickg Lt"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Printdate Pickinglist';
            Description = 'FN';
        }
        field(5079234; "BET FN No Printed"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. Printed';
            Description = 'FN';
        }
        field(5079235; "BET FN Comment Customer"; Boolean)
        {

            CalcFormula = Exist("Comment Line" WHERE("Table Name" = CONST(Customer),
                                                      "No." = FIELD("BET FN Destination No")));
            Caption = 'Comment Customer';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079236; "BET FN Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            Description = 'FN';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("BET FN Destination No"));
        }
        field(5079237; "BET FN Credit Limit Excdg Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Credit Limit Exceeding %';
            Description = 'FN';
            Editable = false;
        }
        field(5079238; "BET FN Due Balance"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Balance';
            Description = 'FN';
            Editable = false;
        }
        field(5079239; "BET FN Blocked"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked';
            Description = 'FN';
            Editable = false;
        }
        field(5079300; "BET FN Prepayment Necessary"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Necessary';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079301; "BET FN Prepayment Invoice Pstd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Invoice Posted';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079302; "BET FN Prepayment Cr Memo Pstd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Cr. Memo Posted';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079303; "BET FN Prepayment Invoice No"; Code[20])
        {

            CalcFormula = Lookup("Sales Invoice Header"."No." WHERE("BET FN Prepmt For Whse Shpt" = FIELD("No.")));
            Caption = 'Prepayment Posted Invoice No.';
            Description = 'FN BEDAV SF 15.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079304; "BET FN Prepayment Cr Memo No"; Code[20])
        {

            CalcFormula = Lookup("Sales Cr.Memo Header"."No." WHERE("BET FN Prepmt For Whse Shpt" = FIELD("No.")));
            Caption = 'Prepayment Posted Cr. Memo No.';
            Description = 'FN BEDAV SF 15.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079305; "BET FN Advance Prepayments"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments';
            Description = 'FN BEDAV SF 15.03.16';

            trigger OnValidate()
            var
                PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
                UnpaidPrepaymentInvoicesQst: Label 'There are unpaid prepayment invoices that are related to the Whse. Shipment %1.\Still Continue?', Comment = '%1';
                CancelledByUserErr: Label 'Canceled by User.';
            begin
                TestField(Status, Status::Open);
                TestField("BET FN Prepayment Invoice Pstd", true);
                if "BET FN Advance Prepayments" then begin
                    "BET FN Advance Prepayments Frm" := UserId();
                    "BET FN Advance Prepayments At" := CurrentDateTime();
                end else begin
                    "BET FN Advance Prepayments Frm" := '';
                    "BET FN Advance Prepayments At" := 0DT;
                end;

                if "BET FN Advance Prepayments" then begin
                    if not PrepaymentFNMgt_LC.CheckSETAdvancePrepayments(Rec) then
                        if not Confirm(UnpaidPrepaymentInvoicesQst, true, "No.") then
                            Error(CancelledByUserErr);
                    PrepaymentFNMgt_LC.ReleaseWhseShipment(Rec);
                end;
            end;
        }
        field(5079306; "BET FN Advance Prepayments Frm"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments from';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079307; "BET FN Advance Prepayments At"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments at';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079389; "BET FN Collective Delivery"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Collective Delivery';
            Description = 'FN WHS';
        }
        field(5079390; "BET FN Shipment Consoldt No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship. Consolidation No.';
            Description = 'FN WHS';
        }
        field(5232650; "BET FN Zone For Picking"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone for Picking';
            Description = 'FN WHS';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"),
                                             "BET FN Picking Zone" = CONST(true));

            trigger OnValidate()
            var
                WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
            begin
                // Fashion WHS...
                WhseShpmtHeaderFunctions_LC.UpdateWhsShptLines_FN(Rec, FieldNo("BET FN Zone For Picking"));
                // ...Fashion WHS
            end;
        }
        field(5232720; "BET FN Last Tracking ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID';
            Description = 'FN SAL';
        }
        field(5407507; "BET FN Quantity In Package"; Decimal)
        {

            CalcFormula = Sum("BET FN Package Line".Quantity WHERE("Shipment No." = FIELD("No.")));
            Caption = 'Quantity in Package';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407508; "BET FN Ship To Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name';
            Description = 'FN';
        }
        field(5407509; "BET FN Ship To Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name 2';
            Description = 'FN';
        }
        field(5407510; "BET FN Ship To Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address';
            Description = 'FN';
        }
        field(5407511; "BET FN Ship To Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address 2';
            Description = 'FN';
        }
        field(5407512; "BET FN Ship To City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to City';
            Description = 'FN';
        }
        field(5407513; "BET FN Ship To Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Contact';
            Description = 'FN';
        }
        field(5407514; "BET FN Ship To Posting Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Post Code';
            Description = 'FN';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407515; "BET FN Ship To County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to County';
            Description = 'FN';
        }
        field(5407516; "BET FN Ship To Cntry Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            Description = 'FN';
            TableRelation = "Country/Region";
        }
        field(5407517; "BET FN Per Order One Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
            Description = 'FN BEDAV LT 27.04.15';
        }
        field(5407518; "BET FN MDE Sorting Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'MDE Sorting Sequence';
            Description = 'FN MDE BEDAV FL 09.03.16 --> nur in Temp. Fkt. verwenden!!.';
        }
        field(5407519; "BET FN Shipping Agent Name"; Text[50])
        {

            CalcFormula = Lookup("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Description = 'FN MDE BEDAV FL 10.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407520; "BET FN Shipment Method Desc"; Text[100])
        {

            CalcFormula = Lookup("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Description = 'FN MDE BEDAV FL 10.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407521; "BET FN Scan Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Scan Complete';
            Description = 'FN MDE BEDAV FL 11.03.16';

            trigger OnValidate()
            var
                PackageHeader_LT: Record "BET FN Package Header";
                PackageLine_LT: Record "BET FN Package Line";
            begin
                // Fashion MDE BEDAV FL 11.03.16...
                if "BET FN Scan Complete" then begin
                    PackageHeader_LT.Reset();
                    PackageHeader_LT.SetCurrentKey("Shipment No.");
                    PackageHeader_LT.SetRange("Shipment No.", "No.");
                    if PackageHeader_LT.Find('-') then
                        repeat
                            PackageLine_LT.Reset();
                            PackageLine_LT.SetRange("Document No.", PackageHeader_LT."No.");
                            if PackageLine_LT.IsEmpty() then
                                PackageHeader_LT.Delete(true);
                        until PackageHeader_LT.Next() = 0;
                end;
                // ...Fashion MDE BEDAV FL 11.03.16
            end;
        }
        field(5407522; "BET FN Scan Started"; Boolean)
        {

            CalcFormula = Exist("BET FN Package Line" WHERE("Shipment No." = FIELD("No.")));
            Caption = 'Scan Started';
            Description = 'FN MDE BEDAV FL 11.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407523; "BET FN 2MP Whse Activ Doc"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Whse. Act. Doc.';
            Description = 'FN MDE Multipicking 2 Stufig';
            TableRelation = "Warehouse Activity Header"."No." WHERE(Type = CONST(Movement));
        }
        field(5407524; "BET FN 2MP Pstd Whse Activ Doc"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Registered Whse. Activity Hdr." WHERE("Whse. Activity No." = FIELD("BET FN 2MP Whse Activ Doc")));
            Caption = '2 Step Multip. - No. of posted Whse. Act. Doc.';
            Description = 'FN MDE Multipicking 2 Stufig';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407525; "BET FN No Of Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Shipment Line" WHERE("No." = FIELD("No.")));
            Caption = 'No. of Lines';
            Description = 'FN MDE Multipicking 2 Stufig';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407526; "BET FN 2MP Pick From Bin"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Pick From Bin';
            Description = 'FN MDE Multipicking 2 Stufig';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5407527; "BET FN 1MP Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '1 Step Multip. Doc. No.';
            Description = 'FN MDE Multipicking 1 Stufig';
        }
        field(5407528; "BET FN Customer Block Rsn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            Description = 'FN BEDAV FD 26.01.17';
            TableRelation = "BET FN Customer Block Reason";
        }
        field(5407529; "BET FN Customer Block Rsn Desc"; Text[50])
        {

            CalcFormula = Lookup("BET FN Customer Block Reason".Description WHERE(Code = FIELD("BET FN Customer Block Rsn Code")));
            Caption = 'Customer Block Reason Description';
            Description = 'FN BEDAV FD 26.01.17';
            Editable = false;
            FieldClass = FlowField;
        }
        #region [pmde]
        field(5407530; "Picking Type"; Option)
        {
            Caption = 'Picking Type';
            DataClassification = ToBeClassified;
            Description = 'beterna SFI 09.04.20 PMDE';
            OptionCaption = 'Single Order,Multi Order,One Item Order';
            OptionMembers = "Single Order","Multi Order","One Item Order";
        }
        #endregion [pmde]
    }
}
