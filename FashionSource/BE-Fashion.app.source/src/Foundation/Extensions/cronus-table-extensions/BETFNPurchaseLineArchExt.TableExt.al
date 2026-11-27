/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232572 "BET FN Purchase Line Arch Ext" extends "Purchase Line Archive"
{
    // 
    // [intercompany],KBS,[consignment],[commission]
    // 

    fields
    {
        field(5079201; "BET FN Last Archived Version"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Last archieved version';
            InitValue = true;
        }
        field(5079202; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Editable = false;
        }
        field(5079203; "BET FN Original Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Original Quantity';
            ToolTip = 'Specifies the Original Quantity ordered on the purchase line.';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum (field 5079206). Use the new Enum field for extensibility.';
            ObsoleteTag = '27.0';

            trigger OnValidate()
            var
                IdentNosTypeEnum: Enum "BET FN Identification Nos Type";
            begin
#pragma warning disable AL0432
                IdentNosTypeEnum := Enum::"BET FN Identification Nos Type".FromInteger("BET FN Identification Nos Type");
#pragma warning restore AL0432
                "BET FN Ident Nos Type Enum" := IdentNosTypeEnum;
            end;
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
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 3;
            MinValue = 1;
        }
        field(5079219; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = true;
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
            ObsoleteState = Removed;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079222; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = if (Type = const(Item), "No." = filter(<> '')) "Item Reference"."Reference No." where("Item No." = field("No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"))
            else if (Type = const(Item), "No." = filter(= '')) "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
        }
        field(5079221; "BET FN Lot Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Editable = false;
        }
        field(5079228; "BET FN Quantity To Overship"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to overship';
            DecimalPlaces = 0 : 3;
            ObsoleteState = Removed;
            ObsoleteReason = '#30848 Removed - field will be replaced with field Over-Receipt Quantity.';
            ObsoleteTag = '23.5';
        }
        field(5079229; "BET FN Quantity Overshipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. overshipped';
            DecimalPlaces = 0 : 3;
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#30848 Removed - field will be replaced with field Over-Receipt Quantity.';
            ObsoleteTag = '23.5';
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079231; "BET FN Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            TableRelation = "BET FN Sales Zone";
        }
        field(5079232; "BET FN Attached To Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079257; "BET FN Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
            ObsoleteState = Pending;
            ObsoleteTag = '28.4';
            ObsoleteReason = 'Replaced by field 5079258 "BET FN SeasonType" of type Enum "BET FN Season Type".';

            trigger OnValidate()
            begin
                case "BET FN Season Type" of
                    "BET FN Season Type"::"Complete Year":
                        "BET FN SeasonType" := "BET FN SeasonType"::"All Year";
                    "BET FN Season Type"::Summer:
                        "BET FN SeasonType" := "BET FN SeasonType"::Summer;
                    "BET FN Season Type"::Winter:
                        "BET FN SeasonType" := "BET FN SeasonType"::Winter;
                end;
            end;
        }
        field(5079258; "BET FN SeasonType"; Enum "BET FN Season Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            ToolTip = 'Specifies the Season Type.';
            AllowInCustomizations = AsReadOnly;

            trigger OnValidate()
            begin
#pragma warning disable AL0432
                case "BET FN SeasonType" of
                    "BET FN SeasonType"::"All Year":
                        "BET FN Season Type" := "BET FN Season Type"::"Complete Year";
                    "BET FN SeasonType"::Summer:
                        "BET FN Season Type" := "BET FN Season Type"::Summer;
                    "BET FN SeasonType"::Winter:
                        "BET FN Season Type" := "BET FN Season Type"::Winter;
                end;
#pragma warning restore AL0432
            end;
        }
        field(5079260; "BET FN Cancel Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Posting';
        }
        field(5079261; "BET FN Canceled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
        }
        field(5079262; "BET FN Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Date';
            Editable = false;
        }
        field(5079263; "BET FN Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(5079264; "BET FN Cancel User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel User';
            Editable = false;
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(5079267; "BET FN Vendor Order No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Order No.';
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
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
        field(5079282; "BET FN Campaign No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign No.';
            TableRelation = Campaign;
        }
        field(5079305; "BET FN Assigned Order Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order Line No.';
        }
        field(5079306; "BET FN Attached To Item Line"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Item';
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price (LCY)';
        }
        field(5079311; "BET FN Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Type';
            TableRelation = "BET FN Label Type";
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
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
        #region [commission]
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(5079362; "BET FN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
#pragma warning disable AL0432
            TableRelation = "BET FN Commission";
#pragma warning restore AL0432
            ObsoleteState = Pending;
            ObsoleteReason = 'Moved to Commission extension. Replaced by field 5595063 "BETFN Commission Code" in tableextension 5595131 "Purch Line Archive Commission" (app BE-terna Fashion Commission) (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5079363; "BET FN No Of Commission Lines"; Integer)
        {

            BlankZero = true;
#pragma warning disable AL0432
            CalcFormula = count("BET FN Document Comm Ln Arch" where(Type = const(Purchase),
                                                                     "Document Type" = field("Document Type"),
                                                                     "Document No." = field("Document No."),
                                                                     "Document Line No." = field("Line No."),
                                                                     "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                                                                     "Version No." = field("Version No.")));
#pragma warning restore AL0432
            Caption = 'No. of Commission Lines';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = 'Moved to Commission extension. Replaced by field 5595064 "BETFN No. of Commission Lines" in tableextension 5595131 "Purch Line Archive Commission" (app BE-terna Fashion Commission) (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        #endregion [commission]
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "BET FN Order Proposal No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Editable = false;
        }
        field(5079368; "BET FN No Of Order"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Order';
            Editable = false;
        }
        field(5079370; "BET FN Net Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount';
            Editable = false;
        }
        field(5079371; "BET FN Net Outstanding Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            Editable = false;
        }
        field(5079372; "BET FN Gross Sales Profit Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 1 : 1;
            Editable = false;
        }
        field(5079373; "BET FN Outstd Gs Sales Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Gross Sales Amount';
        }
        field(5079374; "BET FN Outstd Gs Sales Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outst. Gross Sales Amt. (LCY)';
        }
        field(5079379; "BET FN Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079380; "BET FN Purchase Matrix"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Matrix';
        }
        field(5079381; "BET FN Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079383; "BET FN Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
        }
        field(5079384; "BET FN Canceled Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Canceled Amount (LCY)';
            Editable = false;
        }
        field(5079386; "BET FN Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
        }
        field(5079387; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
        }
        field(5079388; "BET FN Created From Advc Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice Line No.';
        }
        field(5079389; "BET FN Created From Advice No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice No.';
        }
        field(5079390; "BET FN Sales Order No Ord Prop"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No. Order Proposal';
            Editable = false;
            TableRelation = if ("Drop Shipment" = const(true)) "Sales Header"."No." where("Document Type" = const(Order));
        }
        field(5079391; "BET FN Sales Ord LnNo OrdPrpsl"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Line No. Order Proposal';
            Editable = false;
            TableRelation = if ("Drop Shipment" = const(true)) "Sales Line"."Line No." where("Document Type" = const(Order),
                                                                                            "Document No." = field("Sales Order No."));
        }
        field(5079393; "BET FN Posted Whse Rcpt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt No.';
            Enabled = false;
        }
        field(5079394; "BET FN Posted Whse Rcpt Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt Line No.';
            Enabled = false;
        }
        field(5079395; "BET FN Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Editable = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" where("Vendor No." = field("Buy-from Vendor No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5079396; "BET FN Vendor Colour Desc"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
        }
        #region [intercompany]
        field(5232600; "BET FN Intercompany Dest Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Dest Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
        }
        field(5232602; "BET FN Intercompany Dest No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
        }
        field(5232603; "BET FN Intercompany Dest Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Line No.';
            Editable = false;
        }
        field(5232604; "BET FN Posted Sales Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. No.';
            Editable = false;
        }
        field(5232605; "BET FN Posted Sales Doc Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. Line No.';
            Editable = false;
        }
        #endregion [intercompany]
        #region [ic-drop-shipping]
        field(5232609; "BET FN Sales Return O. No."; Code[20])
        {
            Caption = 'Sales Return Order No.';
            DataClassification = CustomerContent;
        }
        field(5232610; "BET FN Sales Return O. L. No."; Integer)
        {
            Caption = 'Sales Return Order Line No.';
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
        field(5407705; "BET FN Source Entry No"; Integer)
        {
            Caption = 'Source Entry No.';
            DataClassification = CustomerContent;
        }
        #region FN KBS
        field(5407830; "BET FN Component Providing D"; Date)
        {
            Caption = 'Component Providing Date';
            DataClassification = CustomerContent;
        }
        field(5407831; "BET FN Component Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Component Price (LCY)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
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
        field(5407835; "BET FN Quantity Canceled"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Canceled';
            Editable = false;
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how many units of the item on the line have been canceled.';
        }
        field(5407836; "BET FN Canceled Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = Rec."Currency Code";
            AutoFormatType = 1;
            Caption = 'Canceled Amount';
            Editable = false;
            ToolTip = 'Specifies the value of the Canceled Amount field.';
        }
    }

    keys
    {
        // Fashion Keys:
        // key(Key6; "Last archieved version")
        // {
        // }
        // key(Key7; "No.", Type)
        // {
        //     MaintainSIFTIndex = false;
        // }
        // Fashion Keys:  Last archieved version
        //                No.,Type
        key("BET FN Key1"; "BET FN Last Archived Version")
        {
        }
    }
}
