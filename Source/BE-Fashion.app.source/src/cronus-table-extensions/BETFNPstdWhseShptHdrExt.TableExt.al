/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407683 "BET FN Pstd Whse Shpt Hdr Ext" extends "Posted Whse. Shipment Header"
{
    // FASHION KEYS:  Destination No.,Destination Type
    //                Create OUT DESADV  => EDI
    // 
    // Fashion EDI,MDE,WHS
    // 
    // BEDAV LT 27.04.15 Field 5407517
    // BEDAV SF 15.03.16 new fields 5079300..5079304, Vorauszahlung
    // BEDAV CLI 06.04.16 Prüfung Lagermitarbeiter
    // FN WHS Multipicking 2 Step FL 08.04.16 Felder 5407523f
    // BEDAV BL 27.05.2016 : altes EDI Feld 5079445 "Create OUT DESADV" gelöscht -> jetzt über EDI Partner, Key 5 = "Create OUT DESADV" gelöscht
    // BEDAV FN SAL - Feld "Last Tracking ID"
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Code-Isolierung: - FN-Events vom 21.03.19 durch Standard-Events aus zukünftigem Release ersetzt
    // beterna CLI 12.08.19 Merge BC140RTM auf BC140CU2
    // beterna KWE 06.12.19 OnDelete um IsDocumentDeletionAllowed erweitert

    // Alte Fashion Keys:
    // key(Key4; "Destination No.", "Destination Type")
    // {
    // }
    // key(Key5; "Posting Date")
    // {
    // }

    fields
    {
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
            Description = 'FN';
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
        field(5079222; "BET FN Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Posted Whse. Shipment Line".Quantity WHERE("No." = FIELD("No.")));
            Caption = 'Total Quantity';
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

            CalcFormula = Sum("Posted Whse. Shipment Line"."BET FN Amount" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079229; "BET FN Total Amount LCY"; Decimal)
        {

            CalcFormula = Sum("Posted Whse. Shipment Line"."BET FN Amount LCY" WHERE("No." = FIELD("No.")));
            Caption = 'Total Amount (LCY)';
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
        field(5079236; "BET FN Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            Description = 'FN';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("BET FN Destination No"));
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

            CalcFormula = Lookup("Sales Invoice Header"."No." WHERE("BET FN Prepmt For Whse Shpt" = FIELD("Whse. Shipment No.")));
            Caption = 'Prepayment Posted Invoice No.';
            Description = 'FN BEDAV SF 15.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079304; "BET FN Prepayment Cr Memo No"; Code[20])
        {

            CalcFormula = Lookup("Sales Cr.Memo Header"."No." WHERE("BET FN Prepmt For Whse Shpt" = FIELD("Whse. Shipment No.")));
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
        field(5232720; "BET FN Last Tracking ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID';
            Description = 'FN SAL';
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
        field(5407523; "BET FN 2MP Whse Activ Doc"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Whse. Act. Doc.';
            Description = 'FN WHS Multipicking 2 Step';
            TableRelation = "Warehouse Activity Header";
        }
        field(5407524; "BET FN 2MP Pstd Whse Activ Doc"; Integer)
        {

            CalcFormula = Count("Registered Whse. Activity Hdr." WHERE("Whse. Activity No." = FIELD("BET FN 2MP Whse Activ Doc")));
            Caption = '2 Step Multip. - No. of posted Whse. Act. Doc.';
            Description = 'FN WHS Multipicking 2 Step';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407526; "BET FN 2MP Pick From Bin"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Pick From Bin';
            Description = 'FN WHS Multipicking 2 Step';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5407527; "BET FN 1MP Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '1 Step Multip. Doc. No.';
            Description = 'FN MDE Multipicking 1 Stufig';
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

    trigger OnBeforeDelete()
    var
        PostWhseDelete: Codeunit "BET FN Post Whse Delete";
    begin
        PostWhseDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
