/// <summary>
/// [cronus-table-extensions]
/// Modules: [edi] [intercompany]
/// </summary>
tableextension 5232705 "BET FN Sales Invoice Hdr Ext" extends "Sales Invoice Header"
{
    fields
    {
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document';
        }
        field(5079220; "BET FN To Print"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'To Print';
        }
        field(5079221; "BET FN Printed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Printed';
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        #region [distribution]
        field(5079241; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
        }
        field(5079242; "BET FN Attached To Blk Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Bock Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
        }
        #endregion [distribution]
        field(5079243; "BET FN Only One Shpt Allowd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only One Shipment allowed';
        }
        field(5079244; "BET FN Invoice Copies"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Copies';
        }
        field(5079245; "BET FN Transfer Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Customer';
        }
        field(5079246; "BET FN Transfer Cust Loc Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Cust. Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(5079255; "BET FN Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier Condition';
            TableRelation = "BET FN Supplier Condition".Code where(Type = const(Customer),
                                                             "Source No." = field("Sell-to Customer No."));
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079257; "BET FN Reducing Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Reducing Type';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
        }
        field(5079258; "BET FN Reduce 1 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Reduce %';
            DecimalPlaces = 1 : 2;
        }
        field(5079259; "BET FN Reduce 2 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Reduce %';
            DecimalPlaces = 1 : 2;
        }
        field(5079260; "BET FN Reduce 3 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Reduce %';
            DecimalPlaces = 1 : 2;
        }
        field(5079261; "BET FN Reduce 4 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Before Order Reduce %';
            DecimalPlaces = 1 : 2;
        }
        field(5079262; "BET FN Reduce 5 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'After Order Reduce %';
            DecimalPlaces = 1 : 2;
        }
        field(5079263; "BET FN Whole Reduce Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Whole Reduce %';
            DecimalPlaces = 1 : 5;
        }
        field(5079264; "BET FN Value Date Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Days';
            ObsoleteState = Pending;
            ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
            ObsoleteTag = '28.4';
        }
        field(5079265; "BET FN Value Date Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Date';
            ObsoleteState = Pending;
            ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
            ObsoleteTag = '28.4';
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        #region [commission]
        field(5079360; "BET FN No Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Commission';
            ToolTip = 'Specifies if the document has no commission.';
        }
        #endregion [commission]
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(5079362; "BET FN Option Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order';
        }
        field(5079363; "BET FN Option Order End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order End Date';
        }
        field(5079364; "BET FN Customer Type"; Enum "BET FN Customer Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
        }
        field(5079365; "BET FN Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            Editable = false;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
        }
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079369; "BET FN Item Line Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Line Discount %';
            DecimalPlaces = 1 : 3;
        }
        field(5079376; "BET FN Priority"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
        }
        field(5079447; "BET FN Substitute Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order';
        }
        field(5079448; "BET FN From Return Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order';
            TableRelation = "Sales Header"."No." where("Document Type" = const("Return Order"),
                                                        "No." = field("BET FN From Return Order No"));
        }
        field(5079449; "BET FN Last Modn User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079450; "BET FN Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079451; "BET FN Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 removal - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079490; "BET FN Payment Terms Desc"; Text[100])
        {
            CalcFormula = lookup("Payment Terms".Description where(Code = field("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Payment Terms Description.';
        }
        field(5079491; "BET FN Shipment Method Desc"; Text[100])
        {
            CalcFormula = lookup("Shipment Method".Description where(Code = field("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Shipment Method Description.';
        }
        field(5079492; "BET FN Payment Method Desc"; Text[100])
        {

            CalcFormula = lookup("Payment Method".Description where(Code = field("Payment Method Code")));
            Caption = 'Payment Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Payment Method Description.';
        }
        field(5079493; "BET FN Per Order One Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
        }
        #region [intercompany]
        field(5232600; "BET FN Intercompany Source Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Company';
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Src Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Subtype';
        }
        field(5232602; "BET FN Intercompany Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source No.';
        }
        #endregion [intercompany]
        #region [ic-drop-shipping]
        field(5232605; "BET FN Final Customer No."; Code[20])
        {
            Caption = 'Final Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(5232606; "BET FN ICDS Company Name"; Text[30])
        {
            Caption = 'IC Drop Shipping Company Name';
            DataClassification = CustomerContent;
            TableRelation = Company;
        }
        field(5232607; "BET FN ICDS Sales Doc. No."; Code[20])
        {
            Caption = 'IC Drop Shipping Sales Doc. No.';
            DataClassification = CustomerContent;
        }
        field(5232608; "BET FN IC Drop Shipping"; Boolean)
        {
            Caption = 'IC Drop Shipping';
            DataClassification = CustomerContent;
        }
        #endregion [ic-drop-shipping]
        field(5407680; "BET FN Prepmt For Whse Shpt"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Prepayment for Whse. Shipm.';
            Editable = false;
        }
        field(5407699; "BET FN Need Freight Cost Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Need Freight Cost Check';
            Editable = false;
        }
        field(5407700; "BET FN Freight Cost Checked"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost Checked';
        }
        field(5407701; "BET FN Freight Cost From Shop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost From Shop';
        }
        field(5407702; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(5407703; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(5407704; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        #region [component providing]
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {
            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        #endregion [component providing]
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
        field(5594100; "BET FN ReturnType"; Enum "BET FN Return Type")
        {
            Caption = 'Return Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the type of the return order.';
            AllowInCustomizations = AsReadOnly;
        }
    }

    keys
    {
        key("BET FN Key11"; "BET FN Component Prov Doc No")
        {
        }
        key("BET FN Key12"; "Due Date")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#43240 Pending removal - duplicate key. use Key11; "Due Date" in baseapp (will be removed on 28.0)';
            ObsoleteTag = '27.1';
        }
        key("BET FN Key13"; "BET FN Prepmt For Whse Shpt")
        {
        }
    }
}
