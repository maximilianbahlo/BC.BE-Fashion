/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407833 "BET FN Component Providing Ln"
{

    Caption = 'Component Providing Line';
    DrillDownPageId = "BET FN Component Providing Lns";
    LookupPageId = "BET FN Component Providing Lns";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Component Prov Dtl Ln" = rd,
                      tabledata "BET FN Component Providing Hdr" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Component Providing Hdr"."No.";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
                UnitofMeasureManagement_LC: Codeunit "Unit of Measure Management";
            begin
                TestField("Providing Registered", false);

                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                    Description := Item_LT.Description;
                    "Description 2" := Item_LT."Description 2";
                    "Ident Numbers Type Enum" := Item_LT."BET FN Ident Nos Type Enum";
                    Item_LT.TestField("BET FN Providing Unit Of Meas");
                    "Providing Unit of Measure" := Item_LT."BET FN Providing Unit Of Meas";
                    "Qty. per Unit of Measure" := UnitofMeasureManagement_LC.GetQtyPerUnitOfMeasure(Item_LT, "Providing Unit of Measure");
                end else begin
                    "Item No. 2" := '';
                    Description := '';
                    "Description 2" := '';
                    "Ident Numbers Type Enum" := "Ident Numbers Type Enum"::Default;
                    "Providing Unit of Measure" := '';
                    "Qty. per Unit of Measure" := 0;
                end;

                Validate("Variant Code", '');
            end;
        }
        field(11; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            TableRelation = Item."No. 2";
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.");
                end else
                    Validate("Item No.", '');
            end;
        }
        field(12; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(13; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }
        field(14; "Component Base Unit of Measure"; Code[10])
        {
            Caption = 'Component Base Unit of Measure';
            TableRelation = "Unit of Measure";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Component Base Unit of Measure.';
        }
        field(15; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
            ObsoleteTag = '27.0';
        }
        field(5079203; "Ident Numbers Type Enum"; Enum "BET FN Identification Nos Type")
        {
            Caption = 'Ident Numbers Type';
            ToolTip = 'Specifies the Ident Numbers Type.';
        }
        field(20; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
                MaterialProvidingHeader_LT: Record "BET FN Component Providing Hdr";
                ItemVariant_LT: Record "Item Variant";
                ComponentProvidingMgt_LC: Codeunit "BET FN Component Providing Mgt";
            begin
                TestField("Providing Registered", false);

                if "Variant Code" <> xRec."Variant Code" then begin
                    Colour := '';
                    "Colour Description" := '';
                    "Size Run" := '';
                    Size := '';
                end;

                if "Variant Code" <> '' then begin
                    ItemVariant_LT.Get("Item No.", "Variant Code");
                    ColoursAssigned_LT.Get("Item No.", ItemVariant_LT."BET FN Colour");
                    Colour := ItemVariant_LT."BET FN Colour";
                    "Colour Description" := CopyStr(ColoursAssigned_LT."Colour Description", 1, MaxStrLen("Colour Description"));
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Size := ItemVariant_LT."BET FN Size";
                    if CurrFieldNo <> 0 then begin
                        MaterialProvidingHeader_LT.Get("Document No.");

                        Clear(ComponentProvidingMgt_LC);
                        ComponentProvidingMgt_LC.UpdateInventoryForOneLine(MaterialProvidingHeader_LT, Rec, false);
                    end;
                end;
            end;
        }
        field(21; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                if "Size Run" <> xRec."Size Run" then
                    VerfiyFashionAttributes();
            end;
        }
        field(22; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                if Size <> xRec.Size then
                    VerfiyFashionAttributes();
            end;
        }
        field(23; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
            begin
                if ColoursAssigned_LT.Get("Item No.", Colour) then
                    "Colour Description" := CopyStr(ColoursAssigned_LT."Colour Description", 1, MaxStrLen("Colour Description"));

                if Colour <> xRec.Colour then
                    VerfiyFashionAttributes();
            end;
        }
        field(24; "Colour Description"; Text[30])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(30; "Providing Unit of Measure"; Code[10])
        {
            Caption = 'Providing Unit of Measure';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Providing Unit of Measure.';
        }
        field(31; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
            ToolTip = 'Specifies the quantity per Unit of Measure.';
        }
        field(50; "Component Location Code"; Code[10])
        {

            Caption = 'Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Component Location Code.';
        }
        field(100; "Quantity Reqiured (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Reqiured (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Reqiured (Base).';
        }
        field(101; "Inv.Qty. Vend. Location (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inv. Qty. Vendor Location (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Inv.Qty. Vend. Location (Base).';
        }
        field(102; "Inv. Qty. Comp. Loc. (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inv. Qty. Component Location (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Inv. Qty. Comp. Loc. (Base).';
        }
        field(103; "Quantity to Provide (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Provide (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity to Provide (Base).';
            trigger OnValidate()
            begin
                "Quantity to Provide" := CalcQty("Quantity to Provide (Base)");
            end;
        }
        field(104; "Quantity to Transfer (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Transfer (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity to Transfer (Base).';
            trigger OnValidate()
            begin
                "Quantity to Transfer" := CalcQty("Quantity to Transfer (Base)");
            end;
        }
        field(105; "Qty. in Transf (Vendor) (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Transfer (Vendor) (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity in Transf (Vendor) (Base).';
        }
        field(106; "Quantity Provided (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Provided (Base).';
            trigger OnValidate()
            begin
                "Quantity Provided" := CalcQty("Quantity Provided (Base)");
            end;
        }
        field(107; "Avail. Qty. (Vendor) (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Available Quantity (Vendor) (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Avail. Qty. (Vendor) (Base).';
        }
        field(108; "Balance to Provide"; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance to Provide';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Balance to Provide.';
        }
        field(109; "Balance to Transfer"; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance to Transfer';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Balance to Transfer.';
        }
        field(110; "Quantity to Provide"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Provide';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity to Provide.';
            trigger OnValidate()
            begin
                "Quantity to Provide (Base)" := CalcBaseQty("Quantity to Provide");
                CheckValues();
            end;
        }
        field(111; "Quantity to Transfer"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Transfer';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity to Transfer.';
            trigger OnValidate()
            begin
                "Quantity to Transfer (Base)" := CalcBaseQty("Quantity to Transfer");
                CheckValues();
            end;
        }
        field(112; "Balance to Provide (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance to Provide (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Balance to Provide (Base).';
        }
        field(113; "Balance to Transfer (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance to Transfer (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Balance to Transfer (Base).';
        }
        field(114; "Quantity Provided"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Provided';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Provided.';
            trigger OnValidate()
            begin
                "Quantity Provided (Base)" := CalcBaseQty("Quantity Provided");
            end;
        }
        field(200; "Providing Registered"; Boolean)
        {
            Caption = 'Providing Registered';
            ToolTip = 'Specifies if Providing is Registered.';
        }
        field(201; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the Lot No.';
            TableRelation = "Lot No. Information"."Lot No." where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"));
        }
        field(202; "Additional Prov. Qty."; Decimal)
        {
            Caption = 'Additional Providing Quantity';
            ToolTip = 'Specifies the Additional Providing Quantity.';
            BlankZero = true;
            DecimalPlaces = 0 : 5;
        }
        field(203; "Storage Quantity"; Decimal)
        {
            Caption = 'Storage Quantity';
            ToolTip = 'Specifies the Storage Quantity.';
            BlankZero = true;
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
            begin
                BETFNComponentProvidingMgt.UpdateSingleLine(Rec);
            end;
        }
        field(204; "Qty. To Provide"; Decimal)
        {
            Caption = 'Qty. To Provide';
            ToolTip = 'Specifies the Qty. To Provide.';
            DecimalPlaces = 0 : 5;
            BlankZero = true;

            trigger OnValidate()
            var
                BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
                MissingInvErr: Label 'Quantity to provide must be <= %1', Comment = '%1';
            begin
                // Fehler, wenn bereitzustellende Menge > kompletter Bestand:
                if Rec."Qty. To Provide" > (Rec."Inv. Qty. Comp. Loc. (Base)" + Rec."Avail. Qty. (Vendor) (Base)") then
                    Error(MissingInvErr, (Rec."Inv. Qty. Comp. Loc. (Base)" + Rec."Avail. Qty. (Vendor) (Base)"));

                // mehr Menge beistellen, als Bedarf --> Delta in separatem Feld merken
                if Rec."Qty. To Provide" > Rec."Quantity Reqiured (Base)" then begin
                    Rec."Additional Prov. Qty." := Rec."Qty. To Provide" - Rec."Quantity Reqiured (Base)";    // Delta
                    Rec.Validate("Quantity to Provide (Base)", Rec."Quantity Reqiured (Base)");                               // FN-Beistellmenge = Bedarf
                end else begin
                    Rec."Additional Prov. Qty." := 0;            // Delta
                    Rec.Validate("Quantity to Provide (Base)", Rec."Qty. To Provide");
                end;

                BETFNComponentProvidingMgt.UpdateSingleLine(Rec);
            end;
        }
        field(205; Canceled; Boolean)
        {
            Caption = 'Canceled';
            ToolTip = 'Specifies if the line is canceled.';
        }
        field(206; "Vendor Component Location Code"; Code[10])
        {
            Caption = 'Vendor Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Vendor Component Location Code.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        CompProvidingDetailLine_LT: Record "BET FN Component Prov Dtl Ln";
    begin
        TestField("Providing Registered", false);

        CompProvidingDetailLine_LT.Reset();
        CompProvidingDetailLine_LT.SetRange("Document No.", "Document No.");
        CompProvidingDetailLine_LT.SetRange("Document Line No.", "Line No.");
        if not CompProvidingDetailLine_LT.IsEmpty() then
            CompProvidingDetailLine_LT.DeleteAll(true);
    end;

    local procedure CalcQty(Qty: Decimal): Decimal
    begin
        TestField("Qty. per Unit of Measure");
        exit(Round(Qty / "Qty. per Unit of Measure", 0.00001));
    end;

    local procedure CalcBaseQty(Qty: Decimal): Decimal
    begin
        TestField("Qty. per Unit of Measure");
        exit(Round(Qty * "Qty. per Unit of Measure", 0.00001));
    end;

    local procedure VerfiyFashionAttributes()
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if CheckItemVariantExists(ItemVariant_LT, "Item No.", CopyStr(Colour, 1, 10), "Size Run", Size, true) then
            Validate("Variant Code", ItemVariant_LT.Code)
        else
            if "Variant Code" <> '' then begin
                TestField("Providing Registered", false);
                "Variant Code" := '';
            end;
    end;

    /// <summary>
    /// CheckItemVariantExists.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="SizeRunCode_P">Code[10].</param>
    /// <param name="SizeCode_P">Code[10].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckItemVariantExists(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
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
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    local procedure CheckValues()
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CorrectionQty_L: Decimal;
        InvalidQuantityErr: Label '%1 is invalid. Change Quantities?', Comment = '%1';
        QuantityLessThanZeroErr: Label 'Quantity less than 0 is not allowed.';
        QuantityProvideMustNotBeGreaterThanAvailableQuantityErr: Label 'Quantity to provide must not be greater than available quantity.';
        QuantityProvideMustNotBeGreaterThanRequiredQuantityErr: Label 'Quantity to provide must not be greater than required quantity.';
        QuantityToTransferMustNotBeGreaterThanInventoryQuantityErr: Label 'Quantity to transfer must not be greater than inventory quantity (material location).';
    begin
        TestField("Providing Registered", false);

        //### alle Eingaben müssen >= 0 sein:
        if ("Quantity to Provide (Base)" < 0) or ("Quantity to Transfer (Base)" < 0) then
            Error(QuantityLessThanZeroErr);

        //### Menge Bereitstellung darf nicht größer als Bedarf sein:
        if ("Quantity to Provide (Base)" > "Quantity Reqiured (Base)") and ("Quantity to Provide (Base)" <> 0) then
            Error(QuantityProvideMustNotBeGreaterThanRequiredQuantityErr);

        //### Menge Bereitstellung + Zuschlag darf nicht größer sein als verfügbare Menge + umzulagernde Menge:
        if ("Quantity to Provide (Base)" > ("Avail. Qty. (Vendor) (Base)" + "Quantity to Transfer (Base)"))
            and ("Quantity to Provide (Base)" <> 0)
        then
            if ConfirmManagement.GetResponse(StrSubstNo(InvalidQuantityErr, FieldCaption("Quantity to Provide (Base)")), true) then begin
                CorrectionQty_L := "Quantity to Provide (Base)" - "Avail. Qty. (Vendor) (Base)" + "Quantity to Transfer (Base)";
                if CorrectionQty_L <> 0 then
                    if CorrectionQty_L > "Quantity to Provide (Base)" then begin
                        CorrectionQty_L := CorrectionQty_L - "Quantity to Provide (Base)";
                        "Quantity to Provide (Base)" := CorrectionQty_L;
                    end else begin
                        "Quantity to Provide (Base)" := "Quantity to Provide (Base)" - CorrectionQty_L;
                        CorrectionQty_L := 0;
                    end;
                Validate("Quantity to Provide (Base)");
            end else
                Error(QuantityProvideMustNotBeGreaterThanAvailableQuantityErr);

        //### Menge umzulagern darf nicht kleiner Bestand RWL sein - nicht bei Vorab-Bereitstellung prüfen
        if ("Quantity to Transfer (Base)" > "Inv. Qty. Comp. Loc. (Base)") and ("Quantity to Transfer (Base)" <> 0) then
            Error(QuantityToTransferMustNotBeGreaterThanInventoryQuantityErr);
    end;
}

