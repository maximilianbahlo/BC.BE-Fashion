/// <summary>
/// [cronus-table-extensions]
/// Modules: [item-request] [consignment] [commission] [innercompany-posting] [intercompany] [return-registration]
/// </summary>
tableextension 5079436 "BET FN Sales Line Ext" extends "Sales Line"
{
    fields
    {
        field(5079202; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(5079203; "BET FN Original Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Original Quantity';
            ToolTip = 'Specifies the Original Quantity ordered on the sales line. Set on Release.';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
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
                Item: Record Item;
                ItemCategory: Record "Item Category";
                IdentNosTypeEnum: Enum "BET FN Identification Nos Type";
            begin
                // Sync old Option field to new Enum field for backward compatibility
#pragma warning disable AL0432
                IdentNosTypeEnum := Enum::"BET FN Identification Nos Type".FromInteger("BET FN Identification Nos Type");
#pragma warning restore AL0432
                "BET FN Ident Nos Type Enum" := IdentNosTypeEnum;

                if (Type = Type::Item) then
                    if ("No." <> '') then begin
                        GetItem(Item);
#pragma warning disable AL0432
                        TestField("BET FN Identification Nos Type", Item."BET FN Identification Nos Type");
#pragma warning restore AL0432
                    end else
                        if "Item Category Code" <> '' then begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                            ItemCategory.Get("Item Category Code");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
#pragma warning disable AL0432
                            TestField("BET FN Identification Nos Type", ItemCategory."BET FN Def Ident No Type");
#pragma warning restore AL0432
                        end;
            end;
        }
        field(5079206; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            ToolTip = 'Specifies the Ident Numbers Type.';
            AllowInCustomizations = AsReadWrite;

            trigger OnValidate()
            var
                Item: Record Item;
                ItemCategory: Record "Item Category";
            begin
                // Sync new Enum field back to old Option field for backward compatibility
#pragma warning disable AL0432
                "BET FN Identification Nos Type" := "BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432

                if (Type = Type::Item) then
                    if ("No." <> '') then begin
                        GetItem(Item);
                        TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
                    end else
                        if "Item Category Code" <> '' then begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                            ItemCategory.Get("Item Category Code");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                            TestField("BET FN Ident Nos Type Enum", ItemCategory."BET FN Def Ident Nos Type Enum");
                        end;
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
            trigger OnValidate()
            var
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, FieldNo("BET FN Size Run"));

                // Set size run, size and colour or variant code
                BETFNSalesLineFunctions.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size Run"));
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
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, FieldNo("BET FN Size"));

                // Set size run, size and colour or variant code
                BETFNSalesLineFunctions.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Size"));
            end;
        }
        field(5079214; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            ToolTip = 'Specifies the Statistic Colour Code.';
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
            trigger OnValidate()
            var
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, FieldNo("BET FN Colour"));

                // Set size run, size and colour or variant code
                BETFNSalesLineFunctions.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Colour"));
            end;
        }
        field(5079217; "BET FN Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("No."));
            ToolTip = 'Specifies the Lot Code.';
            trigger OnValidate()
            var
                BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                LotCodeChangeNotAllowedErr: Label 'Changing Lot Code is not allowed.';
                IsHandled: Boolean;
            begin
                BETFNOnBeforeValidateLotCode(Rec, xRec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;
                if "BET FN Lot Code" <> '' then begin
                    TestField(Type, Type::Item);
                    TestField("No.");
                end;
                if (xRec."BET FN Lot Code" <> '') and ("BET FN Lot Code" = '') then begin
                    "BET FN Lot Quantity" := 0;
                    "BET FN Lot Quantity Base" := 0;
                    BETFNSalesLineFunctions.RemoveLotCode_FN(Rec);
                end;

                if "BET FN Lot Code" <> '' then
                    if "BET FN Size" = '' then
                        BETFNSalesLineFunctions.ExplodeLot_FN(Rec)
                    else
                        Error(LotCodeChangeNotAllowedErr);
            end;
        }
        field(5079218; "BET FN Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 0;
            ToolTip = 'Specifies the Lot Quantity.';
            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
                IsHandled: Boolean;
            begin
                BETFNOnBeforeValidateLotQuantity(Rec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;
                // lokale Variable, da sonst der Betrag nicht aktualisiert wird
                SalesLine := Rec;
                SalesLine.Validate(Quantity, "BET FN Lot Quantity Base" * "BET FN Lot Quantity");
                Rec := SalesLine;
            end;
        }
        field(5079219; "BET FN Lot Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            ToolTip = 'Specifies the Lot Quantity (Base).';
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
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
            trigger OnValidate()
            var
                BETFNEAN: Record "BET FN EAN";
                SalesLine: Record "Sales Line";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, FieldNo("BET FN EAN Code"));

                TestField(Type, Type::Item);
                if ("BET FN EAN Code" <> '') and ("BET FN EAN Code" <> xRec."BET FN EAN Code") then begin
#pragma warning disable AL0432                    
                    BETFNFashionCheckMgt.CheckEANCode("BET FN EAN Code", true);
#pragma warning restore AL0432
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    BETFNEAN.Get("BET FN EAN Code");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                    BETFNEAN.TestField("EAN Type", BETFNEAN."EAN Type"::"Item Variant");
                    SalesLine := Rec;
                    Validate("No.", BETFNEAN."Item No.");
                    Validate("Variant Code", BETFNEAN."Variant Code");

                    "BET FN EAN Code" := SalesLine."BET FN EAN Code";
                    UpdateUnitPrice(FieldNo("BET FN EAN Code"));
                end;
            end;
        }
        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = if (Type = const(Item), "No." = filter(<> '')) "Item Reference"."Reference No." where("Item No." = field("No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"))
            else if (Type = const(Item), "No." = filter(= '')) "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN.';
            trigger OnValidate()
            var
                ItemReference: Record "Item Reference";
                SalesLine: Record "Sales Line";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, FieldNo("BET FN GTIN Code"));

                TestField(Type, Type::Item);
                if (Rec."BET FN GTIN Code" <> '') and (Rec."BET FN GTIN Code" <> xRec."BET FN GTIN Code") then begin
                    BETFNFashionCheckMgt.CheckGTINCode(Rec."BET FN GTIN Code", true);

                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Rec."BET FN GTIN Code");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    ItemReference.FindFirst();  // must exist
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension

                    ItemReference.TestField("Reference Type", ItemReference."Reference Type"::"BET FN GTIN");

                    SalesLine := Rec;
                    Rec.Validate("No.", ItemReference."Item No.");
                    Rec.Validate("Variant Code", ItemReference."Variant Code");

                    Rec."BET FN GTIN Code" := SalesLine."BET FN GTIN Code";
                    Rec.UpdateUnitPrice(Rec.FieldNo("BET FN GTIN Code"));
                end;
            end;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            ToolTip = 'Specifies the Season Code.';
            TableRelation = "BET FN Season";
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            ToolTip = 'Specifies the Order Season Code.';
            TableRelation = "BET FN Season";
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            ToolTip = 'Specifies the Brand Code.';
            TableRelation = "BET FN Brand";
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            ToolTip = 'Specifies the Order Type (variable).';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            ToolTip = 'Specifies the Division Code.';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            ToolTip = 'Specifies the Main Waregroup Code.';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(5079306; "BET FN Attached To Item Line"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Item';
            ToolTip = 'Specifies the attached item line.';
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price (LCY)';
            ToolTip = 'Specifies the Label Price (LCY).';
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Gross Sales Price (LCY).';
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            ToolTip = 'Specifies the Fashion Dimension 1 Code.';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            ToolTip = 'Specifies the Fashion Dimension 2 Code.';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            ToolTip = 'Specifies the Fashion Dimension 3 Code.';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            ToolTip = 'Specifies the Fashion Dimension 4 Code.';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            ToolTip = 'Specifies the Fashion Dimension 5 Code.';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            ToolTip = 'Specifies the Fashion Dimension 6 Code.';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            ToolTip = 'Specifies the Fashion Dimension 7 Code.';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            ToolTip = 'Specifies the Fashion Dimension 8 Code.';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            ToolTip = 'Specifies the Fashion Dimension 9 Code.';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            ToolTip = 'Specifies the Fashion Dimension 10 Code.';
            TableRelation = "BET FN Fashion Dimension 10".Code;
        }
        #region [commission]
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
            trigger OnValidate()
            var
                BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
            begin
                // [commission]
                BETFNCommissionMgt.UpdateSalesCommissionLines(CopyStr(FieldName("BET FN Agent No"), 1, 100), Rec);
            end;
        }
        #endregion [commission]
        field(5079362; "BET FN Option Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order';
            ToolTip = 'Specifies if the sales document line is an Option Order.';
        }
        field(5079363; "BET FN Option Order End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order End Date';
            ToolTip = 'Specifies the Option Order End Date.';
        }
        field(5079364; "BET FN Customer Type"; Enum "BET FN Customer Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            ToolTip = 'Specifies the Customer Type.';
        }
        field(5079365; "BET FN Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            Editable = false;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
            ToolTip = 'Specifies the Business Type.';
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
            ToolTip = 'Specifies the Order Type (fix).';
        }
        field(5079367; "BET FN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Commission Code.';
            trigger OnValidate()
            var
                BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
            begin
                // [commission]
                BETFNCommissionMgt.UpdateSalesCommissionLines(CopyStr(FieldName("BET FN Commission Code"), 1, 100), Rec);
            end;
        }
        field(5079368; "BET FN No Of Commission Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Document Commission Ln" where(Type = const(Sale),
                                                                  "Document Type" = field("Document Type"),
                                                                  "Document No." = field("Document No."),
                                                                  "Document Line No." = field("Line No.")));
            Caption = 'No. of Commission Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Commission Lines.';
        }
        field(5079376; "BET FN Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Date';
            ToolTip = 'Specifies the Sales Order Date.';
        }
        field(5079377; "BET FN Canceled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
            ToolTip = 'Specifies if the record is canceled.';
            trigger OnValidate()
            begin
                if Rec."BET FN Canceled" then begin
                    Rec.CalcFields("Whse. Outstanding Qty.");
                    if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                        Rec.Validate("BET FN Canceled Quantity", Rec."BET FN Canceled Quantity" + Rec."Outstanding Quantity" - Rec."Whse. Outstanding Qty.")
                    else
                        Rec.Validate("BET FN Qty. to Cancel", Rec."Outstanding Quantity" - Rec."Whse. Outstanding Qty.");
                end else
                    if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                        Rec.Validate("BET FN Canceled Quantity", 0)
                    else
                        Rec.Validate("BET FN Qty. to Cancel", -Rec."BET FN Quantity Canceled");
            end;
        }
        field(5079378; "BET FN Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Date';
            Editable = false;
            ToolTip = 'Specifies the Cancel Date.';
        }
        field(5079379; "BET FN Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the canceled quantity.';
            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
                BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                DecimalBuffer: Decimal;
                InvalidDataErr: Label 'Invalid %1.', Comment = '%1';
            begin
                if (Rec."BET FN Canceled Quantity" >= 0) and (Rec."BET FN Canceled Quantity" <= (Rec."Outstanding Quantity" + xRec."BET FN Canceled Quantity")) then begin
                    DecimalBuffer := Rec."BET FN Canceled Quantity" - xRec."BET FN Canceled Quantity";
                    SalesLine := Rec;
                    Rec.Validate(Quantity, Quantity - DecimalBuffer);
                    Rec.Validate("Unit Price", SalesLine."Unit Price");
                    Rec.Validate("Line Discount %", SalesLine."Line Discount %");
                    if Rec."BET FN Canceled Quantity" = 0 then begin
                        Rec."BET FN Cancel Date" := 0D;
                        Rec."BET FN Canceled" := false;
                        Rec."BET FN Cancel Reason Code" := '';
                        BETFNSalesLineFunctions.UpdCanceledAmountLCY_FN(Rec);
                    end else begin
                        Rec."BET FN Cancel Date" := WorkDate();
                        Rec."BET FN Canceled" := true;
                        BETFNSalesLineFunctions.UpdCanceledAmountLCY_FN(Rec);
                    end;
                end else
                    Error(InvalidDataErr, FieldCaption(Rec."BET FN Canceled Quantity"));
            end;
        }
        field(5079380; "BET FN Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
            ToolTip = 'Specifies the Due Date.';
        }
        field(5079381; "BET FN Quantity To Package"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack';
            ToolTip = 'Specifies the quantity to pack.';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                "BET FN Quantity To Pkg Base" := UnitofMeasureManagementGlobal.CalcBaseQty("BET FN Quantity To Package", "Qty. per Unit of Measure");
            end;
        }
        field(5079382; "BET FN Quantity To Pkg Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack (Base)';
            ToolTip = 'Specifies the quantity to pack (Base).';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5079383; "BET FN Outstanding Qty In Whse"; Decimal)
        {

            CalcFormula = sum("Warehouse Shipment Line"."Qty. Outstanding" where("Source Type" = const(37),
                "Source Subtype" = const("1"),
                "Source No." = field("Document No."),
                "Source Line No." = field("Line No.")));
            Caption = 'Outst. Qty. in Warehouse';
            ToolTip = 'Specifies the outstanding quantity in warehouse.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ObsoleteTag = '23.0';
            ObsoleteReason = 'Removed';
            ObsoleteState = Removed;
        }
        field(5079384; "BET FN Outstd Qty In Whse Base"; Decimal)
        {

            CalcFormula = sum("Warehouse Shipment Line"."Qty. Outstanding (Base)" where("Source Type" = const(37),
                "Source Subtype" = const("1"),
                "Source No." = field("Document No."),
                "Source Line No." = field("Line No.")));
            Caption = 'Outst. Qty. in Whs. (Base)';
            ToolTip = 'Specifies the outstanding quantity in warehouse (Base).';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ObsoleteTag = '26.4';
            ObsoleteReason = 'Pending removal - Use field 5750 "Whse. Outstanding Qty. (Base) on sales line instead. Will be on BC 29.0.';
            ObsoleteState = Pending;
        }
        #region [distribution]
        field(5079385; "BET FN Block Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order Quantity';
            ToolTip = 'Specifies the Block Order Quantity.';
        }
        field(5079386; "BET FN Attached To Blk Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order No.';
            ToolTip = 'Specifies the attached Block Order No.';
            TableRelation = "Sales Line"."Document No." where("Document Type" = const(Order));
            Editable = false;
        }
        field(5079387; "BET FN Attached To Blk Ord Ln"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order Line';
            ToolTip = 'Specifies the attached Block Order Line.';
            TableRelation = "Sales Line"."Line No." where("Document Type" = const(Order),
                                                           "Document No." = field("Blanket Order No."));
            Editable = false;
        }
        #endregion [distribution]
        field(5079388; "BET FN Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the Cancel Reason Code.';
        }
        field(5079389; "BET FN Canceled Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Canceled Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Canceled Amount (LCY).';
        }
        field(5079390; "BET FN Substitute Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order No.';
            ToolTip = 'Specifies the Substitute Order No.';
            Editable = false;
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order),
                                                        "No." = field("BET FN Substitute Order No"));
        }
        field(5079391; "BET FN Substitute Order Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order Line No.';
            ToolTip = 'Specifies the Substitute Order Line No.';
            Editable = false;
        }
        field(5079392; "BET FN From Return Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order No.';
            ToolTip = 'Specifies the From Return Order No.';
            Editable = false;
            TableRelation = "Sales Header" where("Document Type" = const("Return Order"),
                                                  "No." = field("BET FN From Return Order No"));
        }
        field(5079393; "BET FN From Return Order Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order Line No.';
            ToolTip = 'Specifies the From Return Order Line No.';
            Editable = false;
        }
        field(5079394; "BET FN Last Modn User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            ToolTip = 'Specifies the User ID of the user who last modified the record.';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079395; "BET FN Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            ToolTip = 'Specifies the date when the record was last modified.';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079396; "BET FN Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            ToolTip = 'Specifies the time when the record was last modified.';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079397; "BET FN Price From Sales Inv No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. No.';
            ToolTip = 'Specifies the Sales Invoice No. from which the price is taken.';
            Editable = false;
            TableRelation = "Sales Invoice Header";
        }
        field(5079398; "BET FN Pr Frm Sales Inv Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. Line No.';
            ToolTip = 'Specifies the Sales Invoice Line No. from which the price is taken.';
            Editable = false;
            TableRelation = "Sales Invoice Line"."Line No." where("Document No." = field("BET FN Price From Sales Inv No"));
        }
        field(5079399; "BET FN Net Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount';
            ToolTip = 'Specifies the Net Outstanding Amount.';
            Editable = false;

            trigger OnValidate()
            var
                Currency: Record Currency;
            begin
                BETFNGetSalesHeader();
                Currency.InitRoundingPrecision();
                if SalesHeaderGlobal."Currency Code" <> '' then
                    "BET FN Net Outstanding Amt LCY" :=
                      Round(
                        CurrencyExchangeRateGlobal.ExchangeAmtFCYToLCY(
                          GetDate_BETFN(), "Currency Code",
                          "BET FN Net Outstanding Amount", SalesHeaderGlobal."Currency Factor"),
                        Currency."Amount Rounding Precision")
                else
                    "BET FN Net Outstanding Amt LCY" :=
                      Round("BET FN Net Outstanding Amount", Currency."Amount Rounding Precision");
            end;
        }
        field(5079400; "BET FN Net Outstanding Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            ToolTip = 'Specifies the Net Outstanding Amount (LCY).';
            Editable = false;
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

            CalcFormula = exist("Sales Comment Line" where("Document Type" = field("Document Type"),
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
            ToolTip = 'Specifies the Latest Shipment Date.';
        }
        field(5079404; "BET FN Status"; Enum "Sales Document Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            ToolTip = 'Specifies the Status of the Sales Document Line.';
            Editable = false;
        }
        field(5079405; "BET FN Priority"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            ToolTip = 'Specifies the Priority.';
        }
        #region [distribution]
        field(5079406; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
            ToolTip = 'Specifies if the sales document line is part of a Block Order.';
        }
        #endregion [distribution]
        field(5079407; "BET FN Suggested Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
            ToolTip = 'Specifies the Suggested Retail Price.';
        }
        field(5079408; "BET FN Invoice Disc Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Inv. Discount Amount (LCY)';
            ToolTip = 'Specifies the Invoice Discount Amount (LCY).';
            Editable = false;
        }
        field(5079409; "BET FN Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            ToolTip = 'Specifies the Ship-to Code.';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Sell-to Customer No."));
        }
        field(5079410; "BET FN Ship To Cntry Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            ToolTip = 'Specifies the Ship-to Country/Region Code.';
            TableRelation = "Country/Region";
        }
        field(5079411; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            ToolTip = 'Specifies the No. 2.';
            trigger OnLookup()
            var
                Item: Record Item;
                IsHandled: Boolean;
            begin
                BETFNBeforeOnLookUpNo2(Rec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                Item.Reset();
                if (Type = Type::Item) and ("No." <> '') then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    Item.Get("No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                if Page.RunModal(0, Item) = Action::LookupOK then begin
                    Validate("BET FN No 2", Item."No. 2");
                    UpdateUnitPrice(FieldNo("BET FN No 2"));
                end;
            end;

            trigger OnValidate()
            var
                Item: Record Item;
                BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                IsHandled: Boolean;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                BETFNBeforeOnValidateNo2(Rec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                if "BET FN No 2" <> '' then begin
                    Item.Reset();
                    Item.SetCurrentKey("No. 2");
                    Item.SetRange("No. 2", "BET FN No 2");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if Item.Find('-') and (Item.Next() = 0) then begin
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("No.", Item."No.");
                        UpdateUnitPrice(FieldNo("BET FN No 2"));
                        if CurrFieldNo = FieldNo("BET FN No 2") then
                            BETFNSalesLineFunctions.GetSingleFashionAttributes_FN(Rec);
                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(5079413; "BET FN Discount Amount Gs LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Gross (LCY)';
            ToolTip = 'Specifies the Discount Amount Gross (LCY).';
        }
        field(5079414; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Realized Gross Sales Price (LCY).';

            trigger OnValidate()
            var
                BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
            begin
                // [consignment]
                if (Rec."BET FN Real Gs Sales Pr LCY" <> xRec."BET FN Real Gs Sales Pr LCY") then
                    BETFNSalesLineFunctions.CalcUnitCostConsignment(Rec);
            end;
        }
        field(5079415; "BET FN Posted Whse Shpt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. No.';
            ToolTip = 'Specifies the Posted Warehouse Shipment No.';
        }
        field(5079416; "BET FN Posted Whse Shpt Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. Line No.';
            ToolTip = 'Specifies the Posted Warehouse Shipment Line No.';
        }
        field(5079417; "BET FN Return Reason Desc"; Text[100])
        {

            CalcFormula = lookup("Return Reason".Description where(Code = field("Return Reason Code")));
            Caption = 'Return Reason Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Return Reason Description.';
        }
        field(5079418; "BET FN Posted Whse Shpt No2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Geb. Warenausgangsnr.';
            ToolTip = 'Specifies the Posted Whse Shipment No. 2.';
            ObsoleteState = Removed;
            ObsoleteReason = '#19306 Pending removal - field will be removed in the future. Use Field 5079415 "BET FN Posted Whse Shpt No", references to old field also modified.';
            ObsoleteTag = '24.5';
        }
        field(5079419; "BET FN Post Whse Shpt FrtCstLn"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse.Ship.FreigtCost Line No.';
            ToolTip = 'Specifies the Warehouse Shipment Freight Cost Line No.';
        }
        field(5079420; "BET FN Quantity in Request"; Decimal)
        {
            Caption = 'Quantity in Item Request';
            ToolTip = 'Specifies the quantity in the Item Request.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        #region [intercompany]
        field(5232600; "BET FN Intercompany Source Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Company';
            ToolTip = 'Specifies the Intercompany Source Company.';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Src Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Subtype';
            ToolTip = 'Specifies the Intercompany Source Subtype.';
            Editable = false;
        }
        field(5232602; "BET FN Intercompany Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source No.';
            ToolTip = 'Specifies the Intercompany Source No.';
            Editable = false;
        }
        field(5232603; "BET FN Intercompany Src Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Line No.';
            ToolTip = 'Specifies the Intercompany Source Line No.';
            Editable = false;
        }
        #endregion [intercompany]
        #region [innercompany-posting]
        field(5232604; "BET FN Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
            ToolTip = 'Specifies if the sales line is an innercompany posting.';
        }
        #endregion [innercompany-posting]
        #region [ic-drop-shipping]
        field(5232605; "BET FN ICDS Company Name"; Text[30])
        {
            Caption = 'IC Drop Shipping Company Name';
            ToolTip = 'Specifies the Intercompany Drop Shipping Company Name.';
            DataClassification = CustomerContent;
            TableRelation = Company;
        }
        field(5232606; "BET FN ICDS Sales Doc. No."; Code[20])
        {
            Caption = 'IC Drop Shipping Sales Doc. No.';
            ToolTip = 'Specifies the Intercompany Drop Shipping Sales Document No.';
            DataClassification = CustomerContent;
        }
        field(5232607; "BET FN ICDS Sales Doc. L. No."; Integer)
        {
            Caption = 'IC Drop Shipping Sales Doc. Line No.';
            ToolTip = 'Specifies the Intercompany Drop Shipping Sales Document Line No.';
            DataClassification = CustomerContent;
        }
        field(5232608; "BET FN Purch. Return O. No."; Code[20])
        {
            Caption = 'Purchase Return Order No.';
            ToolTip = 'Specifies the Purchase Return Order No.';
            DataClassification = CustomerContent;
        }
        field(5232609; "BET FN Purch. Return O. L. No."; Integer)
        {
            Caption = 'Purchase Return Order Line No.';
            ToolTip = 'Specifies the Purchase Return Order Line No.';
            DataClassification = CustomerContent;
        }
        #endregion [ic-drop-shipping]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
            ToolTip = 'Specifies the Retail Consignment Type.';
        }
        #endregion [consignment]
        field(5407701; "BET FN Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
            DataClassification = CustomerContent;
        }
        field(5407702; "BET FN Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            ToolTip = 'Specifies the Source Subtype.';
            DataClassification = CustomerContent;
        }
        field(5407703; "BET FN Source No"; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source No.';
            DataClassification = CustomerContent;
        }
        field(5407704; "BET FN Source Line No"; Integer)
        {
            Caption = 'Source Line No.';
            ToolTip = 'Specifies the Source Line No.';
            DataClassification = CustomerContent;
        }
        field(5407705; "BET FN Source Table No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table No.';
            ToolTip = 'Specifies the Source Table No.';
        }
        field(5407706; "BET FN Source Record ID"; RecordId)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Record ID';
            ToolTip = 'Specifies the Source Record ID.';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '22.3';
        }
        field(5407707; "BET FN Source System ID"; Guid)
        {
            DataClassification = CustomerContent;
            Caption = 'Source System ID';
            ToolTip = 'Specifies the Source System ID.';
        }
        #region [return-registration]
        field(5407710; "BET FN Registered Quantity"; Decimal)
        {
            Caption = 'Registered Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how many units were registered for return.';
        }
        #endregion [return-registration]
        #region FN KBS
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {
            Caption = 'Comp. Document No.';
            ToolTip = 'Specifies the Component Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        field(5407833; "BET FN Component Prov Line No"; Integer)
        {
            Caption = 'Purch. Comp. Document Line No.';
            ToolTip = 'Specifies the Purchase Component Document Line No.';
            DataClassification = CustomerContent;
        }
        #endregion FN KBS
        field(5407834; "BET FN Qty. to Cancel"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Cancel';
            ToolTip = 'Specifies the quantity of items that remain to be canceled.';
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
                BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
                BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                IsHandled: Boolean;
                InvalidDataErr: Label 'Invalid %1.', Comment = '%1: Rec.FieldCaption("BET FN Qty. to Cancel")';
            begin
                OnBeforeOnValidateQtytoCancel_BETFN(SalesLine, IsHandled);
                if IsHandled then
                    exit;

                if Rec."BET FN Qty. to Cancel" <> 0 then begin
                    if Rec."BET FN Qty. to Cancel" < 0 then begin
                        if Abs(Rec."BET FN Qty. to Cancel") > Rec."BET FN Quantity Canceled" then
                            Error(InvalidDataErr, Rec.FieldCaption("BET FN Qty. to Cancel"));
                    end else
                        if Rec."BET FN Qty. to Cancel" > Rec."Outstanding Quantity" - Rec."Whse. Outstanding Qty." then
                            Error(InvalidDataErr, Rec.FieldCaption("BET FN Qty. to Cancel"));

                    Rec.TestField(Type, Rec.Type::Item);
                    Rec.TestField("BET FN Cancel Reason Code");

                    SalesLine := Rec;

                    BETFNCancelMgt.CreateSalesCancelEntry(Rec."Document Type",
                                                          Rec."Document No.",
                                                          Rec."Line No.",
                                                          Rec."BET FN Qty. to Cancel",
                                                          Rec."BET FN Cancel Reason Code");

                    Rec.Validate(Quantity, Rec.Quantity - Rec."BET FN Qty. to Cancel");

                    if Rec."BET FN Block Order" then
                        Rec."BET FN Block Order Quantity" := Rec."BET FN Block Order Quantity" - Rec."BET FN Qty. to Cancel";

                    Rec.Validate("Unit Price", SalesLine."Unit Price");
                    Rec.Validate("Line Discount %", SalesLine."Line Discount %");

                    Rec."BET FN Quantity Canceled" := Rec."BET FN Quantity Canceled" + Rec."BET FN Qty. to Cancel";
                    Rec."BET FN Canceled" := Rec."BET FN Quantity Canceled" <> 0;
                    BETFNSalesLineFunctions.UpdateCanceledAmounts(Rec);
                end;

                Rec."BET FN Qty. to Cancel" := 0;
                Rec."BET FN Cancel Reason Code" := '';

                OnAfterOnValidateQtytoCancel_BETFN(SalesLine);
            end;
        }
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
        key("BET FN Key2"; "Document No.", "Line No.", "Document Type")
        {
        }
        key("BET FN Key3"; "No.", "Variant Code", "Location Code", "Document Type", Type, "Document No.", "Drop Shipment", "Shipment Date", "Line No.")
        {
        }
        key(BETFNKey4; "Bill-to Customer No.", "Currency Code", "Document Type", "Document No.", "Line No.")
        {
            Enabled = false;
            SumIndexFields = "Outstanding Amount", "Shipped Not Invoiced", "Outstanding Amount (LCY)", "Shipped Not Invoiced (LCY)", "Return Rcd. Not Invd. (LCY)", "Prepmt. Amount Inv. (LCY)", "Prepmt. VAT Amount Inv. (LCY)";
            ObsoleteState = Pending;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "BETFNKey5" instead.';
            ObsoleteTag = '25.1';
        }
        key(BETFNKey5; "Bill-to Customer No.", "Currency Code", "Document No.", "Document Type", "Line No.")
        {
            IncludedFields = "Outstanding Amount", "Shipped Not Invoiced", "Outstanding Amount (LCY)", "Shipped Not Invoiced (LCY)", "Return Rcd. Not Invd. (LCY)", "Prepmt. Amount Inv. (LCY)", "Prepmt. VAT Amount Inv. (LCY)";
        }
        key("BET FN Key7"; "Blanket Order No.", "Blanket Order Line No.", "Document Type")
        {
        }

        key("BET FN Key9"; "Shipment No.", "Shipment Line No.", "Document Type", "Document No.", "Line No.")
        {
        }
        key(BETFNKey11; "Sell-to Customer No.", "Shipment No.", "Document Type", "Document No.", "Line No.")
        {
            Enabled = false;
            SumIndexFields = "Outstanding Amount (LCY)";
            ObsoleteState = Pending;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "BETFNKey12" instead.';
            ObsoleteTag = '25.1';
        }
        key(BETFNKey12; "Sell-to Customer No.", "Shipment No.", "Document No.", "Document Type", "Line No.")
        {
            IncludedFields = "Outstanding Amount (LCY)";
        }
        key("BET FN Key15"; "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Lot Code")
        {
        }

        key("BET FN Key18"; "BET FN Order Type Variable", "BET FN Status", "BET FN Block Order", "BET FN Priority", "BET FN Order Date")
        {
        }

        key("BET FN Key23"; "BET FN EAN Code")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by "BET FN Key28". Switch to the new key immediately.';
            ObsoleteTag = '26.3';
        }
        key(BETFNKey24; "Sell-to Customer No.", Type, "Shipment Date", "Document Type", "Document No.", "Line No.")
        {
            IncludedFields = "Outstanding Quantity", "Shipped Not Invoiced", "Quantity Shipped";
        }
        key("BET FN Key25"; "Attached to Line No.", "Line No.")
        {
        }
        key("BET FN Key26"; "Purchase Order No.", "Purch. Order Line No.")
        {
        }
        #region [multi-channel]
        key("BET FN Key27"; "BET FN Posted Whse Shpt No", "BET FN Posted Whse Shpt Ln No")
        {
        }
        #endregion [multi-channel]
        key("BET FN Key28"; "BET FN GTIN Code")
        {
        }
    }

    var
        CurrencyGlobal: Record Currency;
        CurrencyExchangeRateGlobal: Record "Currency Exchange Rate";
        SalesHeaderGlobal: Record "Sales Header";
        UnitofMeasureManagementGlobal: Codeunit "Unit of Measure Management";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";

    /// <summary>
    /// BETFNGetSalesHeader.
    /// </summary>
    procedure BETFNGetSalesHeader()
    begin
        GetSalesHeader(SalesHeaderGlobal, CurrencyGlobal);
    end;

    /// <summary>
    /// BETFNGetSalesHeader.
    /// </summary>
    /// <param name="OutSalesHeader">VAR Record "Sales Header".</param>
    /// <param name="OutCurrency">VAR Record Currency.</param>
    procedure BETFNGetSalesHeader(var OutSalesHeader: Record "Sales Header"; var OutCurrency: Record Currency)
    begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension        
        TestField("Document No.");
        if ("Document Type" <> SalesHeaderGlobal."Document Type") or ("Document No." <> SalesHeaderGlobal."No.") then begin
            SalesHeaderGlobal.Get("Document Type", "Document No.");
            if SalesHeaderGlobal."Currency Code" = '' then
                CurrencyGlobal.InitRoundingPrecision()
            else begin
                SalesHeaderGlobal.TestField("Currency Factor");
                CurrencyGlobal.Get(SalesHeaderGlobal."Currency Code");
                CurrencyGlobal.TestField("Amount Rounding Precision");
            end;
        end;
        OutSalesHeader := SalesHeaderGlobal;
        OutCurrency := CurrencyGlobal;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension        
    end;

    local procedure GetDate_BETFN(): Date
    begin
        GetSalesHeader();
        if SalesHeaderGlobal."Posting Date" <> 0D then
            exit(SalesHeaderGlobal."Posting Date");
        exit(WorkDate());
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNBeforeOnLookUpNo2(var SalesLine: Record "Sales Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNBeforeOnValidateNo2(var SalesLine: Record "Sales Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidateLotCode(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidateLotQuantity(var SalesLine: Record "Sales Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnValidateQtytoCancel_BETFN(SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterOnValidateQtytoCancel_BETFN(SalesLine: Record "Sales Line")
    begin
    end;
}
