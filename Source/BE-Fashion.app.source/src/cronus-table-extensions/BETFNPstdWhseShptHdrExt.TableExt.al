/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407683 "BET FN Pstd Whse Shpt Hdr Ext" extends "Posted Whse. Shipment Header"
{

    // Fashion [edi],MDE,WHS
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

    fields
    {
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
            ToolTip = 'Specifies the Allocation Document No.';
        }
        field(5079201; "BET FN Charge Forward"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge forward';
            ToolTip = 'Specifies if the Charge is forwarded.';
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
            ToolTip = 'Specifies the Destination No.';
        }
        field(5079218; "BET FN Customer Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("BET FN Destination No")));
            Caption = 'Customer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Customer Name.';
        }
        field(5079222; "BET FN Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Posted Whse. Shipment Line".Quantity where("No." = field("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity.';
        }
        field(5079225; "BET FN Payment Terms Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";
            ToolTip = 'Specifies the Payment Terms Code.';
        }
        field(5079226; "BET FN Payment Method Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Method Code';
            TableRelation = "Payment Method";
            ToolTip = 'Specifies the Payment Method Code.';
        }
        field(5079227; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
        field(5079228; "BET FN Total Amount"; Decimal)
        {

            CalcFormula = sum("Posted Whse. Shipment Line"."BET FN Amount" where("No." = field("No.")));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Amount.';
        }
        field(5079229; "BET FN Total Amount LCY"; Decimal)
        {
            CalcFormula = sum("Posted Whse. Shipment Line"."BET FN Amount LCY" where("No." = field("No.")));
            Caption = 'Total Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Amount (LCY).';
        }
        field(5079232; "BET FN Picking List Printed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pickinglist Printed';
            ToolTip = 'Specifies if the Pickinglist was printed.';
        }
        field(5079233; "BET FN First Print D Pickg Lt"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Printdate Pickinglist';
            ToolTip = 'Specifies the first printing date of the Pickinglist.';
        }
        field(5079234; "BET FN No Printed"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. Printed';
            ToolTip = 'Specifies the number of prints.';
        }
        field(5079236; "BET FN Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("BET FN Destination No"));
            ToolTip = 'Specifies the Ship-to Code.';
        }
        #region [receiving-address]
        field(5079280; "BET FN Receiving Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Receiving Location Code.';
        }
        field(5079281; "BET FN Receiving Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Name';
            ToolTip = 'Specifies the Receiving Name.';
        }
        field(5079282; "BET FN Receiving Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Name 2';
            ToolTip = 'Specifies the Receiving Name 2.';
        }
        field(5079283; "BET FN Receiving Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Address';
            ToolTip = 'Specifies the Receiving Address.';
        }
        field(5079284; "BET FN Receiving Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Address 2';
            ToolTip = 'Specifies the Receiving Address 2.';
        }
        field(5079285; "BET FN Receiving City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving City';
            ToolTip = 'Specifies the Receiving City.';
        }
        field(5079286; "BET FN Receiving Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Contact';
            ToolTip = 'Specifies the Receiving Contact.';
        }
        field(5079287; "BET FN Receiving Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Post Code';
            ToolTip = 'Specifies the Receiving Post Code.';
        }
        field(5079288; "BET FN Receiving County"; Text[30])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5,1,' + "BET FN Rec. Country/Region";
            Caption = 'Receiving County';
            ToolTip = 'Specifies the Receiving County.';
        }
        field(5079289; "BET FN Rec. Country/Region"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Receiving Country/Region Code.';
        }
        #endregion [receiving-address]    
        field(5079290; "BET FN In-house Collection"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'In-house Collection';
        }
        field(5079291; "BET FN Collected"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Collected';

            trigger OnValidate()
            begin
                if "BET FN Collected" then
                    "BET FN Collection Date" := Today()
                else
                    "BET FN Collection Date" := 0D;
            end;
        }
        field(5079292; "BET FN Collection Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Collection Date';
        }
        #region [prepayment]
        field(5079300; "BET FN Prepayment Necessary"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Necessary';
            ToolTip = 'Specifies if a prepayment is necessary.';
        }
        field(5079301; "BET FN Prepayment Invoice Pstd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Invoice Posted';
            ToolTip = 'Specifies if the prepayment invoice was posted.';
        }
        field(5079302; "BET FN Prepayment Cr Memo Pstd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment Cr. Memo Posted';
            ToolTip = 'Specifies if the the prepayment Credit Memo was posted.';
        }
        field(5079303; "BET FN Prepayment Invoice No"; Code[20])
        {

            CalcFormula = lookup("Sales Invoice Header"."No." where("BET FN Prepmt For Whse Shpt" = field("Whse. Shipment No.")));
            Caption = 'Prepayment Posted Invoice No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Prepayment Invoice No.';
        }
        field(5079304; "BET FN Prepayment Cr Memo No"; Code[20])
        {

            CalcFormula = lookup("Sales Cr.Memo Header"."No." where("BET FN Prepmt For Whse Shpt" = field("Whse. Shipment No.")));
            Caption = 'Prepayment Posted Cr. Memo No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Prepayment Cr. Memo No.';
        }
        field(5079305; "BET FN Advance Prepayments"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments';
            ToolTip = 'Specifies whether the prepayment has been made.';
        }
        field(5079306; "BET FN Advance Prepayments Frm"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments from';
            ToolTip = 'Specifies who made the prepayment.';
        }
        field(5079307; "BET FN Advance Prepayments At"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments at';
            ToolTip = 'Specifies when the prepayment has been made.';
        }
        #endregion [prepayment]
        field(5079389; "BET FN Collective Delivery"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Collective Delivery';
            ToolTip = 'Specifies if Collective Delivery is used.';
        }
        field(5079390; "BET FN Shipment Consoldt No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship. Consolidation No.';
            ToolTip = 'Specifies the Shipping Consolidation No.';
        }
        #region [shipping-agent-label]
        field(5232720; "BET FN Last Tracking ID"; Code[20])
        {
            ObsoleteTag = '23.3';
            ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
            ObsoleteState = Pending;
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID';
        }
        field(5232721; "BET FN Last Tracking ID No."; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID No.';
        }
        #endregion [shipping-agent-label]
        field(5407508; "BET FN Ship To Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name';
            ToolTip = 'Specifies the Ship-to Name.';
        }
        field(5407509; "BET FN Ship To Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name 2';
            ToolTip = 'Specifies the Ship-to Name 2.';
        }
        field(5407510; "BET FN Ship To Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address';
            ToolTip = 'Specifies the Ship-to Address.';
        }
        field(5407511; "BET FN Ship To Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address 2';
            ToolTip = 'Specifies the Ship-to Address 2.';
        }
        field(5407512; "BET FN Ship To City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to City';
            ToolTip = 'Specifies the Ship-to City.';
        }
        field(5407513; "BET FN Ship To Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Contact';
            ToolTip = 'Specifies the Ship-to Contact.';
        }
        field(5407514; "BET FN Ship To Posting Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Post Code';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Ship-to Post Code.';
        }
        field(5407515; "BET FN Ship To County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to County';
            ToolTip = 'Specifies the Ship-to County.';
        }
        field(5407516; "BET FN Ship To Cntry Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Ship-to Country/Region Code.';
        }
        field(5407517; "BET FN Per Order One Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
        }
        #region FN WHS Multipicking 2 Step
        field(5407523; "BET FN 2MP Whse Activ Doc"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Whse. Act. Doc.';
            TableRelation = "Warehouse Activity Header";
            ToolTip = 'Specifies the "2 Step Multip. Whse. Act. Doc.".';
        }
        field(5407524; "BET FN 2MP Pstd Whse Activ Doc"; Integer)
        {

            CalcFormula = count("Registered Whse. Activity Hdr." where("Whse. Activity No." = field("BET FN 2MP Whse Activ Doc")));
            Caption = '2 Step Multip. - No. of posted Whse. Act. Doc.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the "2 Step Multip. P. W. Act. Doc.".';
        }
        field(5407526; "BET FN 2MP Pick From Bin"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Pick From Bin';
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the "2 Step Multip. Pick From Bin".';
        }
        field(5407527; "BET FN 1MP Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '1 Step Multip. Doc. No.';
            ToolTip = 'Specifies the "1 Step Multip. Doc. No.".';
        }
        #endregion FN WHS Multipicking 2 Step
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
        key("BET FN Key5"; "BET FN Destination No", "BET FN Destination Type")
        {
        }
    }

    trigger OnBeforeDelete()
    var
        PostWhseDelete: Codeunit "BET FN Post Whse Delete";
    begin
        PostWhseDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
