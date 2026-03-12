/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232571 "BET FN Purchase Line Ext" extends "Purchase Line"
{
    fields
    {
        field(5079202; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            ToolTip = 'Specifies the Amount (LCY).';
            Editable = false;
        }
        field(5079203; "BET FN Original Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Original Quantity';
            ToolTip = 'Specifies the Original Quantity ordered on the purchase line. Set on Release or Split Order';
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
                        GetItem_BETFN(Item, "No.");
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
                if (Type = Type::Item) then
                    if ("No." <> '') then begin
                        GetItem_BETFN(Item, "No.");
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
            TableRelation = if (Type = const(Item), "No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."))
            else if (Type = const(Item), "No." = filter(= '')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                PurchaseHeader: Record "Purchase Header";
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                xVarCode: Code[10];
            begin
                if (xRec."BET FN Size Run" <> "BET FN Size Run") and ("BET FN Size Run" <> '') then
                    TestField("BET FN Size", '');

                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Purchase Line", xRec, Rec, FieldNo("BET FN Size Run"));

                // Set size run, size and colour or variant code
                xVarCode := "Variant Code";
                GetPurchHeader_BETFN(PurchaseHeader, Rec);
                BETFNPurchaseLineFunctions.VerifyFashionAttributes_FN(Rec, PurchaseHeader, FieldNo("BET FN Size Run"));

                // run price calculation
                if xVarCode <> "Variant Code" then
                    UpdateDirectUnitCost(FieldNo("BET FN Size Run"));
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnLookup()
            var
                BETFNSizesAssigned: Record "BET FN Sizes Assigned";
                ItemVariant: Record "Item Variant";
                Vendor: Record Vendor;
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                Vendor.Get("Buy-from Vendor No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                if Vendor."BET FN Purch Only Allowd Vrnts" then begin
                    ItemVariant.Reset();
                    ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                    ItemVariant.SetRange("Item No.", "No.");
                    ItemVariant.SetRange("BET FN Size Run", "BET FN Size Run");
                    ItemVariant.SetRange("BET FN Colour", "BET FN Colour");

                    if Type = Type::Item then
                        if Page.RunModal(Page::"Item Variants", ItemVariant) = Action::LookupOK then
                            Validate("BET FN Size", ItemVariant."BET FN Size");
                end else
                    if "BET FN Size Run" <> '' then begin
                        BETFNSizesAssigned.Reset();
                        BETFNSizesAssigned.SetRange("Size Run", "BET FN Size Run");

                        if Page.RunModal(Page::"BET FN Sizes Assigned", BETFNSizesAssigned) = Action::LookupOK then
                            Validate("BET FN Size", BETFNSizesAssigned.Size);
                    end;
            end;

            trigger OnValidate()
            var
                PurchaseHeader: Record "Purchase Header";
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                xVarCode: Code[10];
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Purchase Line", xRec, Rec, FieldNo("BET FN Size"));

                // Set size run, size and colour or variant code
                GetPurchHeader_BETFN(PurchaseHeader, Rec);
                xVarCode := "Variant Code";
                BETFNPurchaseLineFunctions.VerifyFashionAttributes_FN(Rec, PurchaseHeader, FieldNo("BET FN Size"));

                // run price calculation
                if xVarCode <> "Variant Code" then
                    UpdateDirectUnitCost(FieldNo("BET FN Size"));
            end;
        }
        field(5079214; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
            trigger OnValidate()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                BETFNStatisticColour: Record "BET FN Statistic Colour";
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Source for Colour Description" = BETFNFashionSetup."Source for Colour Description"::"Statistic Colour" then
                    if "BET FN Statistic Colour Code" <> '' then begin
                        BETFNStatisticColour.Get("BET FN Statistic Colour Code");
                        "BET FN Colour Description" := BETFNStatisticColour.Description;
                    end else
                        "BET FN Colour Description" := '';
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                        
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = if ("No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."))
            else
            if ("No." = filter('')) "BET FN Colour".Code;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                PurchaseHeader: Record "Purchase Header";
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                xVarCode: Code[10];
            begin
                if (CurrFieldNo = FieldNo("BET FN Colour")) and ("BET FN Colour" <> xRec."BET FN Colour") then
                    BETFNPurchaseLineFunctions.ColourMgmt_FN(Rec);

                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Purchase Line", xRec, Rec, FieldNo("BET FN Colour"));

                // Set size run, size and colour or variant code
                xVarCode := "Variant Code";
                GetPurchHeader_BETFN(PurchaseHeader, Rec);
                BETFNPurchaseLineFunctions.VerifyFashionAttributes_FN(Rec, PurchaseHeader, FieldNo("BET FN Colour"));

                // run price calculation
                if xVarCode <> "Variant Code" then
                    UpdateDirectUnitCost(FieldNo("BET FN Colour"));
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
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                LotCodeChangeNotAllowedErr: Label 'Changing Lot Code is not allowed.';
                IsHandled: Boolean;
            begin
                IsHandled := false;
                OnBeforeValidateLotCode_BETFN(Rec, xRec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                if "BET FN Lot Code" <> '' then begin
                    TestField(Type, Type::Item);
                    TestField("No.");
                end;
                if (xRec."BET FN Lot Code" <> '') and ("BET FN Lot Code" = '') then begin
                    "BET FN Lot Quantity" := 0;
                    "BET FN Lot Quantity Base" := 0;
                    BETFNPurchaseLineFunctions.RemoveLotCode_FN(xRec);
                end;

                if "BET FN Lot Code" <> '' then
                    if "BET FN Size" = '' then
                        BETFNPurchaseLineFunctions.ExplodeLot_FN(Rec)
                    else
                        Error(LotCodeChangeNotAllowedErr);
            end;
        }
        field(5079218; "BET FN Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 3;
            MinValue = 1;
            ToolTip = 'Specifies the Lot Quantity.';
            trigger OnValidate()
            var
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                IsHandled: Boolean;
            begin
                IsHandled := false;
                OnBeforeValidateLotQuantity_BETFN(Rec, xRec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                BETFNPurchaseLineFunctions.UpdateLotQuantity_FN(Rec);
            end;
        }
        field(5079219; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = true;
            ToolTip = 'Specifies the Colour Description.';
            trigger OnValidate()
            var
                BETFNColoursAssigned: Record "BET FN Colours Assigned";
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension                
                if ("Document Type" <> "Document Type"::Order)
                  or (Type <> Type::Item)
                  or (not BETFNPurchaseLineFunctions.CheckItemExists_FN(Rec))
                then
                    exit;

                if "BET FN Colour Description" <> xRec."BET FN Colour Description" then
                    if BETFNColoursAssigned.Get("No.", "BET FN Colour") then begin
                        BETFNColoursAssigned."Colour Description" := "BET FN Colour Description";
                        BETFNColoursAssigned.Modify();
                    end;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                    
            end;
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
                PurchaseLine: Record "Purchase Line";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Purchase Line", xRec, Rec, FieldNo("BET FN EAN Code"));

                TestField(Type, Type::Item);
                if ("BET FN EAN Code" <> '') and ("BET FN EAN Code" <> xRec."BET FN EAN Code") then begin
#pragma warning disable AL0432                    
                    BETFNFashionCheckMgt.CheckEANCode("BET FN EAN Code", true);
#pragma warning restore AL0432
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    BETFNEAN.Get("BET FN EAN Code");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                    case BETFNEAN."EAN Type" of
                        BETFNEAN."EAN Type"::"Item Variant":
                            begin
                                PurchaseLine := Rec;
                                Validate("No.", BETFNEAN."Item No.");
                                Validate("Variant Code", BETFNEAN."Variant Code");
                                UpdateDirectUnitCost(FieldNo("BET FN EAN Code"));
                                "BET FN EAN Code" := PurchaseLine."BET FN EAN Code";

                            end;
                        BETFNEAN."EAN Type"::Lot:
                            begin
                                Validate("No.", BETFNEAN."Item No.");
                                Validate("BET FN Lot Code", BETFNEAN."Lot Code");
                            end;
                    end;
                end;
            end;
        }
        field(5079222; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = if (Type = const(Item), "No." = filter(<> '')) "Item Reference"."Reference No." where("Item No." = field("No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"))
            else if (Type = const(Item), "No." = filter(= '')) "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));

            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';

            trigger OnValidate()
            var
                ItemReference: Record "Item Reference";
                PurchaseLine: Record "Purchase Line";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
                BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
            begin
                // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
                BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Purchase Line", xRec, Rec, FieldNo("BET FN GTIN Code"));

                Rec.TestField(Type, Rec.Type::Item);
                if (Rec."BET FN GTIN Code" <> '') and (Rec."BET FN GTIN Code" <> xRec."BET FN GTIN Code") then begin
                    BETFNFashionCheckMgt.CheckGTINCode(Rec."BET FN GTIN Code", true);

                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Rec."BET FN GTIN Code");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    ItemReference.FindFirst();  // must exist
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension

                    case ItemReference."Reference Type" of
                        "Item Reference Type"::"BET FN GTIN":
                            begin
                                PurchaseLine := Rec;
                                Rec.Validate("No.", ItemReference."Item No.");
                                Rec.Validate("Variant Code", ItemReference."Variant Code");
                                Rec.UpdateDirectUnitCost(Rec.FieldNo("BET FN GTIN Code"));
                                Rec."BET FN GTIN Code" := PurchaseLine."BET FN GTIN Code";

                            end;

                        "Item Reference Type"::"BET FN Lot GTIN":
                            begin
                                Rec.Validate("No.", ItemReference."Item No.");
                                Rec.Validate("BET FN Lot Code", ItemReference."Reference Type No.");
                            end;
                    end;
                end;
            end;
        }

        field(5079221; "BET FN Lot Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            ToolTip = 'Specifies the Lot Quantity (Base).';
        }
        field(5079227; "BET FN Advertised Quantity"; Decimal)
        {
            CalcFormula = sum("Warehouse Receipt Line"."Qty. to Receive" where("Source Type" = const(39),
                "Source Subtype" = const("1"),
                "Source No." = field("Document No."),
                "Source Line No." = field("Line No.")));

            Caption = 'Advertised Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Advertised Quantity.';
        }
        field(5079228; "BET FN Quantity To Overship"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to overship';
            DecimalPlaces = 0 : 3;
            ObsoleteState = Removed;
            ObsoleteReason = '#30848 Removed - field will be replaced wih field Over-Receipt Quantity.';
            ObsoleteTag = '23.5';
            ToolTip = 'Specifies the Qty. to overship.';
        }
        field(5079229; "BET FN Quantity Overshipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. overshipped';
            DecimalPlaces = 0 : 3;
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#30848 Removed - field will be replaced wih field Over-Receipt Quantity.';
            ObsoleteTag = '23.5';
            ToolTip = 'Specifies the overshipped quantity.';
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(5079231; "BET FN Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            TableRelation = "BET FN Sales Zone";
            ToolTip = 'Specifies the Sales Zone.';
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
            ToolTip = 'Specifies the Order Season.';
            trigger OnValidate()
            begin
                if (Type = Type::Item) and ("No." = '') then
                    "BET FN Season" := "BET FN Order Season";
            end;
        }
        field(5079257; "BET FN Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
            ToolTip = 'Specifies the Season Type.';
        }
        field(5079260; "BET FN Cancel Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Posting';
            ToolTip = 'Specifies if the purchase document line should be canceled.';
        }
        field(5079261; "BET FN Canceled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
            ToolTip = 'Specifies if the record is canceled.';
            trigger OnValidate()
            begin
                if Rec."BET FN Canceled" then begin
                    Rec.CalcFields("BET FN Outstanding Qty In Whse");
                    if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                        Rec.Validate("BET FN Canceled Quantity", Rec."BET FN Canceled Quantity" + Rec."Outstanding Quantity" - Rec."BET FN Outstanding Qty In Whse")
                    else
                        Rec.Validate("BET FN Qty. to Cancel", Rec."Outstanding Quantity" - Rec."BET FN Outstanding Qty In Whse");
                end else
                    if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                        Rec.Validate("BET FN Canceled Quantity", 0)
                    else
                        Rec.Validate("BET FN Qty. to Cancel", -Rec."BET FN Quantity Canceled");
            end;
        }
        field(5079262; "BET FN Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Date';
            Editable = false;
            ToolTip = 'Specifies the Cancel Date.';
        }
        field(5079263; "BET FN Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the canceled quantity.';
            trigger OnValidate()
            var
                PurchaseLine: Record "Purchase Line";
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                DecimalBuffer: Decimal;
                InvalidErr: Label 'Invalid %1.', Comment = '%1';
            begin
                if ("BET FN Canceled Quantity" >= 0) and ("BET FN Canceled Quantity" <= ("Outstanding Quantity" + xRec."BET FN Canceled Quantity")) then begin
                    DecimalBuffer := "BET FN Canceled Quantity" - xRec."BET FN Canceled Quantity";

                    PurchaseLine := Rec;
                    Validate(Quantity, Quantity - DecimalBuffer);

                    Validate("Direct Unit Cost", PurchaseLine."Direct Unit Cost");
                    Validate("Line Discount %", PurchaseLine."Line Discount %");

                    if "BET FN Canceled Quantity" = 0 then begin
                        "BET FN Cancel Date" := 0D;
                        "BET FN Cancel User" := '';
                        "BET FN Canceled" := false;
                        "BET FN Cancel Reason Code" := '';
                        BETFNPurchaseLineFunctions.UpdCanceledAmountLCY_FN(Rec);
                    end else begin
                        "BET FN Cancel Date" := WorkDate();
                        "BET FN Cancel User" := BETFNHelpersGeneral.ReturnUserId();
                        "BET FN Canceled" := true;
                        BETFNPurchaseLineFunctions.UpdCanceledAmountLCY_FN(Rec);
                    end;
                end else
                    Error(InvalidErr, FieldCaption("BET FN Canceled Quantity"));
            end;
        }
        field(5079264; "BET FN Cancel User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel User';
            ToolTip = 'Specifies the User that canceled purchase document line.';
            Editable = false;
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            TableRelation = "BET FN Brands Assigned"."Brand Code" where("Vendor No." = field("Buy-from Vendor No."));
            ToolTip = 'Specifies the Brand.';
        }
        field(5079267; "BET FN Vendor Order No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Order No.';
            ToolTip = 'Specifies the Vendor Order No.';
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            ToolTip = 'Specifies the Order Type (variable).';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Code';
            ToolTip = 'Specifies the Division Code.';
            TableRelation = "BET FN Division";

            trigger OnValidate()
            begin
                if "BET FN Division" = '' then begin
                    "BET FN Main Waregroup" := '';
                    Validate("Item Category Code", '');
                end;
            end;
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            ToolTip = 'Specifies the Main Waregroup Code.';
            Editable = false;
            TableRelation = if ("BET FN Division" = filter(<> '')) "BET FN Main Waregroup" where(Division = field("BET FN Division"))
            else
            if ("BET FN Division" = filter(= '')) "BET FN Main Waregroup";

            trigger OnValidate()
            begin
                if "BET FN Main Waregroup" = '' then
                    Validate("Item Category Code", '');
            end;
        }
        field(5079282; "BET FN Campaign No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign';
            TableRelation = Campaign;
            ToolTip = 'Specifies the Campaign No.';
        }
        field(5079305; "BET FN Assigned Order Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order Line No.';
            ToolTip = 'Specifies the Assigned Order Line No.';
        }
        field(5079306; "BET FN Attached To Item Line"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Item';
            ToolTip = 'Specifies the attached Item Line.';
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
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
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Gross Sales Price (LCY).';
            trigger OnValidate()
            var
                VATPostingSetup: Record "VAT Posting Setup";
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                CanNotBeNegativeErr: Label '%1 can not be negative.', Comment = '%1';
            begin
                if "BET FN Gross Sales Price LCY" < 0 then
                    Error(CanNotBeNegativeErr, FieldCaption("BET FN Gross Sales Price LCY"));
                if (Type = Type::Item) then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if VATPostingSetup.Get("VAT Bus. Posting Group", "VAT Prod. Posting Group") then begin
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        if VATPostingSetup."VAT Calculation Type" = VATPostingSetup."VAT Calculation Type"::"Normal VAT" then
                            "Unit Price (LCY)" := Round("BET FN Gross Sales Price LCY" / (1 + VATPostingSetup."VAT %" / 100), 0.00001);
                        UpdateAmounts();
                        if Type = Type::Item then
                            BETFNPurchaseLineFunctions.CalculateProfit_FN(Rec);
                        "BET FN Label Price LCY" := "BET FN Gross Sales Price LCY";
                    end;

                if CurrFieldNo <> Rec.FieldNo("Direct Unit Cost") then
                    BETFNPurchaseLineFunctions.CalcUnitCostConsignment(Rec);
            end;
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            ToolTip = 'Specifies the Fashion Dimension 1 Code.';
            TableRelation = "BET FN Fashion Dimension 1";
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            ToolTip = 'Specifies the Fashion Dimension 2 Code.';
            TableRelation = "BET FN Fashion Dimension 2";
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            ToolTip = 'Specifies the Fashion Dimension 3 Code.';
            TableRelation = "BET FN Fashion Dimension 3";
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            ToolTip = 'Specifies the Fashion Dimension 4 Code.';
            TableRelation = "BET FN Fashion Dimension 4";
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            ToolTip = 'Specifies the Fashion Dimension 5 Code.';
            TableRelation = "BET FN Fashion Dimension 5";
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            ToolTip = 'Specifies the Fashion Dimension 6 Code.';
            TableRelation = "BET FN Fashion Dimension 6";
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            ToolTip = 'Specifies the Fashion Dimension 7 Code.';
            TableRelation = "BET FN Fashion Dimension 7";
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            ToolTip = 'Specifies the Fashion Dimension 8 Code.';
            TableRelation = "BET FN Fashion Dimension 8";
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            ToolTip = 'Specifies the Fashion Dimension 9 Code.';
            TableRelation = "BET FN Fashion Dimension 9";
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            ToolTip = 'Specifies the Fashion Dimension 10 Code.';
            TableRelation = "BET FN Fashion Dimension 10";
        }
        #region [commission]
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            ToolTip = 'Specifies the Agent No.';
            TableRelation = "BET FN Agent";

            trigger OnValidate()
            var
                BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
            begin
                Clear(BETFNCommissionMgt);
                BETFNCommissionMgt.CreatePurchaseCommissionLines(Rec);
            end;
        }
        field(5079362; "BET FN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            ToolTip = 'Specifies the Commission Code.';
            TableRelation = "BET FN Commission";

            trigger OnValidate()
            var
                BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
            begin
                Clear(BETFNCommissionMgt);
                BETFNCommissionMgt.UpdatePurchaseCommissionLines(CopyStr(FieldCaption("BET FN Commission Code"), 1, 100), Rec);  // [commission]
            end;
        }
        field(5079363; "BET FN No Of Commission Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Document Commission Ln" where(Type = const(Purchase),
                "Document Type" = field("Document Type"),
                "Document No." = field("Document No."),
                "Document Line No." = field("Line No.")));
            Caption = 'No. of Commission Lines';
            ToolTip = 'Specifies the number of Commission Lines.';
            Editable = false;
            FieldClass = FlowField;
        }
        #endregion [commission]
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
        field(5079367; "BET FN Order Proposal No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            ToolTip = 'Specifies the Order Proposal No.';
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
            ToolTip = 'Specifies the Net Outstanding Amount.';
            Editable = false;

            trigger OnValidate()
            var
                Currency: Record Currency;
                CurrencyExchangeRate: Record "Currency Exchange Rate";
                PurchaseHeader: Record "Purchase Header";
            begin
                GetPurchHeader_BETFN(PurchaseHeader, Rec);
                Currency.InitRoundingPrecision();
                if PurchaseHeader."Currency Code" <> '' then
                    "BET FN Net Outstanding Amt LCY" :=
                      Round(
                        CurrencyExchangeRate.ExchangeAmtFCYToLCY(
                          GetDate(), "Currency Code",
                          "BET FN Net Outstanding Amount", PurchaseHeader."Currency Factor"),
                        Currency."Amount Rounding Precision")
                else
                    "BET FN Net Outstanding Amt LCY" :=
                      Round("BET FN Net Outstanding Amount", Currency."Amount Rounding Precision");
            end;
        }
        field(5079371; "BET FN Net Outstanding Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            ToolTip = 'Specifies the Net Outstanding Amount (LCY).';
            Editable = false;
        }
        field(5079372; "BET FN Gross Sales Profit Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 1 : 1;
            Editable = false;
            ToolTip = 'Specifies the Gross Sales Profit %.';
        }
        field(5079373; "BET FN Outstd Gs Sales Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Gross Sales Amount';
            ToolTip = 'Specifies the Outstanding Gross Sales Amount.';
        }
        field(5079374; "BET FN Outstd Gs Sales Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outst. Gross Sales Amt. (LCY)';
            ToolTip = 'Specifies the Outstanding Gross Sales Amount (LCY).';
        }
        field(5079379; "BET FN Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            ToolTip = 'Specifies the Purchaser Code.';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079380; "BET FN Purchase Matrix"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Matrix';
            ToolTip = 'Specifies if the purchase line is a matrix line.';
        }
        field(5079381; "BET FN Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
            ToolTip = 'Specifies the Due Date.';
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
            ToolTip = 'Specifies the Purchase Type.';
        }
        field(5079383; "BET FN Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the Cancel Reason Code.';
        }
        field(5079384; "BET FN Canceled Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Canceled Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the value of the Canceled Amount (LCY) field.';
        }
        field(5079385; "BET FN Status"; Enum "Purchase Document Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            ToolTip = 'Specifies the Status.';
        }
        field(5079386; "BET FN Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            ToolTip = 'Specifies the "Shipment Date Ex Work".';
            trigger OnValidate()
            var
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
            begin
                if (CurrFieldNo = FieldNo("BET FN Shipment Date Ex Work")) and ("BET FN Shipment Date Ex Work" <> 0D) then
                    BETFNPurchaseLineFunctions.CalcLeadTime_FN(Rec, FieldNo("BET FN Shipment Date Ex Work"));
            end;
        }
        field(5079387; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            ToolTip = 'Specifies the No. 2.';
            trigger OnLookup()
            var
                Item: Record Item;
            begin
                Item.Reset();
                if (Type = Type::Item) and ("No." <> '') then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    Item.Get("No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                if Page.RunModal(0, Item) = Action::LookupOK then begin
                    Validate("BET FN No 2", Item."No. 2");
                    UpdateDirectUnitCost(FieldNo("BET FN No 2"));
                end;
            end;

            trigger OnValidate()
            var
                Item: Record Item;
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "BET FN No 2" <> '' then begin
                    Item.Reset();
                    Item.SetCurrentKey("No. 2");
                    Item.SetRange("No. 2", "BET FN No 2");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if Item.Find('-') and (Item.Next() = 0) then begin
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("No.", Item."No.");
                        UpdateDirectUnitCost(FieldNo("BET FN No 2"));

                        if CurrFieldNo = FieldNo("BET FN No 2") then
                            BETFNPurchaseLineFunctions.GetSingleFashionAttributes_FN(Rec);

                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(5079388; "BET FN Created From Advc Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice Line No.';
            ToolTip = 'Specifies the Created From Advice Line No.';
        }
        field(5079389; "BET FN Created From Advice No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice No.';
            ToolTip = 'Specifies the Created From Advice No.';
        }
        field(5079390; "BET FN Sales Order No Ord Prop"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No. Order Proposal';
            ToolTip = 'Specifies the Sales Order No. Order Proposal.';
            Editable = false;
            TableRelation = if ("Drop Shipment" = const(true)) "Sales Header"."No." where("Document Type" = const(Order));

            trigger OnValidate()
            var
                PurchLineReserve: Codeunit "Purch. Line-Reserve";
                PurchasesWarehouseMgt: Codeunit "Purchases Warehouse Mgt.";
            begin
                if (xRec."Sales Order No." <> "Sales Order No.") and (Quantity <> 0) then begin
                    PurchLineReserve.VerifyChange(Rec, xRec);
                    PurchasesWarehouseMgt.PurchaseLineVerifyChange(Rec, xRec);
                end;
            end;
        }
        field(5079391; "BET FN Sales Ord LnNo OrdPrpsl"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Line No. Order Proposal';
            ToolTip = 'Specifies the Sales Order Line No. Order Proposal.';
            Editable = false;
            TableRelation = if ("Drop Shipment" = const(true)) "Sales Line"."Line No." where("Document Type" = const(Order),
                                                                                            "Document No." = field("Sales Order No."));

            trigger OnValidate()
            var
                PurchLineReserve: Codeunit "Purch. Line-Reserve";
                PurchasesWarehouseMgt: Codeunit "Purchases Warehouse Mgt.";
            begin
                if (xRec."Sales Order Line No." <> "Sales Order Line No.") and (Quantity <> 0) then begin
                    PurchLineReserve.VerifyChange(Rec, xRec);
                    PurchasesWarehouseMgt.PurchaseLineVerifyChange(Rec, xRec);
                end;
            end;
        }
        field(5079392; "BET FN Outstanding Qty In Whse"; Decimal)
        {

            CalcFormula = sum("Warehouse Receipt Line"."Qty. Outstanding" where("Source Type" = const(39),
                "Source Subtype" = const("1"),
                "Source No." = field("Document No."),
                "Source Line No." = field("Line No.")));
            Caption = 'Outst. Qty. in Warehouse';
            ToolTip = 'Specifies the Outstanding Quantity in Warehouse.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079393; "BET FN Posted Whse Rcpt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt No.';
            ToolTip = 'Specifies the Posted Warehouse Receipt No.';
            Enabled = false;
        }
        field(5079394; "BET FN Posted Whse Rcpt Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt Line No.';
            ToolTip = 'Specifies the Posted Warehouse Receipt Line No.';
            Enabled = false;
        }
        field(5079395; "BET FN Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Editable = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" where("Vendor No." = field("Buy-from Vendor No."));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Vendor Colour Code.';
            trigger OnValidate()
            var
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
            begin
                if (CurrFieldNo = FieldNo("BET FN Vendor Colour Code")) and ("BET FN Vendor Colour Code" <> xRec."BET FN Vendor Colour Code") then
                    BETFNPurchaseLineFunctions.VendorColourMgmt_FN(Rec, CurrFieldNo);
            end;
        }
        field(5079396; "BET FN Vendor Colour Desc"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            ToolTip = 'Specifies the Vendor Colour Description.';
            trigger OnValidate()
            var
                BETFNVendorColour: Record "BET FN Vendor Colour";
                BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
                Vendor: Record Vendor;
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
            begin
                if ("Document Type" <> "Document Type"::Order)
                  or (Type <> Type::Item)
                  or (not BETFNPurchaseLineFunctions.CheckItemExists_FN(Rec))
                then
                    exit;

                if "BET FN Vendor Colour Desc" <> xRec."BET FN Vendor Colour Desc" then begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    Vendor.Get("Buy-from Vendor No.");
                    if Vendor."BET FN Unified Vend Colour Lt" then
                        if BETFNVendorColour.Get("Buy-from Vendor No.", "BET FN Vendor Colour Code") then begin
                            BETFNVendorColour."Vendor Colour Description 2" := "BET FN Vendor Colour Desc";
                            BETFNVendorColour.Modify();
                        end;
                    if BETFNVendorColoursAssigned.Get("No.", "BET FN Colour", "Buy-from Vendor No.", "BET FN Vendor Colour Code") then begin
                        BETFNVendorColoursAssigned."Vendor Colour Description" := "BET FN Vendor Colour Desc";
                        BETFNVendorColoursAssigned.Modify();
                    end;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                    
                end;
            end;
        }
        field(5079200; "BET FN Vendor Item No."; Text[50])
        {
            Caption = 'BET FN Vendor Item No.';
            DataClassification = CustomerContent;
            ObsoleteState = Removed;
            ObsoleteReason = '#25694 Pending removal - field will be removed in future updates. Use field "Vendor Item No." instead.';
            ObsoleteTag = '21.4';
        }

        #region [intercompany]
        field(5232600; "BET FN Intercompany Dest Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            ToolTip = 'Specifies the Intercompany Destination Company.';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Dest Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            ToolTip = 'Specifies the Intercompany Destination Subtype.';
            Editable = false;
        }
        field(5232602; "BET FN Intercompany Dest No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            ToolTip = 'Specifies the Intercompany Destination No.';
            Editable = false;
        }
        field(5232603; "BET FN Intercompany Dest Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Line No.';
            ToolTip = 'Specifies the Intercompany Destination Line No.';
            Editable = false;
        }
        field(5232604; "BET FN Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            ToolTip = 'Specifies the Shipment No.';
            Editable = false;
        }
        field(5232605; "BET FN Shipment Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Line No.';
            ToolTip = 'Specifies the Shipment Line No.';
            Editable = false;
        }
        field(5232606; "BET FN Posted Sales Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. No.';
            ToolTip = 'Specifies the Posted Sales Document No.';
            Editable = false;
        }
        field(5232607; "BET FN Posted Sales Doc Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. Line No.';
            ToolTip = 'Specifies the Posted Sales Document Line No.';
            Editable = false;
        }
        #endregion [intercompany]
        #region [innercompany-posting]
        field(5232608; "BET FN Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
            ToolTip = 'Specifies if the purchase line is an innercompany posting.';
        }
        #endregion [innercompany-posting]
        #region [ic-drop-shipping]
        field(5232609; "BET FN Sales Return O. No."; Code[20])
        {
            Caption = 'Sales Return Order No.';
            ToolTip = 'Specifies the Sales Return Order No.';
            DataClassification = CustomerContent;
        }
        field(5232610; "BET FN Sales Return O. L. No."; Integer)
        {
            Caption = 'Sales Return Order Line No.';
            ToolTip = 'Specifies the Sales Return Order Line No.';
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
        field(5407701; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
        }
        field(5407702; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(5407703; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source No.';
        }
        field(5407704; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
            ToolTip = 'Specifies the Source Line No.';
        }
        field(5407705; "BET FN Source Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Entry No.';
            ToolTip = 'Specifies the Source Entry No.';
        }
        field(5407706; "BET FN Phys. Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory';
            ToolTip = 'Specifies if the purchase line is related to a physical inventory.';
            Editable = false;
        }
        field(5407707; "BET FN Phys. Inv. Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Doc. No.';
            ToolTip = 'Specifies the Physical Inventory Document No.';
            Editable = false;
        }
        field(5407708; "BET FN Phys. Qty. (Calculated)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. (Calculated)';
            ToolTip = 'Specifies the quantity calculated for the physical inventory.';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5407709; "BET FN Phys. Qty. (Phys. Inv.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. (Phys. Inventory)';
            ToolTip = 'Specifies the quantity from the physical inventory.';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5407710; "BET FN Freight Charge Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Charge Line';
            ToolTip = 'Specifies if the purchase line is a freight charge line.';
        }
        field(5407711; "BET FN IN INVOICE Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN INVOIC Qty.';
            ToolTip = 'Specifies the IN INVOIC Quantity.';
            DecimalPlaces = 0 : 5;
        }
        field(5407712; "BET FN Diff Qty IN INVOIC"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference Qty. IN INVOIC';
            ToolTip = 'Specifies the Difference Quantity IN INVOIC.';
            DecimalPlaces = 0 : 5;
        }
        field(5407713; "BET FN IN INVOICE Dir Ut Cst"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'IN INVOIC Direct Unit Cost';
            ToolTip = 'Specifies the IN INVOIC Direct Unit Cost.';
        }
        field(5407714; "BET FN IN INVOICE Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'IN INVOIC Amount';
            ToolTip = 'Specifies the IN INVOIC Amount.';
        }
        field(5407715; "BET FN Diff Amt IN INVOIC"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference Amount IN INVOIC';
            ToolTip = 'Specifies the Difference Amount IN INVOIC.';
            DecimalPlaces = 2 : 5;
        }
        field(5407716; "BET FN IN INVOIC Line DiscPctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN INVOIC Line Discount %';
            ToolTip = 'Specifies the IN INVOIC Line Discount %.';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            var
                Currency: Record Currency;
            begin
                TestStatusOpen();
                GetPurchHeader();
                "Line Discount Amount" :=
                  Round(
                    Round(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision") *
                    "Line Discount %" / 100,
                    Currency."Amount Rounding Precision");
                "Inv. Discount Amount" := 0;
                "Inv. Disc. Amount to Invoice" := 0;
                UpdateAmounts();
                UpdateUnitCost();
            end;
        }
        field(5407717; "BET FN Last Item Ledg. E. No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Item Ledger Entry No.';
            ToolTip = 'Specifies the Last Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry"."Entry No.";
            Editable = false;
        }
        #endregion [consignment]
        #region FN KBS
        field(5407830; "BET FN Component Providing D"; Date)
        {

            Caption = 'Component Providing Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Component Providing Date.';
            trigger OnValidate()
            var
                BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
            begin

                BETFNPurchaseComponentLine.Reset();
                BETFNPurchaseComponentLine.SetRange("Document Type", "Document Type");
                BETFNPurchaseComponentLine.SetRange("Document No.", "Document No.");
                BETFNPurchaseComponentLine.SetRange("Document Line No.", "Line No.");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                if not BETFNPurchaseComponentLine.IsEmpty() then
                    BETFNPurchaseComponentLine.ModifyAll("Providing Date", "BET FN Component Providing D");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                    
            end;
        }
        field(5407831; "BET FN Component Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Component Price (LCY)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Component Price (LCY).';
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                TestField(Type, Type::Item);
                TestField("No.");

#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                Item.Get("No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                Validate("Overhead Rate", Item."Overhead Rate" + "BET FN Component Price LCY");
            end;
        }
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
            ToolTip = 'Specifies the Component Providing Line No.';
            DataClassification = CustomerContent;
        }
        #endregion FN KBS

        field(5407834; "BET FN Qty. to Cancel"; Decimal)
        {
            Caption = 'Qty. to Cancel';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of items that remain to be canceled.';
            trigger OnValidate()
            var
                PurchaseLine: Record "Purchase Line";
                BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
                BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                IsHandled: Boolean;
                InvalidDataErr: Label 'Invalid %1.', Comment = '%1: Rec.FieldCaption("BET FN Qty. to Cancel")';
            begin
                OnBeforeOnValidateQtytoCancel_BETFN(PurchaseLine, IsHandled);
                if IsHandled then
                    exit;

                if Rec."BET FN Qty. to Cancel" <> 0 then begin
                    if Rec."BET FN Qty. to Cancel" < 0 then begin
                        if Abs(Rec."BET FN Qty. to Cancel") > Rec."BET FN Quantity Canceled" then
                            Error(InvalidDataErr, Rec.FieldCaption("BET FN Qty. to Cancel"));
                    end else
                        if Rec."BET FN Qty. to Cancel" > Rec."Outstanding Quantity" - Rec."BET FN Outstanding Qty In Whse" then
                            Error(InvalidDataErr, Rec.FieldCaption("BET FN Qty. to Cancel"));

                    Rec.TestField(Type, Rec.Type::Item);
                    Rec.TestField("BET FN Cancel Reason Code");

                    PurchaseLine := Rec;

                    BETFNCancelMgt.CreatePurchaseCancelEntry(Rec."Document Type",
                                                             Rec."Document No.",
                                                             Rec."Line No.",
                                                             Rec."BET FN Qty. to Cancel",
                                                             Rec."BET FN Cancel Reason Code");

                    Rec.Validate(Quantity, Rec.Quantity - Rec."BET FN Qty. to Cancel");
                    Rec.Validate("Direct Unit Cost", PurchaseLine."Direct Unit Cost");
                    Rec.Validate("Line Discount %", PurchaseLine."Line Discount %");

                    Rec."BET FN Quantity Canceled" := Rec."BET FN Quantity Canceled" + Rec."BET FN Qty. to Cancel";
                    Rec."BET FN Canceled" := Rec."BET FN Quantity Canceled" <> 0;
                    BETFNPurchaseLineFunctions.UpdateCanceledAmounts(Rec);

                    Rec."BET FN Qty. to Cancel" := 0;
                    Rec."BET FN Cancel Reason Code" := '';
                end;

                OnAfterOnValidateQtytoCancel_BETFN(PurchaseLine);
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
        #region currency-planning
        field(5079225; "BET FN Currency Plan Document"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Plan Document';
            ToolTip = 'Specifies the Currency Plan Document.';
            TableRelation = "BET FN Currency Plan Header";
        }
        #endregion currency-planning
    }

    keys
    {
        key("BET FN Key1"; "BET FN Colour", "BET FN Size Run", "BET FN Size", "BET FN EAN Code")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by "BET FN Key39". Switch to the new key immediately.';
            ObsoleteTag = '26.3';
        }
        key("BET FN Key2"; "Document No.", "Line No.", "Document Type")
        {
            MaintainSiftIndex = false;
        }
        key("BET FN Key3"; "No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date", Type, "Document Type", "Document No.", "Line No.")
        {
            Enabled = false;
            SumIndexFields = "Outstanding Qty. (Base)";
            ObsoleteState = Pending;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "BET FN Key36" instead.';
            ObsoleteTag = '25.1';
        }
        key("BET FN Key4"; "BET FN Lot Code")
        {
        }
        key("BET FN Key5"; "Pay-to Vendor No.", "Currency Code", "Document Type", "Document No.", "Line No.")
        {
            Enabled = false;
            MaintainSiftIndex = false;
            MaintainSqlIndex = true;
            IncludedFields = "Outstanding Amount", "Amt. Rcd. Not Invoiced", "Outstanding Amount (LCY)", "Amt. Rcd. Not Invoiced (LCY)";
        }

        key("BET FN Key7"; "Blanket Order No.", "Blanket Order Line No.", "Document Type")
        {
        }
#pragma warning disable AL0885, AL0836
        key("BET FN Key8"; "Prod. Order No.", "Prod. Order Line No.", "Routing No.", "Operation No.", Type, "Document Type", "Document No.", "Line No.")
#pragma warning restore AL0885, AL0836
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'Pending - Key8 has fields from diffrent apps - not allowed.';
            ObsoleteTag = '26.0';
        }

        key("BET FN Key12"; "Buy-from Vendor No.", Type, "Expected Receipt Date", "Document Type", "Document No.", "Line No.")
        {
        }
        key("BET FN Key13"; "Job No.", "Job Task No.", "Document Type", "Document No.", "Line No.")
        {
            Enabled = false;
            MaintainSiftIndex = false;
            SumIndexFields = "Outstanding Amt. Ex. VAT (LCY)", "A. Rcd. Not Inv. Ex. VAT (LCY)";
            ObsoleteState = Pending;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "BET FN Key37" instead.';
            ObsoleteTag = '25.1';
        }

        //ToDo es sollten alle Abfragen von Farbe, Größengang, Größe auf Variante umgestellt werden
        key("BET FN Key21"; "BET FN Colour", "BET FN Size Run", "BET FN Size")
        {
        }

        key("BET FN Key22"; "Buy-from Vendor No.", "Vendor Item No.", "Location Code", "Document Type", Type, "Document No.", "Line No.")
        {
        }

        key("BET FN Key25"; "Receipt No.", "Receipt Line No.", "Document Type", "Document No.", "Line No.")
        {
            Enabled = false;
            MaintainSiftIndex = false;
            SumIndexFields = "Outstanding Qty. (Base)";
            ObsoleteState = Pending;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "BET FN Key38" instead.';
            ObsoleteTag = '25.1';
        }

        key("BET FN Key27"; "Document Type", Type, "Expected Receipt Date", "Document No.", "Line No.")
        {
        }
        key("BET FN Key28"; "BET FN EAN Code")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by "BET FN Key40". Switch to the new key immediately.';
            ObsoleteTag = '26.3';
        }

        key("BET FN Key30"; "No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date")
        {
        }
        key("BET FN Key31"; "Document No.", Type, "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %")
        {
        }

        key("BET FN Key33"; "BET FN Order Season", "BET FN Status", "BET FN Main Waregroup", "BET FN Brand")
        {
        }
        key("BET FN Key34"; "Receipt No.", "Receipt Line No.")
        {
        }
        key("BET FN Key35"; "BET FN Source Entry No", "BET FN Source Type")
        {
        }
        key("BET FN Key36"; "No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date", Type, "Document No.", "Document Type", "Line No.")
        {
            IncludedFields = "Outstanding Qty. (Base)";
        }
        key("BET FN Key37"; "Job No.", "Job Task No.", "Document No.", "Document Type", "Line No.")
        {
            IncludedFields = "Outstanding Amt. Ex. VAT (LCY)", "A. Rcd. Not Inv. Ex. VAT (LCY)";
        }
        key("BET FN Key38"; "Receipt No.", "Receipt Line No.", "Document No.", "Document Type", "Line No.")
        {
            IncludedFields = "Outstanding Qty. (Base)";
        }
        key("BET FN Key39"; "BET FN Colour", "BET FN Size Run", "BET FN Size", "BET FN GTIN Code")
        {
        }
        key("BET FN Key40"; "BET FN GTIN Code")
        {
        }
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";

    local procedure GetItem_BETFN(var Item: Record Item; ItemNo: Code[20])
    begin
        if ItemNo <> '' then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
            Item.Get(ItemNo);
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
    end;
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
    local procedure GetPurchHeader_BETFN(var PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line")
    var
        IsHandled: Boolean;
    begin
        OnBeforeGetPurchHeader_BETFN(PurchaseHeader, PurchaseLine, IsHandled);
        if IsHandled then
            exit;

        PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnValidateQtytoCancel_BETFN(PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterOnValidateQtytoCancel_BETFN(PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateLotCode_BETFN(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateLotQuantity_BETFN(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPurchHeader_BETFN(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;
}
