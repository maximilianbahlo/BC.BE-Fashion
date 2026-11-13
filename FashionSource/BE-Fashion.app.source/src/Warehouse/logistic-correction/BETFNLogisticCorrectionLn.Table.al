/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
table 5407654 "BET FN Logistic Correction Ln"
{
    Caption = 'Logistic Correction Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Logistic Correction Hdr" = r,
        tabledata "BET FN Size Runs Assigned" = r,
        tabledata "BET FN Sizes Assigned" = r,
        tabledata "Bin" = r,
        tabledata "Item" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Variant" = r,
        tabledata "Source Code Setup" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Logistic Correction Hdr";
        }
        field(2; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
            Editable = false;
        }
        field(4; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            OptionCaption = 'Positive Adjmt.,Negative Adjmt.';
            OptionMembers = "Positive Adjmt.","Negative Adjmt.";
            ToolTip = 'Specifies the Entry Type.';
            trigger OnValidate()
            var
                BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
            begin
                BETFNLogisticCorrectionMgt.CheckChangeAllowedInLines(Rec, xRec, Rec.FieldNo("Entry Type"));
            end;
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
                IsHandled: Boolean;
            begin
                if "Item No." <> xRec."Item No." then begin
                    "Serial No." := '';
                    "Lot No." := '';
                    Validate("Variant Code", '');

                    "Item No. 2" := '';
                end;

                GetHeader();
                InitHeaderDefaults(LogisticCorrectionHeader_GT);

                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";

                    GetSingleFashionAttributes(Rec);

                    Item_LT.TestField("Base Unit of Measure");
                    "Unit of Measure Code" := Item_LT."Base Unit of Measure";

                    CreateDim(Database::Item, "Item No.",
                              Database::Location, "Location Code");

                    OnBeforeCalcCosts(Rec, CurrFieldNo, IsHandled);
                    if not IsHandled then
                        CalcCosts(Rec);
                end;
            end;
        }
        field(6; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
            trigger OnValidate()
            var
                IsHandled: Boolean;
            begin
                if "Variant Code" <> xRec."Variant Code" then begin
                    "Serial No." := '';
                    "Lot No." := '';
                end;
                VerifyFashionAttributes(Rec, FieldNo("Variant Code"));
                GetGTIN(Rec);
                OnBeforeCalcCosts(Rec, CurrFieldNo, IsHandled);
                if not IsHandled then
                    CalcCosts(Rec);
            end;
        }
        field(7; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
            trigger OnValidate()
            var
                BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
                IsHandled: Boolean;
            begin
                BETFNLogisticCorrectionMgt.CheckChangeAllowedInLines(Rec, xRec, Rec.FieldNo("Location Code"));
                CreateDim(Database::Item, "Item No.",
                          Database::Location, "Location Code");
                OnBeforeCalcCosts(Rec, CurrFieldNo, IsHandled);
                if not IsHandled then
                    CalcCosts(Rec);
            end;
        }
        field(8; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity.';
            trigger OnValidate()
            begin
                CheckItemTracking(false);
            end;
        }
        field(9; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter('')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(10; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo(Size));
            end;
        }
        field(11; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo(Colour));
            end;
        }
        field(12; "Colour Text"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Text.';
        }
        field(13; "Vendor Item No."; Text[50])
        {

            CalcFormula = lookup(Item."Vendor Item No." where("No." = field("Item No.")));
            Caption = 'Vendor Item No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(14; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(15; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = if ("Item No." = filter(<> ''),
                                "Variant Code" = filter(= '')) "BET FN EAN" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(<> ''),
                                         "Variant Code" = filter(<> '')) "BET FN EAN" where("Item No." = field("Item No."),
                                                                                 "Variant Code" = field("Variant Code"));
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Removed;
            ObsoleteReason = '#38558: replaced by GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(28; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = if ("Item No." = filter(<> ''), "Variant Code" = filter(= '')) "Item Reference"."Reference No." where("Item No." = field("Item No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"))
            else if ("Item No." = filter(<> ''), "Variant Code" = filter(<> '')) "Item Reference"."Reference No." where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));

            ToolTip = 'Specifies the GTIN Code.';
            trigger OnValidate()
            var
                Item: Record Item;
                ItemReference: Record "Item Reference";
            begin
                if Rec."GTIN Code" <> '' then begin
                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Rec."GTIN Code");

                    if not ItemReference.FindFirst() then
                        Clear(ItemReference);

                    Rec."Item No." := ItemReference."Item No.";
                    Item.Get(Rec."Item No.");
                    Item.TestField("Base Unit of Measure");
                    Rec."Unit of Measure Code" := Item."Base Unit of Measure";

                    Rec."GTIN Code" := ItemReference."Reference No.";
                    Rec.Validate("Variant Code", ItemReference."Variant Code");
                end;
            end;
        }
        field(16; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code.';
        }
        field(17; "Reason Description"; Text[100])
        {

            CalcFormula = lookup("Reason Code".Description where(Code = field("Reason Code")));
            Caption = 'Reason Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Reason Description.';
        }
        field(18; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) <> Action::LookupOK then
                    exit;

                Validate("Item No.", Item_LT."No.");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end else
                    Validate("Item No.", '');
            end;
        }
        field(19; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(20; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the General Business Posting Group.';
            trigger OnValidate()
            var
                BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
            begin
                BETFNLogisticCorrectionMgt.CheckChangeAllowedInLines(Rec, xRec, Rec.FieldNo("Gen. Bus. Posting Group"));
            end;
        }
        field(21; "Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Cost (LCY)';
            ToolTip = 'Specifies the Unit Cost (LCY).';
        }
        field(22; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;
        }
        field(23; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            ToolTip = 'Specifies the Shortcut Dimension 1 Code.';
            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
            end;
        }
        field(24; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            ToolTip = 'Specifies the Shortcut Dimension 2 Code.';
            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
            end;
        }
        field(25; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Unit of Measure Code.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                // Es wird immer mit der Basiseinheit des Artikels gearbeitet
                TestField("Item No.");
                Item_LT.Get("Item No.");
                TestField("Unit of Measure Code", Item_LT."Base Unit of Measure");
            end;
        }
        #region [pmde]
        field(26; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the Zone Code.';
            trigger OnValidate()
            begin
                if "Zone Code" <> xRec."Zone Code" then
                    "Bin Code" := '';
            end;
        }
        field(27; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            TableRelation = if ("Zone Code" = filter(<> '')) Bin.Code where("Location Code" = field("Location Code"),
                                                                          "Zone Code" = field("Zone Code"))
            else
            if ("Zone Code" = filter('')) Bin.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the Bin Code.';
            trigger OnValidate()
            var
                Bin_LT: Record Bin;
            begin
                if "Bin Code" <> xRec."Bin Code" then
                    if Bin_LT.Get("Location Code", "Bin Code") then
                        "Zone Code" := Bin_LT."Zone Code";
            end;
        }
        #endregion [pmde]
        field(29; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            ToolTip = 'Specifies the serial number corrected by this line.';
            trigger OnValidate()
            begin
                CheckItemTracking(false);
            end;
        }
        field(30; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the lot number corrected by this line.';
            trigger OnValidate()
            begin
                CheckItemTracking(false);
            end;
        }
        field(100; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(103; "Source Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Line No.';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        GetHeader();

        LogisticCorrectionHeader_GT.TestField("Gen. Bus. Posting Group");
        LogisticCorrectionHeader_GT.TestField("Location Code");

        if "Location Code" = '' then begin
            "Location Code" := LogisticCorrectionHeader_GT."Location Code";

            if "Item No." <> '' then
                CreateDim(Database::Item, "Item No.",
                          Database::Location, "Location Code");
        end;
        if "Reason Code" = '' then
            "Reason Code" := LogisticCorrectionHeader_GT."Reason Code";
        if "Gen. Bus. Posting Group" = '' then
            "Gen. Bus. Posting Group" := LogisticCorrectionHeader_GT."Gen. Bus. Posting Group";
        if "Posting Date" = 0D then
            "Posting Date" := LogisticCorrectionHeader_GT."Posting Date";
    end;

    var
        LogisticCorrectionHeader_GT: Record "BET FN Logistic Correction Hdr";

    procedure CheckItemTracking(RequireComplete: Boolean)
    var
        Item: Record Item;
        ItemTrackingCode: Record "Item Tracking Code";
        IdentificationCard: Record "BET FN Identification Card";
        IdentityNo: Code[50];
        SerialRequired: Boolean;
        LotRequired: Boolean;
        MissingTrackingErr: Label 'Correction %1, line %2 for item %3 requires %4. Assign the known identification number before releasing or posting.', Comment = '%1 = document no., %2 = line no., %3 = item no., %4 = tracking field';
        InvalidTrackingErr: Label 'Correction %1, line %2 for item %3 contains incompatible tracking. Check the item, variant, serial and lot against the existing identification card.', Comment = '%1 = document no., %2 = line no., %3 = item no.';
        SerialQuantityErr: Label 'Correction %1, line %2 for serial %3 must use quantity 1 in the base unit of measure.', Comment = '%1 = document no., %2 = line no., %3 = serial no.';
        PositiveQuantityErr: Label 'Correction %1, line %2 for item %3 requires a positive quantity. Remove unused lines or correct their quantity before posting.', Comment = '%1 = correction, %2 = line, %3 = item';
    begin
        if "Item No." = '' then begin
            if ("Serial No." <> '') or ("Lot No." <> '') then
                Error(InvalidTrackingErr, "Document No.", "Line No.", "Item No.");
            exit;
        end;
        Item.Get("Item No.");
        if ItemTrackingCode.Get(Item."Item Tracking Code") then begin
            SerialRequired := ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking";
            LotRequired := ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking";
        end;
        if RequireComplete then begin
            if Quantity <= 0 then
                Error(PositiveQuantityErr, "Document No.", "Line No.", "Item No.");
            if SerialRequired then
                if "Serial No." = '' then
                    Error(MissingTrackingErr, "Document No.", "Line No.", "Item No.", FieldCaption("Serial No."));
            if LotRequired then
                if "Lot No." = '' then
                    Error(MissingTrackingErr, "Document No.", "Line No.", "Item No.", FieldCaption("Lot No."));
        end;
        if "Serial No." <> '' then begin
            if not SerialRequired then
                Error(InvalidTrackingErr, "Document No.", "Line No.", "Item No.");
            if Quantity <> 0 then
                if (Quantity <> 1) or ("Unit of Measure Code" <> Item."Base Unit of Measure") then
                    Error(SerialQuantityErr, "Document No.", "Line No.", "Serial No.");
        end;
        if "Lot No." <> '' then
            if not LotRequired then
                Error(InvalidTrackingErr, "Document No.", "Line No.", "Item No.");
        IdentityNo := "Serial No.";
        if IdentityNo = '' then
            IdentityNo := "Lot No.";
        if IdentityNo = '' then
            exit;
        if StrLen(IdentityNo) > MaxStrLen(IdentificationCard."No.") then
            Error(InvalidTrackingErr, "Document No.", "Line No.", "Item No.");
        if not IdentificationCard.Get(CopyStr(IdentityNo, 1, MaxStrLen(IdentificationCard."No."))) then
            Error(InvalidTrackingErr, "Document No.", "Line No.", "Item No.");
        if (IdentificationCard."Item No." <> "Item No.") or (IdentificationCard."Variant Code" <> "Variant Code") then
            Error(InvalidTrackingErr, "Document No.", "Line No.", "Item No.");
        if "Serial No." <> '' then
            if "Lot No." <> '' then
                if IdentificationCard."Main Ident No." <> "Lot No." then
                    Error(InvalidTrackingErr, "Document No.", "Line No.", "Item No.");
    end;

    local procedure GetHeader()
    begin
        LogisticCorrectionHeader_GT.Get("Document No.");
    end;

    local procedure InitHeaderDefaults(LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr")
    begin
        GetHeader();

        LogisticCorrectionHeader_GT.TestField("Gen. Bus. Posting Group");
        LogisticCorrectionHeader_GT.TestField("Location Code");

        "Location Code" := LogisticCorrectionHeader."Location Code";
        "Reason Code" := LogisticCorrectionHeader."Reason Code";
        "Gen. Bus. Posting Group" := LogisticCorrectionHeader."Gen. Bus. Posting Group";
        "Posting Date" := LogisticCorrectionHeader."Posting Date";
        "Entry Type" := LogisticCorrectionHeader."Entry Type";
    end;

    local procedure VerifyFashionAttributes(var LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
    begin
        if LogisticCorrectionLine_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [LogisticCorrectionLine_PT.FieldNo("Variant Code")]:
                if LogisticCorrectionLine_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(LogisticCorrectionLine_PT."Item No.", LogisticCorrectionLine_PT."Variant Code");
                    LogisticCorrectionLine_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
                    LogisticCorrectionLine_PT.Size := ItemVariant_LT."BET FN Size";
                    LogisticCorrectionLine_PT.Colour := ItemVariant_LT."BET FN Colour";
                    OnBeforeValidateFashionAttributes(LogisticCorrectionLine_PT, ItemVariant_LT, CalledByFieldNo_P);
                    LogisticCorrectionLine_PT.Validate("Size Run");
                    LogisticCorrectionLine_PT.Validate(Size);
                    LogisticCorrectionLine_PT.Validate(Colour);
                end else begin
                    LogisticCorrectionLine_PT.Validate("Size Run", '');
                    LogisticCorrectionLine_PT.Validate(Size, '');
                    LogisticCorrectionLine_PT.Validate(Colour, '');
                end;

            CalledByFieldNo_P in [LogisticCorrectionLine_PT.FieldNo("Size Run"),
                                  LogisticCorrectionLine_PT.FieldNo(Size),
                                  LogisticCorrectionLine_PT.FieldNo(Colour)]:
                if (LogisticCorrectionLine_PT."Size Run" <> '') and (LogisticCorrectionLine_PT.Size <> '') and (LogisticCorrectionLine_PT.Colour <> '') then begin
                    GetItemVariant(ItemVariant_LT,
                                    LogisticCorrectionLine_PT."Item No.",
                                    LogisticCorrectionLine_PT."Size Run",
                                    LogisticCorrectionLine_PT.Size,
                                    LogisticCorrectionLine_PT.Colour, true);
                    if ItemVariant_LT.Code <> LogisticCorrectionLine_PT."Variant Code" then
                        LogisticCorrectionLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                end else begin
                    OnBeforeValidateEmptyVariantCode(LogisticCorrectionLine_PT, ItemVariant_LT, CalledByFieldNo_P, IsHandled);
                    if not IsHandled then
                        if LogisticCorrectionLine_PT."Variant Code" <> '' then
                            LogisticCorrectionLine_PT.Validate("Variant Code", '');
                end;
        end;
    end;

    local procedure GetItemVariant(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    local procedure GetSingleFashionAttributes(var LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAss_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        if LogisticCorrectionLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", LogisticCorrectionLine_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            LogisticCorrectionLine_PT.Validate(LogisticCorrectionLine_PT."Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", LogisticCorrectionLine_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                LogisticCorrectionLine_PT.Validate(LogisticCorrectionLine_PT.Colour, ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", LogisticCorrectionLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                LogisticCorrectionLine_PT.Validate(LogisticCorrectionLine_PT."Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAss_LT.Find('-') and (SizesAss_LT.Next() = 0) then
                    LogisticCorrectionLine_PT.Validate(LogisticCorrectionLine_PT.Size, SizesAss_LT.Size);
            end;
        end;

    end;

    local procedure GetGTIN(var BETFNLogisticCorrectionLn: Record "BET FN Logistic Correction Ln"): Boolean
    var
        ItemReference: Record "Item Reference";
    begin
        if BETFNLogisticCorrectionLn."Variant Code" = '' then
            exit;

        if ItemReference.BETFNGetGTIN(BETFNLogisticCorrectionLn."Item No.", BETFNLogisticCorrectionLn."Variant Code", ItemReference) then
            BETFNLogisticCorrectionLn."GTIN Code" := ItemReference."Reference No.";
    end;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, "Dimension Set ID");
    end;

    procedure ShowDimensions()
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        "Dimension Set ID" :=
          DimMgt_LC.EditDimensionSet(
            "Dimension Set ID", CopyStr(StrSubstNo('%1 %2 %3', TableCaption(), "Document No.", "Line No."), 1, 250),
            "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;

    local procedure CreateDim(Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20])
    var
        SourceCodeSetup: Record "Source Code Setup";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        GetHeader();
        SourceCodeSetup.Get();
        DimensionManagement.AddDimSource(DimSource, Type1, No1, true);
        DimensionManagement.AddDimSource(DimSource, Type2, No2);

        "Shortcut Dimension 1 Code" := '';
        "Shortcut Dimension 2 Code" := '';

        "Dimension Set ID" := DimensionManagement.GetDefaultDimID(
            DimSource, SourceCodeSetup."Item Journal", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", LogisticCorrectionHeader_GT."Dimension Set ID", Database::Item);

        DimensionManagement.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;

    procedure CalcCosts(var LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln")
    var
        ItemJnlLine: Record "Item Journal Line";
        UnknownEntryTypeErr: Label 'Unknown Entry Type.';
    begin
        if LogisticCorrectionLine_PT."Item No." = '' then
            exit;

        if LogisticCorrectionLine_PT."Variant Code" = '' then
            exit;

        if LogisticCorrectionLine_PT."Location Code" = '' then
            exit;

        ItemJnlLine.Init();
        ItemJnlLine."Posting Date" := LogisticCorrectionLine_PT."Posting Date";
        case LogisticCorrectionLine_PT."Entry Type" of
            LogisticCorrectionLine_PT."Entry Type"::"Positive Adjmt.":
                ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Positive Adjmt.";
            LogisticCorrectionLine_PT."Entry Type"::"Negative Adjmt.":
                ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Negative Adjmt.";
            else
                Error(UnknownEntryTypeErr);
        end;

        ItemJnlLine.Validate("Item No.", LogisticCorrectionLine_PT."Item No.");
        ItemJnlLine.Validate("Variant Code", LogisticCorrectionLine_PT."Variant Code");
        ItemJnlLine.Validate("Location Code", LogisticCorrectionLine_PT."Location Code");

        LogisticCorrectionLine_PT.Validate("Unit Cost (LCY)", ItemJnlLine."Unit Cost");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcCosts(var Rec: Record "BET FN Logistic Correction Ln"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateFashionAttributes(var LogisticCorrectionLine: Record "BET FN Logistic Correction Ln"; ItemVariant: Record "Item Variant"; CalledByFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateEmptyVariantCode(var LogisticCorrectionLine: Record "BET FN Logistic Correction Ln"; ItemVariant: Record "Item Variant"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}

