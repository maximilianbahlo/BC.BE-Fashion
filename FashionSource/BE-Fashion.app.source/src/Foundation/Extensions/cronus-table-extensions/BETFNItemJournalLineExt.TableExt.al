/// <summary>
/// [cronus-table-extensions]
/// Modules: [sales-bonus] [intercompany] [consignment]
/// </summary>
tableextension 5079201 "BET FN Item Journal Line Ext" extends "Item Journal Line"
{
    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum (field 5079206). Use the new Enum field for extensibility.';
            ObsoleteTag = '27.0';

            trigger OnValidate()
            var
                IdentNosTypeEnum: Enum "BET FN Identification Nos Type";
            begin
                // Sync old Option field to new Enum field for backward compatibility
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
            ToolTip = 'Specifies the Ident Numbers Type.';
            AllowInCustomizations = AsReadWrite;

            trigger OnValidate()
            begin
                // Sync new Enum field back to old Option field for backward compatibility
#pragma warning disable AL0432
                "BET FN Identification Nos Type" := "BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "BET FN Size Run" <> '' then
                    if "BET FN Ident Nos Type Enum" = "BET FN Ident Nos Type Enum"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);
                ItemJournalLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "BET FN Size" <> '' then
                    if "BET FN Ident Nos Type Enum" = "BET FN Ident Nos Type Enum"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);
                ItemJournalLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                ItemJournalLineFunctions_LC.UpdateColour_FN(Rec);
                ItemJournalLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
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
            TableRelation = if ("Item No." = filter(<> '')) "BET FN EAN".Code where("Item No." = field("Item No."));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';

            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
                ControlNo_L: Code[1];
                LengthMustBeErr: Label 'Length must be 13.';
                WrongEANErr: Label 'Wrong EAN.';
            begin
                if "BET FN EAN Code" <> '' then begin
                    if StrLen("BET FN EAN Code") <> 13 then
                        Error(LengthMustBeErr);
                    ControlNo_L := CopyStr("BET FN EAN Code", 13, 1);
                    if ControlNo_L <> Format(StrCheckSum(CopyStr("BET FN EAN Code", 1, 12), '131313131313')) then
                        Error(WrongEANErr);
#pragma warning disable AL0432                        
                    ItemJournalLineFunctions_LC.GetEANValues_FN("BET FN EAN Code", Rec);
#pragma warning restore AL0432                    
                    if "Entry Type" = "Entry Type"::Transfer then
                        "Unit Amount" := 0;
                end;
            end;
        }
        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = if ("Item No." = filter(<> '')) "Item Reference"."Reference No." where("Item No." = field("Item No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';

            trigger OnValidate()
            var
                BETFNItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
                ControlNo: Code[1];
                LengthMustBeErr: Label 'Length must be 13.';
                WrongGTINErr: Label 'Wrong GTIN.';
            begin
                if Rec."BET FN GTIN Code" <> '' then begin
                    if StrLen(Rec."BET FN GTIN Code") <> 13 then
                        Error(LengthMustBeErr);

                    ControlNo := CopyStr(Rec."BET FN GTIN Code", 13, 1);

                    if ControlNo <> Format(StrCheckSum(CopyStr("BET FN GTIN Code", 1, 12), '131313131313')) then
                        Error(WrongGTINErr);

                    BETFNItemJnlLineFuncs.GetGTINValues(Rec."BET FN GTIN Code", Rec);

                    if "Entry Type" = "Entry Type"::Transfer then
                        "Unit Amount" := 0;
                end;
            end;
        }
        field(5079225; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            ObsoleteState = Removed;
            ObsoleteReason = '#29271 Removed - field will be replaced with field BET FN Vendor Item No 50';
            ObsoleteTag = '23.1';
        }
        field(5079227; "BET FN Vendor Item No 50"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "BET FN Vendor Item No 50" <> '' then begin
                    Item_LT.SetCurrentKey("Vendor Item No.");
                    Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No 50");
                    if "BET FN Vendor No" <> '' then
                        Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Page.RunModal(Page::"Item List", Item_LT) = Action::LookupOK then
                        Validate("Item No.", Item_LT."No.");
                end else begin
                    Item_LT.SetCurrentKey("Vendor No.");
                    if "BET FN Vendor No" <> '' then
                        Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Page.RunModal(Page::"Item List", Item_LT) = Action::LookupOK then
                        Validate("Item No.", Item_LT."No.");
                end;
            end;

            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                ItemJournalLineFunctions_LC.UpdateVendorItemNo50_FN(Rec);
            end;
        }
        field(5079226; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";

            trigger OnLookup()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                ItemJournalLineFunctions_LC.CheckSeason_FN(Rec, xRec);
            end;
        }
        field(5079231; "BET FN Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            TableRelation = "BET FN Sales Zone";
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
            Editable = false;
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
            Editable = false;
            ToolTip = 'Specifies the Season Type.';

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
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(5079270; "BET FN Source Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079271; "BET FN Source Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
            Editable = false;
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
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Label Price (LCY)';
            ToolTip = 'Specifies the Label Price (LCY).';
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
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Gross Sales Price (LCY).';
            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                ItemJournalLineFunctions_LC.UpdateGrossSalesPriceLCY_FN(Rec, xRec);
            end;
        }
        field(5079330; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Realized Gross Sales Price (L.';
            ToolTip = 'Specifies the Realized Gross Sales Price (LCY).';
            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                ItemJournalLineFunctions_LC.UpdateRealGrossSalesPriceLCY_FN(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079331; "BET FN Gross Staff Disc Gr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Gross Staff Disc. Gr. (LCY)';
        }
        field(5079335; "BET FN Sale Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Time';
            ToolTip = 'Specifies the Sale Time.';
            ObsoleteState = Pending;
            ObsoleteReason = '#39684 Pending removal - not used anymore (29.0)';
            ObsoleteTag = '26.4';
        }
        field(5079336; "BET FN Cash Register No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cash Register No.';
            ToolTip = 'Specifies the Cash Register No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#39684 Pending removal - not used anymore (29.0)';
            ObsoleteTag = '26.4';
        }
        field(5079337; "BET FN Sales Bonus"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Bonus';
            TableRelation = "BET FN Sales Bonus";
        }
        field(5079340; "BET FN From Import"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'From Import';
        }
        field(5079341; "BET FN Staff Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Staff Discount %';
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1";
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2";
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 2";
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4";
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5";
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6";
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7";
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8";
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9";
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimension 10";
        }
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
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
        field(5079367; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = if ("Entry Type" = const(Purchase)) "BET FN Order Type".Code where(Type = const(Purchase))
            else
            if ("Entry Type" = const(Sale)) "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(5079368; "BET FN Discount Amount Gs LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Gross (LCY)';

            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                ItemJournalLineFunctions_LC.UpdateDiscountAmountGrossLCY_FN(Rec, xRec);
            end;
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079390; "BET FN Shipment Posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Posted';
        }
        field(5079391; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079392; "BET FN VAT Prod Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
        }
        field(5079400; "BET FN Valuation Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Price';
            Editable = false;
            ToolTip = 'Specifies the Valuation Price.';
        }
        field(5079401; "BET FN Contact No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            TableRelation = Contact;
        }
        field(5232640; "BET FN Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Source No."));
        }
        field(5232650; "BET FN Warehouse Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(5232651; "BET FN Warehouse Source Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(5232652; "BET FN Warehouse Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(5232653; "BET FN Warehouse Source Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(5232654; "BET FN Warehouse Src Subl No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Editable = false;
        }
        field(5232655; "BET FN Warehouse Source Doc"; Enum "Warehouse Journal Source Document")
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Document';
            Editable = false;
        }
        field(5232657; "BET FN Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone Code';
            Editable = false;
            NotBlank = true;
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
        }
        field(5232658; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2';
            trigger OnLookup()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                ItemJournalLineFunctions_LC.LookupItemNo2_FN(Rec);
            end;

            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                ItemJournalLineFunctions_LC.UpdateItemNo2_FN(Rec, xRec);
            end;
        }
        field(5232659; "BET FN New Gross Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'New Gross Sales Price (LCY)';
            ToolTip = 'Specifies the New Gross Sales Price (LCY).';
            trigger OnValidate()
            begin
                "BET FN New Valuation Price" := "BET FN New Gross Sales Pr LCY";
            end;
        }
        field(5232660; "BET FN New Valuation Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Valuation Price';
            Editable = false;
            ToolTip = 'Specifies the New Valuation Price.';
        }
        #region [intercompany]
        field(5232661; "BET FN Is Intercompany Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is IC Sale';
        }
        #endregion [intercompany]
        field(5232662; "BET FN Container No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container No.';
        }
        field(5232663; "BET FN New Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'New Zone Code';
            Editable = false;
            NotBlank = true;
            TableRelation = Zone.Code where("Location Code" = field("New Location Code"));
        }
        #region FN LDIFF 
        field(5232680; "BET FN Origin Purchase Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin Order No.';
        }
        field(5232681; "BET FN Receipt Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Receipt Correction';
        }
        #endregion FN LDIFF
        #region [innercompany-posting]
        field(5232682; "BET FN Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
        }
        #endregion [innercompany-posting]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        field(5407702; "BET FN Physical Invt Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Doc. No.';
            Editable = false;
        }
        #endregion [consignment]
    }
    [Obsolete('#39948: Moved to codeunit BET FN Item Jnl Line Funcs', '27.4')]
    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidateGrossSalesPriceLCY(var ItemJournalLine_PT: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#39948: Moved to codeunit BET FN Item Jnl Line Funcs', '27.4')]
    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidateRealGsSalesPrLCY(var ItemJournalLine_PT: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
    end;
}
