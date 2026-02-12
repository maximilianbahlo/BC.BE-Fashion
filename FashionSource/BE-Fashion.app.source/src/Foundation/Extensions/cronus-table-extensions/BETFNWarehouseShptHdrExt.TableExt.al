/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232682 "BET FN Warehouse Shpt Hdr Ext" extends "Warehouse Shipment Header"
{
    fields
    {
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
            Editable = false;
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
            ToolTip = 'Specifies the Source No..';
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
        field(5079202; "BET FN Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            Editable = false;
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(5079219; "BET FN Total Quantity Outstd"; Decimal)
        {
            CalcFormula = sum("Warehouse Shipment Line"."Qty. Outstanding" where("No." = field("No.")));
            Caption = 'Total Quantity Outstanding';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity Outstanding.';
        }
        field(5079222; "BET FN Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Shipment Line".Quantity where("No." = field("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity.';
        }
        field(5079223; "BET FN Total Quantity To Ship"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Warehouse Shipment Line"."Qty. to Ship" where("No." = field("No.")));
            Caption = 'Total Qty. To Ship';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the total quantity that will be shipped.';
        }
        field(5079224; "BET FN Total Quantity Shipped"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Warehouse Shipment Line"."Qty. Shipped" where("No." = field("No.")));
            Caption = 'Total Qty. Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the total quantity that is shipped.';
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
            CalcFormula = sum("Warehouse Shipment Line"."BET FN Amount" where("No." = field("No.")));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Amount.';
        }
        field(5079229; "BET FN Total Amount LCY"; Decimal)
        {
            CalcFormula = sum("Warehouse Shipment Line"."BET FN Amount LCY" where("No." = field("No.")));
            Caption = 'Total Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Amount (LCY).';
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
        field(5079235; "BET FN Comment Customer"; Boolean)
        {
            CalcFormula = exist("Comment Line" where("Table Name" = const(Customer),
                                                      "No." = field("BET FN Destination No")));
            Caption = 'Comment Customer';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Comment Customer.';
        }
        field(5079236; "BET FN Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("BET FN Destination No"));
            ToolTip = 'Specifies the Ship-to Code.';
        }
        field(5079237; "BET FN Credit Limit Excdg Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Credit Limit Exceeding %';
            Editable = false;
            ToolTip = 'Specifies the Credit Limit Exceeding %.';
        }
        field(5079238; "BET FN Due Balance"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Balance';
            Editable = false;
            ToolTip = 'Specifies "Due Balance".';
        }
        field(5079239; "BET FN Blocked"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked';
            Editable = true;
            ToolTip = 'Specifies if the warehouse shipment is blocked.';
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
            Caption = 'Receiving County';
            ToolTip = 'Specifies the Receiving County.';
        }
        field(5079289; "BET FN Rec. Country/Region"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Receiving Country/Region.';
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
            CalcFormula = lookup("Sales Invoice Header"."No." where("BET FN Prepmt For Whse Shpt" = field("No.")));
            Caption = 'Prepayment Posted Invoice No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Prepayment Invoice No.';
        }
        field(5079304; "BET FN Prepayment Cr Memo No"; Code[20])
        {
            CalcFormula = lookup("Sales Cr.Memo Header"."No." where("BET FN Prepmt For Whse Shpt" = field("No.")));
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
            trigger OnValidate()
            var
                PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
                ConfirmManagement: Codeunit "Confirm Management";
                CancelledByUserErr: Label 'Canceled by User.';
                UnpaidPrepaymentInvoicesQst: Label 'There are unpaid prepayment invoices that are related to the Whse. Shipment %1.\Still Continue?', Comment = '%1';
                IsHandled: Boolean;
            begin
                BETFNOnBeforeCheckTestfield(Rec, xRec, CurrFieldNo, IsHandled);
                if not IsHandled then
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
            ToolTip = 'Specifies who made the prepayment.';
        }
        field(5079307; "BET FN Advance Prepayments At"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Advance Prepayments at';
            ToolTip = 'Specifies when the prepayment has been made.';
        }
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
        field(5232650; "BET FN Zone For Picking"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone for Picking';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"),
                                             "BET FN Picking Zone" = const(true));
            ToolTip = 'Specifies the Zone for Picking.';
            trigger OnValidate()
            var
                WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
            begin
                // Fashion WHS...
                WhseShpmtHeaderFunctions_LC.UpdateWhsShptLines_FN(Rec, FieldNo("BET FN Zone For Picking"));
            end;
        }
        #region [shipping-agent-label]
        field(5232720; "BET FN Last Tracking ID"; Code[20])
        {
            ObsoleteTag = '23.3';
            ObsoleteReason = '#32217 Removed - field too short for most tracking numbers';
            ObsoleteState = Removed;
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID';
        }
        field(5232721; "BET FN Last Tracking ID No."; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Tracking ID No.';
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
            ToolTip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
        }
        field(5407518; "BET FN MDE Sorting Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'MDE Sorting Sequence';
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407521; "BET FN Scan Complete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Scan Complete';
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407523; "BET FN 2MP Whse Activ Doc"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Whse. Act. Doc.';
            TableRelation = "Warehouse Activity Header"."No." where(Type = const(Movement));
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407526; "BET FN 2MP Pick From Bin"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multip. Pick From Bin';
            TableRelation = Bin.Code where("Location Code" = field("Location Code"));
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Removed - field will be removed in future.';
            ObsoleteTag = '23.0';
        }
        field(5407527; "BET FN 1MP Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '1 Step Multip. Doc. No.';
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Removed - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407528; "BET FN Customer Block Rsn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            TableRelation = "BET FN Customer Block Reason";
            ToolTip = 'Specifies the Customer Block Reason Code.';
        }
        field(5407529; "BET FN Customer Block Rsn Desc"; Text[50])
        {
            CalcFormula = lookup("BET FN Customer Block Reason".Description where(Code = field("BET FN Customer Block Rsn Code")));
            Caption = 'Customer Block Reason Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Customer Block Reason Description.';
        }
        #region [pmde]
        field(5407530; "BET FN Picking Type"; Option)
        {
            Caption = 'Picking Type';
            DataClassification = CustomerContent;
            OptionCaption = 'Single Order,Multi Order,One Item Order';
            OptionMembers = "Single Order","Multi Order","One Item Order";
            ToolTip = 'Specifies the Picking Type.';
        }
        #endregion [pmde]
        #region [shadow-stock]
        field(5594090; "BET FN Shadow Loc Customer"; Boolean)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#40139 - field will be removed in future (29.1).';
            ObsoleteTag = '27.1';
            Caption = 'Shadow Location Customer';
            DataClassification = CustomerContent;
        }
        field(5594091; "BET FN Shadow Location Code"; Code[10])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#40139 - field will be removed in future (29.1).';
            ObsoleteTag = '27.1';
            Caption = 'Shadow Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location where("BET FN Shadow Location" = const(true),
                                           "Use As In-Transit" = const(false));
        }
        field(5594092; "BET FN Shadow Location Desc"; Text[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#40139 - field will be removed in future (29.1).';
            ObsoleteTag = '27.1';
            CalcFormula = lookup(Location."BET FN Description" where(Code = field("BET FN Shadow Location Code")));
            Caption = 'Shadow Location Description';
            FieldClass = FlowField;
            Editable = false;
        }
        #endregion [shadow-stock]
    }

    keys
    {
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
    }
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeCheckTestfield(var Rec: Record "Warehouse Shipment Header"; xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}
