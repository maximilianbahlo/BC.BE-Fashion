/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232709 "BET FN Sales Shipment Line Ext" extends "Sales Shipment Line"
{

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Enum "BET FN Identification Nos Type" (field 5079206) for extensibility.';
            ObsoleteTag = '27.0';
        }
        field(5079206; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            AllowInCustomizations = AsReadWrite;

            trigger OnValidate()
            begin
#pragma warning disable AL0432
                "BET FN Identification Nos Type" := "BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(5079214; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN Colour";
            ToolTip = 'Specifies the Colour.';
        }
        field(5079217; "BET FN Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("No."));
        }
        field(5079218; "BET FN Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 0;
        }
        field(5079219; "BET FN Lot Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Editable = false;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = if (Type = const(Item),
                                "No." = filter(<> '')) "BET FN EAN".Code where("Item No." = field("No."))
            else
            if (Type = const(Item),
                                         "No." = filter(= '')) "BET FN EAN".Code;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the value of the EAN Code field.';
            ObsoleteState = Removed;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = if (Type = const(Item), "No." = filter(<> '')) "Item Reference"."Reference No." where("Item No." = field("No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"))
            else if (Type = const(Item), "No." = filter(= '')) "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the value of the GTIN Code field.';
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Label Price';
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimension 10".Code;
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
            ObsoleteState = Removed;
            ObsoleteReason = '#27081 Removed - field will be removed in the future.';
            ObsoleteTag = '22.4';
        }
        #region [commission]
        field(5079367; "BET FN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
#pragma warning disable AL0432
            TableRelation = "BET FN Commission";
#pragma warning restore AL0432
            ObsoleteState = Pending;
            ObsoleteReason = '#36047. Replaced by BETFN Commission Code (ID 5595063) in BE-terna Fashion Commission (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5079368; "BET FN No Of Commission Lines"; Integer)
        {

            BlankZero = true;
#pragma warning disable AL0432
            CalcFormula = count("BET FN Posted Document Comm Ln" where(Type = const(Sale),
                                                                     "Posted Document No." = field("Document No."),
                                                                     "Posted Document Line No." = field("Line No.")));
#pragma warning restore AL0432
            Caption = 'No. of Commission Lines';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#36047. Replaced by BETFN No. of Commission Lines (ID 5595064) in BE-terna Fashion Commission (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        #endregion [commission]
        field(5079376; "BET FN Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Date';
        }
        field(5079377; "BET FN Canceled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
        }
        field(5079378; "BET FN Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Date';
            Editable = false;
        }
        field(5079379; "BET FN Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            Editable = false;
        }
        field(5079380; "BET FN Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
        }
        field(5079381; "BET FN Quantity To Package"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specified the quantity that was shipped and has not been returned yet.';
        }
        field(5079382; "BET FN Quantity To Pkg Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        #region [distribution]
        field(5079385; "BET FN Block Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order Quantity';
        }
        field(5079386; "BET FN Attached To Blk Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order No.';
            TableRelation = "Sales Line"."Document No." where("Document Type" = const(Order));
        }
        field(5079387; "BET FN Attached To Blk Ord Ln"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order Line';
            TableRelation = "Sales Line"."Line No." where("Document Type" = const(Order),
                                                           "Document No." = field("Blanket Order No."));
        }
        #endregion [distribution]
        field(5079388; "BET FN Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
        }
        field(5079389; "BET FN Canceled Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Canceled Amount (LCY)';
            Editable = false;
        }
        field(5079390; "BET FN Substitute Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order),
                                                        "No." = field("BET FN Substitute Order No"));
        }
        field(5079391; "BET FN Substitute Order Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order Line No.';
        }
        field(5079392; "BET FN From Return Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order No.';
            TableRelation = "Sales Header" where("Document Type" = const("Return Order"),
                                                  "No." = field("BET FN From Return Order No"));
        }
        field(5079393; "BET FN From Return Order Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order Line No.';
        }
        field(5079394; "BET FN Last Modn User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079395; "BET FN Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079396; "BET FN Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079401; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079402; "BET FN Comment"; Boolean)
        {

            CalcFormula = exist("Sales Comment Line" where("Document Type" = const(Shipment),
                                                            "No." = field("Document No."),
                                                            "Document Line No." = field("Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079403; "BET FN Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
        }
        field(5079404; "BET FN Status"; Enum "Sales Document Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
        }
        field(5079405; "BET FN Priority"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
        }
        field(5079406; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
        }
        field(5079407; "BET FN Suggested Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
        }
        field(5079408; "BET FN Invoice Disc Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Inv. Discount Amount (LCY)';
            Editable = false;
        }
        field(5079409; "BET FN Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Sell-to Customer No."));
        }
        field(5079410; "BET FN Ship To Cntry Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(5079411; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            ToolTip = 'Specifies the No. 2.';
        }
        field(5079412; "BET FN Warehouse Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Shipment No.';
        }
        field(5079413; "BET FN Discount Amount Gs LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Gross (LCY)';
        }
        field(5079414; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price (L.';
        }
        field(5079415; "BET FN Posted Whse Shpt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. No.';
            ToolTip = 'Specifies the Posted Warehouse Shipment number.';
        }
        field(5079416; "BET FN Posted Whse Shpt Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. Line No.';
        }
        field(5079417; "BET FN Return Reason Desc"; Text[100])
        {
            CalcFormula = lookup("Return Reason".Description where(Code = field("Return Reason Code")));
            Caption = 'Return Reason Description';

            Editable = false;
            FieldClass = FlowField;
        }
        field(5079419; "BET FN Post Whse Shpt FrtCstLn"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse.Ship.FreigtCost Line No.';
        }
        field(5079441; "BET FN Quantity In Invoice"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;


            trigger OnValidate()
            begin
                "BET FN Complete In Invoice" := "BET FN Quantity In Invoice" = Quantity;
            end;
        }
        field(5079442; "BET FN Complete In Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Complete in Invoice';

        }
        field(5079480; "BET FN Currency Code Normal"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code Normal';

        }
        field(5079481; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';

            Editable = false;
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(5079482; "BET FN Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
            Editable = false;
            ToolTip = 'Specifies the Amount.';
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
        field(5232603; "BET FN Intercompany Src Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Line No.';
            Editable = false;
        }
        #endregion [intercompany]
        #region [ic-drop-shipping]
        field(5232605; "BET FN ICDS Company Name"; Text[30])
        {
            Caption = 'IC Drop Shipping Company Name';
            DataClassification = CustomerContent;
            TableRelation = Company;
        }
        field(5232606; "BET FN ICDS Sales Doc. No."; Code[20])
        {
            Caption = 'IC Drop Shipping Sales Doc. No.';
            DataClassification = CustomerContent;
        }
        field(5232607; "BET FN ICDS Sales Doc. L. No."; Integer)
        {
            Caption = 'IC Drop Shipping Sales Doc. Line No.';
            DataClassification = CustomerContent;
        }
        field(5232608; "BET FN Purch. Return O. No."; Code[20])
        {
            Caption = 'Purchase Return Order No.';
            DataClassification = CustomerContent;
        }
        field(5232609; "BET FN Purch. Return O. L. No."; Integer)
        {
            Caption = 'Purchase Return Order Line No.';
            DataClassification = CustomerContent;
        }
        #endregion [ic-drop-shipping]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        #endregion [consignment]
        field(5407701; "BET FN Source Type"; Integer)
        {
            Caption = 'Source Type';
            DataClassification = CustomerContent;
        }
        field(5407702; "BET FN Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
        }
        field(5407703; "BET FN Source No"; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = CustomerContent;
        }
        field(5407704; "BET FN Source Line No"; Integer)
        {
            Caption = 'Source Line No.';
            DataClassification = CustomerContent;
        }
        #region FN KBS
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {
            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        field(5407833; "BET FN Component Prov Line No"; Integer)
        {
            Caption = 'Purch. Comp. Document Line No.';
            DataClassification = CustomerContent;
        }
        #endregion FN KBS
    }

    keys
    {

        key("BET FN Key7"; "BET FN Colour", "BET FN Size Run", "BET FN Size")
        {
        }
        key("BET FN Key8"; "No.", "Variant Code", "Posting Date")
        {
        }

        key("BET FN Key9"; "Bill-to Customer No.", Type, "No.", "Variant Code")
        {
        }
        key("BET FN Key10"; "Bill-to Customer No.", "Sell-to Customer No.", "Document No.", "Line No.", "Qty. Shipped Not Invoiced", "Authorized for Credit Card")
        {
        }
        key("BET FN Key11"; "BET FN Complete In Invoice")
        {

        }
        key("BET FN Key12"; "Document No.", Type, Quantity, "Qty. Shipped Not Invoiced")
        {
        }
    }
}
