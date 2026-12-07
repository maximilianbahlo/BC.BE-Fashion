/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232562 "BET FN Return Shipment Ln Ext" extends "Return Shipment Line"
{
    // [intercompany]
    // 
    //                    in Fkt. InsertInvLineFromRetShptLine Änderungen vorgenommen
    //                    Rücklieferbelege holen anstatt Rücklieferzeilen holen --> Kennzeichen "vollständig fakturiert" als Filterbare Spalte analog Lieferzeilen holen --> analog auf der EK-Lieferzeile in der EK-REchnung --> Lieferzeilen holen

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
            ToolTip = 'Specifies the Colour Description.';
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
        field(5079225; "BET FN Warehouse Receipt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            ToolTip = 'Warehouse receipt number associated with this return shipment line.';
            Editable = false;
        }
        field(5079227; "BET FN Advertised Quantity"; Decimal)
        {

            CalcFormula = sum("Warehouse Receipt Line"."Qty. to Receive" where("Source Type" = const(39),
                                                                                "Source Subtype" = const("1"),
                                                                                "Source No." = field("Document No."),
                                                                                "Source Document" = const("Purchase Order"),
                                                                                "Source Line No." = field("Line No.")));
            Caption = 'Advertised Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079228; "BET FN Quantity To Overship"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to overship';
            DecimalPlaces = 0 : 3;
            Editable = false;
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
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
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
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price';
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
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ',Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
            ObsoleteState = Removed;
            ObsoleteReason = '#27081 Removed - field will be removed in the future.';
            ObsoleteTag = '22.4';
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
            ToolTip = 'Specifies the due date of the return shipment line.';
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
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
            ToolTip = 'Specifies the No. 2.';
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
        field(5079441; "BET FN Quantity In Cr Memo"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Cr. Memo';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                "BET FN Complete In Cr Memo" := "BET FN Quantity In Cr Memo" = Quantity;
            end;
        }
        field(5079442; "BET FN Complete In Cr Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Complete in Complete in Cr. Memo';
        }
        field(5079480; "BET FN Currency Code Normal"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code Normal';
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
        field(5232606; "BET FN Posted Sales Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. No.';
            Editable = false;
        }
        field(5232607; "BET FN Posted Sales Doc Ln No"; Integer)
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
    }

    keys
    {
        // Fashion Keys:  No.,Type
        // Fashion Key:
        // key(Key6; "No.", Type)
        // {
        //     MaintainSIFTIndex = false;
        // }        
    }
}
