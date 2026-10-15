/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407857 "BET FN Item Ext" extends Item
{
    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            InitValue = EAN;
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Enum field "BET FN Ident Nos Type Enum" for extensibility. This field will be removed in a future version.';
            ObsoleteTag = '27.0';
        }
        field(5079205; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            InitValue = GTIN;
            ToolTip = 'Specifies the Ident Numbers Type.';
            AllowInCustomizations = AsReadOnly;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
            trigger OnValidate()
            var
                IsHandled: Boolean;
            begin
                BETFNOnBeforeValidateSeason(Rec, xRec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                OnAfterValidateSeason(Rec);
            end;
        }
        field(5079231; "BET FN Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            TableRelation = "BET FN Sales Zone";
            ToolTip = 'Specifies the Sales Zone.';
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
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand.';
            trigger OnValidate()
            begin
                OnAfterValidateBrand(Rec, xRec, CurrFieldNo);
            end;
        }
        #region [nos]
        field(5079266; "BET FN Replenishment By"; Enum "BET FN Replenishment By")
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment by';
            ToolTip = 'Specifies how the item is Replenished.';
            trigger OnValidate()
            begin
                OnAfterValidateReplenishmentBy(Rec);
            end;
        }
        #endregion [nos]
        field(5079267; "BET FN Brand Description"; Text[30])
        {

            CalcFormula = lookup("BET FN Brand".Description where(Code = field("BET FN Brand")));
            Caption = 'Brand Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Brand Description.';
        }
        field(5079268; "BET FN Collection Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Collection Header".Description where("No." = field("BET FN Collection")));
            Caption = 'Collection Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Collection Description.';
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Code';
            Editable = false;
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division.';
            trigger OnValidate()
            begin
                OnAfterValidateDivision(Rec);
            end;
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
            ToolTip = 'Specifies the Main Waregroup.';
            trigger OnValidate()
            begin
                OnAfterValidateMainWaregroup(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079283; "BET FN Division Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Division".Description where(Code = field("BET FN Division")));
            Caption = 'Division Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Division Description.';
        }
        field(5079284; "BET FN Main Waregroup Desc"; Text[50])
        {

            CalcFormula = lookup("BET FN Main Waregroup".Description where(Code = field("BET FN Main Waregroup")));
            Caption = 'Main Waregroup Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Main Waregroup Description.';
        }
        field(5079285; "BET FN Item Category Desc"; Text[100])
        {

            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Category Description.';
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Price (LCY)';
            ToolTip = 'Specifies the Label Price (LCY).';
        }
        field(5079311; "BET FN Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Type';
            TableRelation = "BET FN Label Type";
            ToolTip = 'Specifies the Label Type.';
        }
        #region [nos]
        field(5079339; "BET FN NOS Order Limit Qty"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'NOS Minimum Quantity';
            MinValue = 0;
            ToolTip = 'Specifies the minimum quantity that must be calculated as a replenishment quantity in order for a line to be created as a replenishment order proposal.';
        }
        field(5079340; "BET FN NOS Pick Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'NOS Pick Quantity';
            DecimalPlaces = 0 : 3;
            MinValue = 0;
            ToolTip = 'Specifies the "NOS Pick Quantity".';
        }
        field(5079341; "BET FN NOS Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Starting Date';
            ToolTip = 'Specifies the "NOS Starting Date".';
            trigger OnValidate()
            begin
                OnAfterValidateNOSStartingDate(Rec);
            end;
        }
        field(5079342; "BET FN NOS Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Ending Date';
            ToolTip = 'Specifies the "NOS Ending Date".';
            trigger OnValidate()
            begin
                OnAfterValidateNOSEndingDate(Rec);
            end;
        }
        field(5079343; "BET FN NOS"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS';
            ToolTip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
            trigger OnValidate()
            begin
                OnAfterValidateNOS(Rec);
            end;
        }
        #endregion [nos]
        field(5079344; "BET FN Set Item"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Set Item';
            ToolTip = 'Specifies if the item is a "Set Item".';
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1";
            ToolTip = 'Specifies the Fashion Dimension 1.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim1(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2";
            ToolTip = 'Specifies the Fashion Dimension 2.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim2(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 3";
            ToolTip = 'Specifies the Fashion Dimension 3.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim3(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4";
            ToolTip = 'Specifies the Fashion Dimension 4.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim4(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5";
            ToolTip = 'Specifies the Fashion Dimension 5.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim5(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6";
            ToolTip = 'Specifies the Fashion Dimension 6.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim6(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7";
            ToolTip = 'Specifies the Fashion Dimension 7.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim7(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8";
            ToolTip = 'Specifies the Fashion Dimension 8.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim8(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9";
            ToolTip = 'Specifies the Fashion Dimension 9.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim9(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimension 10";
            ToolTip = 'Specifies the Fashion Dimension 10.';
            trigger OnValidate()
            begin
                OnAfterValidateFDim10(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079370; "BET FN No Of Size Runs"; Integer)
        {

            CalcFormula = count("BET FN Size Runs Assigned" where("Item No." = field("No.")));
            Caption = 'Nos. of Size Runs';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Size Runs.';
        }
        field(5079371; "BET FN No Of Colours"; Integer)
        {
            CalcFormula = count("BET FN Colours Assigned" where("Item No." = field("No.")));
            Caption = 'Nos. of Colours';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Colours.';
        }
        field(5079372; "BET FN No Of Variants"; Integer)
        {

            CalcFormula = count("Item Variant" where("Item No." = field("No.")));
            Caption = 'Nos. of Variants';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Item Variants.';
        }
        field(5079373; "BET FN No Of Lots"; Integer)
        {
            CalcFormula = count("BET FN Lot Header" where("Item No." = field("No.")));
            Caption = 'Nos. of Lots';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Lots.';
        }
        field(5079374; "BET FN No Of Campaign"; Integer)
        {
            CalcFormula = count("BET FN Retail Action Assigned" where("Item No." = field("No.")));
            Caption = 'Nos. of Campaign';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#50636 Pending removal - not used anymore (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5079375; "BET FN Warehouse Value"; Decimal)
        {
            CalcFormula = sum("Value Entry"."Cost Amount (Actual)" where("Item No." = field("No."),
                                                                          "Location Code" = field("Location Filter"),
                                                                          "Variant Code" = field("Variant Filter"),
                                                                          "Posting Date" = field("Date Filter")));
            Caption = 'Warehouse Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Warehouse Value.';
        }
        field(5079376; "BET FN Warehouse Value Sale"; Decimal)
        {

            CalcFormula = sum("BET FN Stock Value Entry"."Sales Stock Value" where("Item No." = field("No."),
                                                                             "Posting Date" = field(upperlimit("Date Filter")),
                                                                             "Variant Code" = field("Variant Filter"),
                                                                             "Location Code" = field("Location Filter")));
            Caption = 'Sales Stock Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sales Stock Value.';
        }
        field(5079377; "BET FN Quantity Replenished"; Decimal)
        {
            CalcFormula = sum("BET FN Replenishment Line".Quantity where("Item No." = field("No.")));
            Caption = 'Quantity Replenished';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#50636 Pending removal - not used anymore (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5079378; "BET FN Gross Sales LCY"; Decimal)
        {

            AutoFormatType = 1;
            CalcFormula = - sum("Value Entry"."BET FN Realized Gs Sales Amt" where("Item Ledger Entry Type" = const(Sale),
                                                                                  "Item No." = field("No."),
                                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                                  "Location Code" = field("Location Filter"),
                                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                                  "Variant Code" = field("Variant Filter"),
                                                                                  "Posting Date" = field("Date Filter"),
                                                                                  "BET FN Colour" = field("BET FN Colour Filter"),
                                                                                  "BET FN Size Run" = field("BET FN Size Run Filter"),
                                                                                  "BET FN Size" = field("BET FN Sizes Filter")));
            Caption = 'Gross Sales (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079379; "BET FN Quantity On Purch Qte"; Decimal)
        {

            CalcFormula = sum("Purchase Line"."Outstanding Qty. (Base)" where("Document Type" = const(Quote),
                                                                               Type = const(Item),
                                                                               "No." = field("No."),
                                                                               "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                               "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                               "Location Code" = field("Location Filter"),
                                                                               "Drop Shipment" = field("Drop Shipment Filter"),
                                                                               "Variant Code" = field("Variant Filter"),
                                                                               "Expected Receipt Date" = field("Date Filter"),
                                                                               "BET FN Colour" = field("BET FN Colour Filter"),
                                                                               "BET FN Size Run" = field("BET FN Size Run Filter"),
                                                                               "BET FN Size" = field("BET FN Sizes Filter"),
                                                                               "BET FN Order Season" = field("BET FN Season Filter")));
            Caption = 'Qty. on Purch. Quote';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#50636 Pending removal - not used anymore (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5079380; "BET FN Reduction Expected"; Decimal)
        {
            CalcFormula = sum("BET FN Stock Value Entry"."Reduction (Expected)" where("Item No." = field("No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Variant Code" = field("Variant Filter"),
                                                                                "Location Code" = field("Location Filter")));
            Caption = 'Reduction (Expected)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Expected Reduction.';
        }
        field(5079381; "BET FN Reduction Actual"; Decimal)
        {

            CalcFormula = sum("BET FN Stock Value Entry"."Reduction (Actual)" where("Item No." = field("No."),
                                                                              "Posting Date" = field("Date Filter"),
                                                                              "Variant Code" = field("Variant Filter"),
                                                                              "Location Code" = field("Location Filter")));
            Caption = 'Reduction (Actual)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Actual Reduction.';
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
            ToolTip = 'Specifies the Purchase Type.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37432 - This field has no functionality and will be removed in version 30.3.';
            ObsoleteTag = '28.3';
        }
        field(5079390; "BET FN Colour Filter"; Code[35])
        {
            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."));
        }
        field(5079391; "BET FN Size Run Filter"; Code[10])
        {
            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."));
        }
        field(5079392; "BET FN Sizes Filter"; Code[10])
        {
            Caption = 'Sizes Filter';
            FieldClass = FlowFilter;
            TableRelation = if ("BET FN Size Run Filter" = filter(= '')) "BET FN Sizes Assigned".Size
            else
            if ("BET FN Size Run Filter" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run Filter"));
        }
        field(5079393; "BET FN Entry Type Filter"; Option)
        {
            Caption = 'Entry Type Filter';
            FieldClass = FlowFilter;
            OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer';
            OptionMembers = Einkauf,Verkauf,Zugang,Abgang,Umlagerung;
            ObsoleteState = Pending;
            ObsoleteReason = '#50636 Pending removal - not used anymore (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5079394; "BET FN Sorting"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sorting';
            ObsoleteState = Pending;
            ObsoleteReason = '#36014. Pending - This field is not in use';
            ObsoleteTag = '28.3';
        }
        field(5079395; "BET FN Sorting Way"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sorting Way';
            OptionCaption = 'Item,Quote,Sale(LCY),Sale(Quantity),Inventory,LUG';
            OptionMembers = Item,Quote,"Sale(LCY)","Sale(Quantity)",Inventory,LUG;
            ObsoleteState = Pending;
            ObsoleteReason = '#50636 Pending removal - not used anymore (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5079396; "BET FN Season Filter"; Code[10])
        {
            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        #region FN Manufacturing
        field(5079400; "BET FN Width"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Widht';
            ToolTip = 'Specifies the Width.';
        }
        field(5079401; "BET FN Description 3"; Text[65])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 3';
            ToolTip = 'Specifies the Description 3.';
        }
        field(5079402; "BET FN Ingredient"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient';
            ToolTip = 'Specifies if the item is an ingredient.';
            trigger OnValidate()
            begin
                OnAfterValidateIngredient(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079403; "BET FN Collection"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Collection';
            TableRelation = "BET FN Collection Header";
            ToolTip = 'Specifies the Collection.';
        }
        #endregion FN Manufacturing
        field(5079441; "BET FN Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            ObsoleteState = Removed;
            ObsoleteReason = '#28899 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(5079442; "BET FN Keep in Stock"; Decimal)
        {

            CalcFormula = sum("BET FN Keep In Stock Qties"."Keep in Stock Quantity" where("Variant Code" = field("No."),
                                                                                         "Location Code" = field("Location Filter"),
                                                                                         "Item No." = field("Variant Filter"),
                                                                                         "Starting Date" = field("Date Filter"),
                                                                                         "Size Run" = field("BET FN Size Run Filter"),
                                                                                         Size = field("BET FN Sizes Filter")));
            Caption = 'Keep in Stock Quantity';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#50636 Pending removal - not used anymore (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5079443; "BET FN Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(5079444; "BET FN Vendor Item Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item Description';
        }
        field(5079445; "BET FN To Correct"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'To Correct';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#47993. Pending removal - moved to separate app (will be removed in 30.2)';
            ObsoleteTag = '28.2';
            ToolTip = 'Specifies if the item is marked for correction.';
        }
        field(5079446; "BET FN Depository Item"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Depository Item';
            ToolTip = 'Specifies if the item is a Depository Item.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37432 - This field has no functionality and will be removed in version 30.3.';
            ObsoleteTag = '28.3';
        }
        field(5079451; "BET FN FDim1 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 1".Description where(Code = field("BET FN FDim1")));
            CaptionClass = '12,1,9';
            Caption = 'Fashion Dimension 1 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 1 Description.';
        }
        field(5079452; "BET FN FDim2 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 2".Description where(Code = field("BET FN FDim2")));
            CaptionClass = '12,2,9';
            Caption = 'Fashion Dimension 2 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 2 Description.';
        }
        field(5079453; "BET FN FDim3 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 3".Description where(Code = field("BET FN FDim3")));
            CaptionClass = '12,3,9';
            Caption = 'Fashion Dimension 3 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 3 Description.';
        }
        field(5079454; "BET FN FDim4 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 4".Description where(Code = field("BET FN FDim4")));
            CaptionClass = '12,4,9';
            Caption = 'Fashion Dimension 4 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 4 Description.';
        }
        field(5079455; "BET FN FDim5 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 5".Description where(Code = field("BET FN FDim5")));
            CaptionClass = '12,5,9';
            Caption = 'Fashion Dimension 5 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 5 Description.';
        }
        field(5079456; "BET FN FDim6 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 6".Description where(Code = field("BET FN FDim6")));
            CaptionClass = '12,6,9';
            Caption = 'Fashion Dimension 6 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 6 Description.';
        }
        field(5079457; "BET FN FDim7 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 7".Description where(Code = field("BET FN FDim7")));
            CaptionClass = '12,7,9';
            Caption = 'Fashion Dimension 7 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 7 Description.';
        }
        field(5079458; "BET FN FDim8 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 8".Description where(Code = field("BET FN FDim8")));
            CaptionClass = '12,8,9';
            Caption = 'Fashion Dimension 8 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 8 Description.';
        }
        field(5079459; "BET FN FDim9 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 9".Description where(Code = field("BET FN FDim9")));
            CaptionClass = '12,9,9';
            Caption = 'Fashion Dimension 9 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 9 Description.';
        }
        field(5079460; "BET FN FDim10 Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Fashion Dimension 10".Description where(Code = field("BET FN FDim10")));
            CaptionClass = '12,10,9';
            Caption = 'Fashion Dimension 10 Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Fashion Dimension 10 Description.';
        }
        #region FN PDM
        field(5138661; "BET FN Model Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Model Status';
            OptionCaption = 'Sale,Preparation,Production';
            OptionMembers = Sale,Preparation,Production;
            ToolTip = 'Specifies the Model Status.';
        }
        field(5138662; "BET FN Item Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Type';
            OptionCaption = 'Purchase,Production,Bundle';
            OptionMembers = Purchase,Production,Bundle;
            ToolTip = 'Specifies the Item Type.';
        }
        field(5138665; "BET FN Target Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Target Group';
            TableRelation = "BET FN Target Group";
            ToolTip = 'Specifies the Target Group.';
        }
        field(5138666; "BET FN Price Level"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Level';
            TableRelation = "BET FN Price Level";
            ToolTip = 'Specifies the Price Level.';
        }
        field(5138667; "BET FN Main Material"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Material';
            TableRelation = "BET FN Material";
            ToolTip = 'Specifies the Main Material.';
        }
        #region [fashion-documents]
        field(5138670; "BET FN Attachments"; Boolean)
        {
            CalcFormula = exist("BET FN Fashion Document" where("Source Table" = const(27),
                                                          "Source SystemId" = field(SystemId)));
            Caption = 'Attachments';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#50636 Pending removal - not used anymore (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        #endregion [fashion-documents]
        field(5138671; "BET FN Workflow"; Boolean)
        {
            CalcFormula = exist("BET FN Model Procedure Line" where("Item No." = field("No.")));
            Caption = 'Process Chain';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = '#37157. Removed - Substitute with "BET FN Process Chain"';
            ObsoleteTag = '26.0';
        }
        field(5138672; "BET FN Properties"; Boolean)
        {
            CalcFormula = exist("BET FN Model Property" where("Item No." = field("No.")));
            Caption = 'Properties';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#36014. Pending - This field is not in use';
            ObsoleteTag = '28.3';
        }
        field(5138673; "BET FN Colour Break Down"; Boolean)
        {
            CalcFormula = exist("BET FN Colour Position" where("Item No." = field("No.")));
            Caption = 'Colour Break Down';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#36014. Pending - This field is not in use';
            ObsoleteTag = '28.3';
        }
        field(5138674; "BET FN Admeasurement Scale"; Boolean)
        {
            CalcFormula = exist("BET FN Admeasurement Scale" where("Item No." = field("No.")));
            Caption = 'Admeasurements Scales';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#36014. Pending - This field is not in use';
            ObsoleteTag = '28.3';
        }
        field(5138675; "BET FN Calculations"; Boolean)
        {
            CalcFormula = exist("BET FN Calculation Header" where("Item No." = field("No.")));
            Caption = 'Calculations';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#36014. Pending - This field is not in use';
            ObsoleteTag = '28.3';
        }
        field(5138676; "BET FN Used Sizes"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Used Sizes';
            ObsoleteState = Pending;
            ObsoleteReason = '#50636 Pending removal - not used anymore (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5138677; "BET FN No Of Washing Labels"; Integer)
        {
            CalcFormula = count("BET FN Washing Labels Assigned" where("Item No." = field("No.")));
            Caption = 'Nos. of Washing Labels';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Washing Labels.';
        }
        field(5079201; "BET FN Process Chain"; Boolean)
        {
            CalcFormula = exist("Process Chain Ln" where("Source Type" = const(27), "Source No." = field("No.")));
            Caption = 'Process Chain';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#50636 Pending removal - not used anymore (will be removed in 31.0)';
            ObsoleteTag = '29.0';
        }
        field(5138682; "BET FN Price Classification"; Code[10])
        {
            CalcFormula = lookup("Item Category"."BET FN Price Class Code" where(Code = field("Item Category Code")));
            Caption = 'Price Classification';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Price Classification.';
        }
        field(5138683; "BET FN Price Class. Text"; Text[30])
        {
            CalcFormula = lookup("BET FN Price Classification".Description where(Code = field("BET FN Price Classification")));
            Caption = 'Price Classification Text';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Price Classification Description.';
        }


        #endregion FN PDM
        field(5138678; "BET FN Preview Picture"; Blob)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            Subtype = Bitmap;
            ObsoleteState = Removed;
            ObsoleteReason = '#15365 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';

        }
        field(5138679; "BET FN No Check Unit Cost Nec"; Boolean)
        {
            Caption = 'No Check Unit Cost necessary';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies if a check of the Unit Cost is not necessary.';
            trigger OnValidate()
            var
                BETFNItemFunctions: Codeunit "BET FN Item Functions";
            begin
                BETFNItemFunctions.ConfirmCheckUnitCostNecessary(Database::Item, "BET FN No Check Unit Cost Nec", CurrFieldNo);
            end;
        }
        #region [in-season-controlling]
        field(5138680; "BET FN In Seas Item Trkg Activ"; Boolean)
        {
            Caption = 'In-Season Item Tracking Active';
            DataClassification = CustomerContent;
            InitValue = true;
            ToolTip = 'Specifies if the In-Season Item Tracking is active.';
            trigger OnValidate()
            var
                BETFNInSeasonCtrlgMgt: Codeunit "BET FN In Season Ctrlg Mgt";
            begin
                BETFNInSeasonCtrlgMgt.InsertInSeasonFromItemLedgerEntries(Rec);
            end;
        }
        field(5138681; "BET FN In Seas Show Item Trkg"; Boolean)
        {
            Caption = 'In-Season Show Item Tracking';
            DataClassification = CustomerContent;
            InitValue = true;
            ToolTip = 'Specifies if the In-Season Item Tracking is shown.';
        }
        #endregion [consignment]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
            ToolTip = 'Specifies the Retail Consignment Type.';
            trigger OnValidate()
            begin
                OnAfterValidateRetailConsigmentType(Rec, xRec, CurrFieldNo);
            end;
        }
        #endregion [consignment]
        #region FN KBS
        field(5407830; "BET FN Providing Unit Of Meas"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Providing Unit of Measure';
            TableRelation = if ("No." = filter(<> '')) "Item Unit of Measure".Code where("Item No." = field("No."))
            else
            "Unit of Measure";
            ToolTip = 'Specifies the Providing Unit of Measure.';
        }
        #endregion FN KBS
        field(5079200; "BET FN Qty. on Transfer"; Decimal)
        {
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("Transfer Line"."Outstanding Quantity" where("Derived From Line No." = const(0),
                                                                            "Item No." = field("No."),
                                                                            "Transfer-to Code" = field("Location Filter"),
                                                                            "Variant Code" = field("Variant Filter"),
                                                                            "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                            "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                            "Receipt Date" = field("Date Filter")));
        }
    }

    keys
    {


        key("BET FN Key19"; "Item Category Code")
        {
        }
        key("BET FN Key20"; "BET FN Sorting")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#36014. Pending - Key field is not in use';
            ObsoleteTag = '28.3';
        }
        key("BET FN Key21"; "BET FN Ident Nos Type Enum")
        {
        }
        key("BET FN Key22"; "BET FN Ingredient")
        {
        }
        key("BET FN Key23"; "BET FN NOS", "BET FN Replenishment By")
        {
        }
        key("BET FN Key24"; "BET FN Collection")
        {
        }
        key("BET FN Key25"; "BET FN To Correct")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47993. Pending removal - moved to separate app (will be removed in 30.2)';
            ObsoleteTag = '28.2';
        }
    }

#pragma warning disable AL0432
    local procedure OnAfterValidateBrand(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // [item-correction] Hand over to new item-correction app when feature is enabled.
        if BETFNFeatureKeyMig.IsItemCorrectionEnabled() then
            exit;

        // [item-correction] Create item correction entry for modified brand.
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForBrand(Item, xItem, CurrentFieldNo);
    end;
#pragma warning restore AL0432

#pragma warning disable AL0432
    local procedure OnAfterValidateSeason(var Item: Record Item)
    var
        BETFNSeason: Record "BET FN Season";
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        if BETFNSeason.Get(Item."BET FN Season") then
            Item.Validate("BET FN SeasonType", BETFNSeason."SeasonType");

        // [item-correction] Hand over to new item-correction app when feature is enabled.
        if BETFNFeatureKeyMig.IsItemCorrectionEnabled() then
            exit;

        // [item-correction] Create item correction entry for modified season.
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForSeason(Item, xRec, CurrFieldNo);
    end;
#pragma warning restore AL0432

    local procedure OnAfterValidateReplenishmentBy(var Item: Record Item)
    var
        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
    begin
        // [replenishment] 
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Item, Item.FieldNo("BET FN Replenishment By"));
    end;

#pragma warning disable AL0432
    local procedure OnAfterValidateDivision(var Item: Record Item)
    var
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // [item-correction] Hand over to new item-correction app when feature is enabled.
        if BETFNFeatureKeyMig.IsItemCorrectionEnabled() then
            exit;

        // [item-correction]
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForDivision(Item, xRec, CurrFieldNo);
    end;
#pragma warning restore AL0432

#pragma warning disable AL0432
    local procedure OnAfterValidateMainWaregroup(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // [item-correction] Hand over to new item-correction app when feature is enabled.
        if BETFNFeatureKeyMig.IsItemCorrectionEnabled() then
            exit;

        // [item-correction]
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForMainWaregroup(Item, xItem, CurrentFieldNo);
    end;
#pragma warning restore AL0432

    local procedure OnAfterValidateNOSStartingDate(var Item: Record Item)
    var
        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
    begin
        // [replenishment]
        ReplenishmentMgt_LC.CheckStartEndDate(Item."BET FN NOS Starting Date", Item."BET FN NOS Ending Date");

        // [replenishment]
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Item, Item.FieldNo("BET FN NOS Starting Date"));
    end;

    local procedure OnAfterValidateNOSEndingDate(var Item: Record Item)
    var
        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
    begin
        // [replenishment]
        ReplenishmentMgt_LC.CheckStartEndDate(Item."BET FN NOS Starting Date", Item."BET FN NOS Ending Date");

        // [replenishment]
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Item, Item.FieldNo("BET FN NOS Ending Date"));
    end;

    local procedure OnAfterValidateNOS(var Item: Record Item)
    var
        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
    begin
        // [replenishment]
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Item, Item.FieldNo("BET FN NOS"));
    end;

    local procedure OnAfterValidateFDim1(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim1(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateFDim2(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim2_FN(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateFDim3(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim3_FN(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateFDim4(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim4_FN(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateFDim5(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim5_FN(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateFDim6(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim6_FN(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateFDim7(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim7_FN(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateFDim8(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim8_FN(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateFDim9(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim9_FN(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateFDim10(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim10_FN(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateIngredient(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions]
        ItemFunctions_LC.SetProvidingUnitOfMeasure(Item, xItem, CurrentFieldNo);
    end;

    local procedure OnAfterValidateRetailConsigmentType(var Item: Record Item; var xItem: Record Item; CurrentFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateRetailConsigmentType_FN(Item, xItem, CurrentFieldNo);
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidateSeason(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}
