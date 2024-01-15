/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232682 "BET FN Warehouse Shpt Hdr Ext" extends "Warehouse Shipment Header"
{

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
            Editable = false;
        }
        field(5079201; "BET FN Charge Forward"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge forward';
        }
        field(5079211; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(5079212; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(5079213; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(5079215; "BET FN Source Document"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
        }
        field(5079216; "BET FN Destination Type"; Enum "Warehouse Destination Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Type';
            Editable = false;
        }
        field(5079217; "BET FN Destination No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            Editable = false;
            TableRelation = if ("BET FN Destination Type" = const(Customer)) Customer."No."
            else
            if ("BET FN Destination Type" = const(Vendor)) Vendor."No."
            else
            if ("BET FN Destination Type" = const(Location)) Location.Code;
        }
        field(5079218; "BET FN Customer Name"; Text[100])
        {
            CalcFormula = lookup(Customer.Name where("No." = field("BET FN Destination No")));
            Caption = 'Customer Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079219; "BET FN Total Quantity Outstd"; Decimal)
        {
            CalcFormula = sum("Warehouse Shipment Line"."Qty. Outstanding" where("No." = field("No.")));
            Caption = 'Total Quantity Outstanding';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079222; "BET FN Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Shipment Line".Quantity where("No." = field("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079223; "BET FN Total Quantity To Ship"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Warehouse Shipment Line"."Qty. to Ship" where("No." = field("No.")));
            Caption = 'Total Qty. To Ship';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079224; "BET FN Total Quantity Shipped"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Warehouse Shipment Line"."Qty. Shipped" where("No." = field("No.")));
            Caption = 'Total Qty. Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079225; "BET FN Payment Terms Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";
        }
        field(5079226; "BET FN Payment Method Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Method Code';
            TableRelation = "Payment Method";
        }
        field(5079227; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(5079228; "BET FN Total Amount"; Decimal)
        {
            CalcFormula = sum("Warehouse Shipment Line"."BET FN Amount" where("No." = field("No.")));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079229; "BET FN Total Amount LCY"; Decimal)
        {
            CalcFormula = sum("Warehouse Shipment Line"."BET FN Amount LCY" where("No." = field("No.")));
            Caption = 'Total Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079230; "BET FN Total Amount Qty To Shp"; Decimal)
        {
            CalcFormula = sum("Warehouse Shipment Line"."BET FN Amount Quantity To Ship" where("No." = field("No.")));
            Caption = 'Total Amount Qty. To Ship';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079231; "BET FN Tot Amt LCY Qty To Shp"; Decimal)
        {
            CalcFormula = sum("Warehouse Shipment Line"."BET FN Amount LCY Qty To Shp" where("No." = field("No.")));
            Caption = 'Total Amount (LCY) Qty.To Ship';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079232; "BET FN Picking List Printed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pickinglist Printed';
        }
        field(5079233; "BET FN First Print D Pickg Lt"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Printdate Pickinglist';
        }
        field(5079234; "BET FN No Printed"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. Printed';
        }
        field(5079235; "BET FN Comment Customer"; Boolean)
        {
            CalcFormula = exist("Comment Line" where("Table Name" = const(Customer),
                                                      "No." = field("BET FN Destination No")));
            Caption = 'Comment Customer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079236; "BET FN Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("BET FN Destination No"));
        }
        field(5079237; "BET FN Credit Limit Excdg Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Credit Limit Exceeding %';
            Editable = false;
        }
        field(5079238; "BET FN Due Balance"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Balance';
            Editable = false;
        }
        field(5079239; "BET FN Blocked"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked';
            Editable = false;
        }
        #region [receiving-address]
        field(5079280; "BET FN Receiving Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Location Code';
            TableRelation = Location;
        }
        field(5079281; "BET FN Receiving Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Name';
        }
        field(5079282; "BET FN Receiving Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Name 2';
        }
        field(5079283; "BET FN Receiving Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Address';
        }
        field(5079284; "BET FN Receiving Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Address 2';
        }
        field(5079285; "BET FN Receiving City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving City';
        }
        field(5079286; "BET FN Receiving Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Contact';
        }
        field(5079287; "BET FN Receiving Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Post Code';
        }
        field(5079288; "BET FN Receiving County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving County';
        }
        field(5079289; "BET FN Rec. Country/Region"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Country/Region Code';
            TableRelation = "Country/Region";
        }
        #endregion [receiving-address]
        field(5079290; "BET FN In-house Collection"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'In-house Collection';
        }
        field(5079300; "BET FN Prepayment Necessary"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Necessary';
        }
        field(5079301; "BET FN Prepayment Invoice Pstd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Invoice Posted';
        }
        field(5079302; "BET FN Prepayment Cr Memo Pstd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Cr. Memo Posted';
        }
        field(5079303; "BET FN Prepayment Invoice No"; Code[20])
        {
            CalcFormula = lookup("Sales Invoice Header"."No." where("BET FN Prepmt For Whse Shpt" = field("No.")));
            Caption = 'Prepayment Posted Invoice No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079304; "BET FN Prepayment Cr Memo No"; Code[20])
        {
            CalcFormula = lookup("Sales Cr.Memo Header"."No." where("BET FN Prepmt For Whse Shpt" = field("No.")));
            Caption = 'Prepayment Posted Cr. Memo No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079305; "BET FN Advance Prepayments"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments';

            trigger OnValidate()
            var
                PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
                ConfirmManagement: Codeunit "Confirm Management";
                CancelledByUserErr: Label 'Canceled by User.';
                UnpaidPrepaymentInvoicesQst: Label 'There are unpaid prepayment invoices that are related to the Whse. Shipment %1.\Still Continue?', Comment = '%1';
            begin
                TestField(Status, Status::Open);
                TestField("BET FN Prepayment Invoice Pstd", true);
                if "BET FN Advance Prepayments" then begin
                    "BET FN Advance Prepayments Frm" := BETFNHelpersGeneral.ReturnUserId();
                    "BET FN Advance Prepayments At" := CurrentDateTime();
                end else begin
                    "BET FN Advance Prepayments Frm" := '';
                    "BET FN Advance Prepayments At" := 0DT;
                end;

                if "BET FN Advance Prepayments" then begin
                    if not PrepaymentFNMgt_LC.CheckSETAdvancePrepayments(Rec) then
                        if not ConfirmManagement.GetResponse(StrSubstNo(UnpaidPrepaymentInvoicesQst, "No."), true) then
                            Error(CancelledByUserErr);
                    PrepaymentFNMgt_LC.ReleaseWhseShipment(Rec);
                end;
            end;
        }
        field(5079306; "BET FN Advance Prepayments Frm"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments from';
        }
        field(5079307; "BET FN Advance Prepayments At"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments at';
        }
        field(5079389; "BET FN Collective Delivery"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Collective Delivery';
        }
        field(5079390; "BET FN Shipment Consoldt No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship. Consolidation No.';
        }
        field(5232650; "BET FN Zone For Picking"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone for Picking';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"),
                                             "BET FN Picking Zone" = const(true));

            trigger OnValidate()
            var
                WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
            begin
                // Fashion WHS...
                WhseShpmtHeaderFunctions_LC.UpdateWhsShptLines_FN(Rec, FieldNo("BET FN Zone For Picking"));
                // ...Fashion WHS
            end;
        }
        #region [shipping-agent-label]
        field(5232720; "BET FN Last Tracking ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID';
        }
        #endregion [shipping-agent-label]
        field(5407507; "BET FN Quantity In Package"; Decimal)
        {

            CalcFormula = sum("BET FN Package Line".Quantity where("Shipment No." = field("No.")));
            Caption = 'Quantity in Package';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407508; "BET FN Ship To Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name';
        }
        field(5407509; "BET FN Ship To Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name 2';
        }
        field(5407510; "BET FN Ship To Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address';
        }
        field(5407511; "BET FN Ship To Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address 2';
        }
        field(5407512; "BET FN Ship To City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to City';
        }
        field(5407513; "BET FN Ship To Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Contact';
        }
        field(5407514; "BET FN Ship To Posting Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Post Code';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407515; "BET FN Ship To County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to County';
        }
        field(5407516; "BET FN Ship To Cntry Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(5407517; "BET FN Per Order One Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
        }
        field(5407518; "BET FN MDE Sorting Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'MDE Sorting Sequence';
            Description = 'FN MDE BEDAV FL 09.03.16 --> nur in Temp. Fkt. verwenden!!.';
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407519; "BET FN Shipping Agent Name"; Text[50])
        {

            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Description = 'FN MDE BEDAV FL 10.03.16';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407520; "BET FN Shipment Method Desc"; Text[100])
        {

            CalcFormula = lookup("Shipment Method".Description where(Code = field("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Description = 'FN MDE BEDAV FL 10.03.16';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407521; "BET FN Scan Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Scan Complete';
            Description = 'FN MDE BEDAV FL 11.03.16';
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';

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
            CalcFormula = exist("BET FN Package Line" where("Shipment No." = field("No.")));
            Caption = 'Scan Started';
            Description = 'FN MDE BEDAV FL 11.03.16';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';

        }
        field(5407523; "BET FN 2MP Whse Activ Doc"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Whse. Act. Doc.';
            Description = 'FN MDE Multipicking 2 Stufig';
            TableRelation = "Warehouse Activity Header"."No." where(Type = const(Movement));
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407524; "BET FN 2MP Pstd Whse Activ Doc"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Registered Whse. Activity Hdr." where("Whse. Activity No." = field("BET FN 2MP Whse Activ Doc")));
            Caption = '2 Step Multip. - No. of posted Whse. Act. Doc.';
            Description = 'FN MDE Multipicking 2 Stufig';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407525; "BET FN No Of Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Warehouse Shipment Line" where("No." = field("No.")));
            Caption = 'No. of Lines';
            Description = 'FN MDE Multipicking 2 Stufig';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407526; "BET FN 2MP Pick From Bin"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Pick From Bin';
            Description = 'FN MDE Multipicking 2 Stufig';
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407527; "BET FN 1MP Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '1 Step Multip. Doc. No.';
            Description = 'FN MDE Multipicking 1 Stufig';
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407528; "BET FN Customer Block Rsn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            TableRelation = "BET FN Customer Block Reason";
        }
        field(5407529; "BET FN Customer Block Rsn Desc"; Text[50])
        {
            CalcFormula = lookup("BET FN Customer Block Reason".Description where(Code = field("BET FN Customer Block Rsn Code")));
            Caption = 'Customer Block Reason Description';
            Editable = false;
            FieldClass = FlowField;
        }
        #region [pmde]
        field(5407530; "BET FN Picking Type"; Option)
        {
            Caption = 'Picking Type';
            DataClassification = CustomerContent;
            OptionCaption = 'Single Order,Multi Order,One Item Order';
            OptionMembers = "Single Order","Multi Order","One Item Order";
        }
        #endregion [pmde]
        #region [shadow-stock]
        field(5594090; "BET FN Shadow Loc Customer"; Boolean)
        {
            Caption = 'Shadow Location Customer';
            DataClassification = CustomerContent;
        }
        field(5594091; "BET FN Shadow Location Code"; Code[10])
        {
            Caption = 'Shadow Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location where("BET FN Shadow Location" = const(true),
                                           "Use As In-Transit" = const(false));
        }
        field(5594092; "BET FN Shadow Location Desc"; Text[50])
        {
            CalcFormula = lookup(Location."BET FN Description" where(Code = field("BET FN Shadow Location Code")));
            Caption = 'Shadow Location Description';
            FieldClass = FlowField;
            Editable = false;
        }
        #endregion [shadow-stock]
    }

    keys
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
        key("BET FN Key1"; "BET FN Destination Type", "BET FN Destination No")
        {
            MaintainSiftIndex = false;
        }
        key("BET FN Key2"; "BET FN Allocation Document No")
        {
            MaintainSiftIndex = false;
        }
        key("BET FN Key3"; "BET FN Source Type", "BET FN Source Subtype", "BET FN Source No")
        {
            MaintainSiftIndex = false;
        }
        key("BET FN Key4"; "BET FN MDE Sorting Sequence")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
    }
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
}
