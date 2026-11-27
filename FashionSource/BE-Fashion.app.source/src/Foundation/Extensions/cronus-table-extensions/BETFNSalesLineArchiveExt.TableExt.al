/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232700 "BET FN Sales Line Archive Ext" extends "Sales Line Archive"
{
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
            ToolTip = 'Specifies the Original Quantity ordered on the sales line.';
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
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price (LCY)';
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
        #endregion [commission]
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
            CalcFormula = count("BET FN Document Comm Ln Arch" where(Type = const(Sale),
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
        field(5079397; "BET FN Price From Sales Inv No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. No.';
            Editable = false;
            TableRelation = "Sales Invoice Header";
        }
        field(5079398; "BET FN Pr Frm Sales Inv Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. Line No.';
            Editable = false;
            TableRelation = "Sales Invoice Line"."Line No." where("Document No." = field("BET FN Price From Sales Inv No"));
        }
        field(5079399; "BET FN Net Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount';
            Editable = false;
        }
        field(5079400; "BET FN Net Outstanding Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            Editable = false;
        }
        field(5079401; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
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
        #region [distribution]
        field(5079406; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
        }
        #endregion [distribution]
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
            Enabled = false;
        }
        field(5079416; "BET FN Posted Whse Shpt Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. Line No.';
            Enabled = false;
        }
        field(5079417; "BET FN Return Reason Desc"; Text[100])
        {

            CalcFormula = lookup("Return Reason".Description where(Code = field("Return Reason Code")));
            Caption = 'Return Reason Description';
            Editable = false;
            FieldClass = FlowField;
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
        #region [return-registration]
        field(5407710; "BET FN Registered Quantity"; Decimal)
        {
            Caption = 'Registered Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        #endregion [return-registration]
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
        key("BET FN Key7"; "BET FN Last Archived Version", "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Order Date", "BET FN Division", "BET FN Order Type Fix", "BET FN Agent No", "BET FN Cancel Date", "BET FN Canceled")
        {
            IncludedFields = "BET FN Amount LCY", "BET FN Canceled Amount LCY", "BET FN Canceled Quantity";
        }
        key("BET FN Key8"; "Sell-to Customer No.", "Document Type", Type, "Item Category Code", "Location Code", "No.", "Variant Code")
        {
            IncludedFields = Quantity, "Line Amount";
        }

    }
}