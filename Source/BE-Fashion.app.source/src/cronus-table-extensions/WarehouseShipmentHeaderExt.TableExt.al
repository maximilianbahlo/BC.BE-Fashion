/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232682 "Warehouse Shipment Header Ext" extends "Warehouse Shipment Header"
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
        field(5079200; "Allocation Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079201; "Charge forward"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge forward';
            Description = 'FN WHS';
        }
        field(5079211; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN';
            Editable = false;
        }
        field(5079212; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN';
            Editable = false;
        }
        field(5079213; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079215; "Source Document"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document';
            Description = 'FN';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
        }
        field(5079216; "Destination Type"; Enum "Warehouse Destination Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Type';
            Description = 'FN';
            Editable = false;
        }
        field(5079217; "Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            Description = 'FN';
            Editable = false;
            TableRelation = IF ("Destination Type" = CONST(Customer)) Customer."No."
            ELSE
            IF ("Destination Type" = CONST(Vendor)) Vendor."No."
            ELSE
            IF ("Destination Type" = CONST(Location)) Location.Code;
        }
        field(5079218; "Customer Name"; Text[100])
        {

            CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("Destination No.")));
            Caption = 'Customer Name';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079219; "Total Quantity Outstanding"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."Qty. Outstanding" WHERE("No." = FIELD("No.")));
            Caption = 'Total Quantity Outstanding';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079222; "Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Shipment Line".Quantity WHERE("No." = FIELD("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079223; "Total Qty. To Ship"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Shipment Line"."Qty. to Ship" WHERE("No." = FIELD("No.")));
            Caption = 'Total Qty. To Ship';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079224; "Total Qty. Shipped"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Shipment Line"."Qty. Shipped" WHERE("No." = FIELD("No.")));
            Caption = 'Total Qty. Shipped';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079225; "Payment Terms Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Terms Code';
            Description = 'FN';
            TableRelation = "Payment Terms";
        }
        field(5079226; "Payment Method Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Method Code';
            Description = 'FN';
            TableRelation = "Payment Method";
        }
        field(5079227; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            TableRelation = Currency;
        }
        field(5079228; "Total Amount"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line".Amount WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079229; "Total Amount (LCY)"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."Amount (LCY)" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount (LCY)';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079230; "Total Amount Qty. To Ship"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."Amount Qty. to Ship" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount Qty. To Ship';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079231; "Total Amount (LCY) Qty.To Ship"; Decimal)
        {

            CalcFormula = Sum("Warehouse Shipment Line"."Amount (LCY) Qty. to Ship" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount (LCY) Qty.To Ship';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079232; "Pickinglist Printed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pickinglist Printed';
            Description = 'FN';
        }
        field(5079233; "First Printdate Pickinglist"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Printdate Pickinglist';
            Description = 'FN';
        }
        field(5079234; "No. Printed"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. Printed';
            Description = 'FN';
        }
        field(5079235; "Comment Customer"; Boolean)
        {

            CalcFormula = Exist("Comment Line" WHERE("Table Name" = CONST(Customer),
                                                      "No." = FIELD("Destination No.")));
            Caption = 'Comment Customer';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079236; "Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            Description = 'FN';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("Destination No."));
        }
        field(5079237; "Credit Limit Exceeding %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Credit Limit Exceeding %';
            Description = 'FN';
            Editable = false;
        }
        field(5079238; "Due Balance"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Balance';
            Description = 'FN';
            Editable = false;
        }
        field(5079239; Blocked; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked';
            Description = 'FN';
            Editable = false;
        }
        field(5079300; "Prepayment Necessary"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Necessary';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079301; "Prepayment Invoice Posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Invoice Posted';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079302; "Prepayment Cr. Memo Posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Cr. Memo Posted';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079303; "Prepayment Invoice No."; Code[20])
        {

            CalcFormula = Lookup("Sales Invoice Header"."No." WHERE("Prepayment for Whse.Shipm." = FIELD("No.")));
            Caption = 'Prepayment Posted Invoice No.';
            Description = 'FN BEDAV SF 15.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079304; "Prepayment Cr. Memo No."; Code[20])
        {

            CalcFormula = Lookup("Sales Cr.Memo Header"."No." WHERE("Prepayment for Whse.Shipm." = FIELD("No.")));
            Caption = 'Prepayment Posted Cr. Memo No.';
            Description = 'FN BEDAV SF 15.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079305; "Advance Prepayments"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments';
            Description = 'FN BEDAV SF 15.03.16';

            trigger OnValidate()
            var
                PrepaymentFNMgt_LC: Codeunit "Prepayment FN Mgt.";
                UnpaidPrepaymentInvoicesQst: Label 'There are unpaid prepayment invoices that are related to the Whse. Shipment %1.\Still Continue?', Comment = '%1';
                CancelledByUserErr: Label 'Canceled by User.';
            begin
                TestField(Status, Status::Open);
                TestField("Prepayment Invoice Posted", true);
                if "Advance Prepayments" then begin
                    "Advance Prepayments from" := UserId();
                    "Advance Prepayments at" := CurrentDateTime();
                end else begin
                    "Advance Prepayments from" := '';
                    "Advance Prepayments at" := 0DT;
                end;

                if "Advance Prepayments" then begin
                    if not PrepaymentFNMgt_LC.CheckSETAdvancePrepayments(Rec) then
                        if not Confirm(UnpaidPrepaymentInvoicesQst, true, "No.") then
                            Error(CancelledByUserErr);
                    PrepaymentFNMgt_LC.ReleaseWhseShipment(Rec);
                end;
            end;
        }
        field(5079306; "Advance Prepayments from"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments from';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079307; "Advance Prepayments at"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments at';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079389; "Collective Delivery"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Collective Delivery';
            Description = 'FN WHS';
        }
        field(5079390; "Ship. Consolidation No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship. Consolidation No.';
            Description = 'FN WHS';
        }
        field(5232650; "Zone for Picking"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone for Picking';
            Description = 'FN WHS';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"),
                                             "Picking Zone" = CONST(true));

            trigger OnValidate()
            var
                WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
            begin
                // Fashion WHS...
                WhseShpmtHeaderFunctions_LC.UpdateWhsShptLines_FN(Rec, FieldNo("Zone for Picking"));
                // ...Fashion WHS
            end;
        }
        field(5232720; "Last Tracking ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID';
            Description = 'FN SAL';
        }
        field(5407507; "Quantity in Package"; Decimal)
        {

            CalcFormula = Sum("Package Line".Quantity WHERE("Shipment No." = FIELD("No.")));
            Caption = 'Quantity in Package';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407508; "Ship-to Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name';
            Description = 'FN';
        }
        field(5407509; "Ship-to Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name 2';
            Description = 'FN';
        }
        field(5407510; "Ship-to Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address';
            Description = 'FN';
        }
        field(5407511; "Ship-to Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address 2';
            Description = 'FN';
        }
        field(5407512; "Ship-to City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to City';
            Description = 'FN';
        }
        field(5407513; "Ship-to Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Contact';
            Description = 'FN';
        }
        field(5407514; "Ship-to Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Post Code';
            Description = 'FN';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407515; "Ship-to County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to County';
            Description = 'FN';
        }
        field(5407516; "Ship-to Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            Description = 'FN';
            TableRelation = "Country/Region";
        }
        field(5407517; "Per Order one Whs.Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
            Description = 'FN BEDAV LT 27.04.15';
        }
        field(5407518; "MDE Sorting Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'MDE Sorting Sequence';
            Description = 'FN MDE BEDAV FL 09.03.16 --> nur in Temp. Fkt. verwenden!!.';
        }
        field(5407519; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = Lookup("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Description = 'FN MDE BEDAV FL 10.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407520; "Shipment Method Description"; Text[100])
        {

            CalcFormula = Lookup("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Description = 'FN MDE BEDAV FL 10.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407521; "Scan Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Scan Complete';
            Description = 'FN MDE BEDAV FL 11.03.16';

            trigger OnValidate()
            var
                PackageHeader_LT: Record "Package Header";
                PackageLine_LT: Record "Package Line";
            begin
                // Fashion MDE BEDAV FL 11.03.16...
                if "Scan Complete" then begin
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
        field(5407522; "Scan Started"; Boolean)
        {

            CalcFormula = Exist("Package Line" WHERE("Shipment No." = FIELD("No.")));
            Caption = 'Scan Started';
            Description = 'FN MDE BEDAV FL 11.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407523; "2 Step Multip. Whse. Act. Doc."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Whse. Act. Doc.';
            Description = 'FN MDE Multipicking 2 Stufig';
            TableRelation = "Warehouse Activity Header"."No." WHERE(Type = CONST(Movement));
        }
        field(5407524; "2 Step Multip. P. W. Act. Doc."; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Registered Whse. Activity Hdr." WHERE("Whse. Activity No." = FIELD("2 Step Multip. Whse. Act. Doc.")));
            Caption = '2 Step Multip. - No. of posted Whse. Act. Doc.';
            Description = 'FN MDE Multipicking 2 Stufig';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407525; "No. of Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("Warehouse Shipment Line" WHERE("No." = FIELD("No.")));
            Caption = 'No. of Lines';
            Description = 'FN MDE Multipicking 2 Stufig';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407526; "2 Step Multip. Pick From Bin"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Pick From Bin';
            Description = 'FN MDE Multipicking 2 Stufig';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5407527; "1 Step Multip. Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '1 Step Multip. Doc. No.';
            Description = 'FN MDE Multipicking 1 Stufig';
        }
        field(5407528; "Customer Block Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            Description = 'FN BEDAV FD 26.01.17';
            TableRelation = "Customer Block Reason";
        }
        field(5407529; "Customer Block Reason Descript"; Text[50])
        {

            CalcFormula = Lookup("Customer Block Reason".Description WHERE(Code = FIELD("Customer Block Reason Code")));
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
