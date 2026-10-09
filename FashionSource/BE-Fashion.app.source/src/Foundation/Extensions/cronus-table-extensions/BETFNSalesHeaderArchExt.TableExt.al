/// <summary>
/// [cronus-table-extensions]
/// Modules: [edi] [intercompany]
/// </summary>
tableextension 5232698 "BET FN Sales Header Arch Ext" extends "Sales Header Archive"
{
    fields
    {
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
        }
        field(5079201; "BET FN Last Archived Version"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Last archieved version';
            InitValue = true;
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
            Caption = 'Attached to Block Order No.';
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
        field(5079257; "BET FN Discount Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Type';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
        }
        field(5079258; "BET FN Discount 1 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Discount %';
            DecimalPlaces = 1 : 2;
        }
        field(5079259; "BET FN Discount 2 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Discount %';
            DecimalPlaces = 1 : 2;
        }
        field(5079260; "BET FN Discount 3 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Discount %';
            DecimalPlaces = 1 : 2;
        }
        field(5079261; "BET FN Discount 4 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Discount %';
            DecimalPlaces = 1 : 2;
        }
        field(5079262; "BET FN Discount 5 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Discount %';
            DecimalPlaces = 1 : 2;
        }
        field(5079263; "BET FN Whole Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Whole Discount %';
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
        #region [receiving-address]
        field(5079280; "BET FN Receiving Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Receiving Location Code';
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
            TableRelation = if ("BET FN Rec. Country/Region" = const('')) "Post Code".City
            else
            if ("BET FN Rec. Country/Region" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("BET FN Rec. Country/Region"));

            ValidateTableRelation = false;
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
            TableRelation = if ("BET FN Rec. Country/Region" = const('')) "Post Code"
            else
            if ("BET FN Rec. Country/Region" = filter(<> '')) "Post Code" where("Country/Region Code" = field("BET FN Rec. Country/Region"));

            ValidateTableRelation = false;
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
            ToolTip = 'Specifies the Receiving Country/Region.';
        }
        #endregion [receiving-address]
        field(5079290; "BET FN Sales Channel Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Channel';
            TableRelation = "BET FN Sales Channel";
            ToolTip = 'Specifies the Sales Channel Code.';
        }
        field(5079360; "BET FN Created From Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from Commission';
        }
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
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079450; "BET FN Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079451; "BET FN Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079452; "BET FN Deleted Manually"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deleted manually';
            ToolTip = 'Specifies if the document was manually deleted.';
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
        field(5232603; "BET FN Intercompany Transac No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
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
        #region [return-registration]
        field(5407710; "BET FN Return Type"; Option)
        {
            Caption = 'Return Type';
            DataClassification = CustomerContent;
            OptionMembers = Return,Complaint;
            OptionCaption = 'Return,Complaint';
            ObsoleteState = Pending;
            ObsoleteReason = '#38662 Pending - Replaced by enum: use "BET FN ReturnType" instead';
            ObsoleteTag = '26.3';
        }
        field(5407711; "BET FN Return Registered"; Boolean)
        {
            Caption = 'Registered';
            DataClassification = CustomerContent;
        }
        field(5407712; "BET FN Return Refused"; Boolean)
        {
            Caption = 'Return refused';
            DataClassification = CustomerContent;
        }
        field(5407713; "BET FN Retrieval Arranged"; Boolean)
        {
            Caption = 'Retrieval arranged';
            DataClassification = CustomerContent;
        }
        #endregion [return-registration]
        #region FN KBS
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {
            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        #endregion FN KBS

        field(5594100; "BET FN ReturnType"; Enum "BET FN Return Type")
        {
            Caption = 'Return Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the type of the return order.';
            AllowInCustomizations = AsReadOnly;
        }
    }
}
