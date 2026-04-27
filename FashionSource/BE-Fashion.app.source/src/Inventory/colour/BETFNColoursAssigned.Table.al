/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079216 "BET FN Colours Assigned"
{
    // NOS
    // 
    //                    Feld Colour: Description Text30 => Text50
    //                    Feld 21 House Colour entfernt
    //                    Feld 20 Statistic Colour Code angelegt

    Caption = 'Colours Assigned';
    DataCaptionFields = "Item No.", "Colour Code";
    DrillDownPageId = "BET FN Assigned Colours";
    LookupPageId = "BET FN Assigned Colours";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colour" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Season Colour" = rid,
                      tabledata "BET FN Statistic Colour" = r,
                      tabledata "BET FN Vendor Colour" = rm,
                      tabledata "BET FN Vendor Colours Assigned" = rmid,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = rm,
                      tabledata "Purchase Line" = rm,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colour";
            ToolTip = 'Specifies the Colour Code.';
            trigger OnValidate()
            var
                Colour_LT: Record "BET FN Colour";
                FashionSetup_LT: Record "BET FN Fashion Setup";
                StatisticColour_LT: Record "BET FN Statistic Colour";
                VendorColours_LT: Record "BET FN Vendor Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                Item_LT: Record Item;
                Vendor_LT: Record Vendor;
                IsHandled: Boolean;
            begin
                IsHandled := false;
                OnBeforeColourCodeOnValidate(Rec, IsHandled);
                if IsHandled then
                    exit;
                Item_LT.Get("Item No.");
                FashionSetup_LT.Get();
                if FashionSetup_LT."Use Vendor Colour as Internal" and Vendor_LT.Get(Item_LT."Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" then begin
                    VendorColours_LT.Get(Item_LT."Vendor No.", "Colour Code");
                    case FashionSetup_LT."Source for Colour Description" of
                        FashionSetup_LT."Source for Colour Description"::"Internal Colour":
                            if Colour_LT.Get("Colour Code") then
                                "Colour Description" := Colour_LT.Description;
                        FashionSetup_LT."Source for Colour Description"::"Vendor Colour":
                            "Colour Description" := VendorColours_LT."Vendor Colour Description 2";
                        FashionSetup_LT."Source for Colour Description"::"Statistic Colour":
                            if StatisticColour_LT.Get(VendorColours_LT."Statistic Colour Code") then
                                "Colour Description" := StatisticColour_LT.Description;
                    end;
                    "Statistic Colour Code" := VendorColours_LT."Statistic Colour Code";
                    if StatisticColour_LT.Get(VendorColours_LT."Statistic Colour Code") then begin
                        "RGB Value (Red)" := StatisticColour_LT."RGB Value (Red)";
                        "RGB Value (Green)" := StatisticColour_LT."RGB Value (Green)";
                        Validate("RGB Value (Blue)", StatisticColour_LT."RGB Value (Blue)");
                    end;
                    if not VendorColoursAssigned_LT.Get("Item No.", "Colour Code", Item_LT."Vendor No.", "Colour Code") then begin
                        VendorColoursAssigned_LT.Init();
                        VendorColoursAssigned_LT."Item No." := "Item No.";
                        VendorColoursAssigned_LT."Colour Code" := "Colour Code";
                        VendorColoursAssigned_LT."Vendor No." := Item_LT."Vendor No.";
                        VendorColoursAssigned_LT."Vendor Colour Code" := "Colour Code";
                        VendorColoursAssigned_LT."Vendor Colour Description" := VendorColours_LT."Vendor Colour Description 2";
                        VendorColoursAssigned_LT."Colour Description" := "Colour Description";
                        VendorColoursAssigned_LT."Statistic Colour Code" := "Statistic Colour Code";
                        VendorColoursAssigned_LT.Insert();
                    end;
                end else begin
                    Colour_LT.Get("Colour Code");
                    "Colour Description" := Colour_LT.Description;
                    "Statistic Colour Code" := Colour_LT."Statistic Colour Code";
                    "RGB Value (Red)" := Colour_LT."RGB Value (Red)";
                    "RGB Value (Green)" := Colour_LT."RGB Value (Green)";
                    Validate("RGB Value (Blue)", Colour_LT."RGB Value (Blue)");
                end;
            end;
        }
        field(4; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Item Description field.';
        }
        field(20; "Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                StatisticColour_LT: Record "BET FN Statistic Colour";
                VendorColours_LT: Record "BET FN Vendor Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                ItemVariant_LT: Record "Item Variant";
                Vendor_LT: Record Vendor;
                IsHandled: Boolean;
            begin
                IsHandled := false;
                OnBeforeStatisticColourCodeOnValidate(Rec, IsHandled);
                if IsHandled then
                    exit;
                Item_GT.Get("Item No.");
                FashionSetup_LT.Get();
                if "Statistic Colour Code" <> '' then
                    if FashionSetup_LT."Source for Colour Description" = FashionSetup_LT."Source for Colour Description"::"Statistic Colour" then begin
                        StatisticColour_LT.Get("Statistic Colour Code");
                        "Colour Description" := StatisticColour_LT.Description;
                    end;
                if FashionSetup_LT."Use Vendor Colour as Internal" and Vendor_LT.Get(Item_GT."Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" then begin
                    VendorColours_LT.Get(Item_GT."Vendor No.", "Colour Code");
                    VendorColours_LT."Statistic Colour Code" := "Statistic Colour Code";
                    VendorColours_LT.Modify();
                    if VendorColoursAssigned_LT.Get("Item No.", "Colour Code", Item_GT."Vendor No.", "Colour Code") then begin
                        VendorColoursAssigned_LT."Statistic Colour Code" := "Statistic Colour Code";
                        VendorColoursAssigned_LT.Modify();
                    end;
                end;

                ItemVariant_LT.Reset();
                ItemVariant_LT.SetRange("Item No.", "Item No.");
                ItemVariant_LT.SetRange("BET FN Colour", "Colour Code");
                ItemVariant_LT.ModifyAll("BET FN Statistic Colour Code", "Statistic Colour Code");
            end;
        }
        field(31; "Nos. Seasons"; Integer)
        {

            CalcFormula = count("BET FN Season Colour" where("Item No." = field("Item No."),
                                                       "Colour Code" = field("Colour Code")));
            Caption = 'Season Colours';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of seasons.';
        }
        field(32; "Last Season"; Code[10])
        {

            CalcFormula = max("BET FN Season Colour"."Season Code" where("Item No." = field("Item No."),
                                                                   "Colour Code" = field("Colour Code")));
            Caption = 'Last Season';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Last Season.';
        }
        field(33; "Restocking by"; Enum "BET FN Replenishment By")
        {
            Caption = 'Restocking by';
            ToolTip = 'Specifies how the item will be restocked.';
        }
        field(34; NOS; Boolean)
        {
            Caption = 'NOS';
            ToolTip = 'Specifies if the Item is a "Never Out of Stock"-Item.';

            trigger OnValidate()
            begin
                if NOS then
                    "Active For Replenishment" := true;
            end;
        }
        field(35; "NOS Starting Date"; Date)
        {
            Caption = 'NOS Starting Date';
            ToolTip = 'Specifies the NOS Starting Date.';
            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                // Fashion NOS
                ReplenishmentMgt_LC.CheckStartEndDate("NOS Starting Date", "NOS Ending Date");
            end;
        }
        field(36; "NOS Ending Date"; Date)
        {
            Caption = 'NOS Ending Date';
            ToolTip = 'Specifies the NOS Ending Date.';
            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                // Fashion NOS
                ReplenishmentMgt_LC.CheckStartEndDate("NOS Starting Date", "NOS Ending Date");
            end;
        }
        field(37; "Active For Replenishment"; Boolean)
        {
            Caption = 'Active For Replenishment';
            ToolTip = 'Specifies whether the colour will be recognized for replenishment.';
        }
        field(38; "Comparison Colour Code"; Code[35])
        {
            Caption = 'Comparison Colour Code';
            ToolTip = 'Specifies the comparison colour used as fallback for historical sales data when no data exists for this colour.';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(50; Picture; Media)
        {
            Caption = 'Picture';
            ToolTip = 'Specifies the value of the ColourValue field.';
        }
        field(51; "RGB Value (Red)"; Integer)
        {
            Caption = 'RGB Value (Red)';
            ToolTip = 'Specifies the RGB-Value (Red).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(52; "RGB Value (Green)"; Integer)
        {
            Caption = 'RGB Value (Green)';
            ToolTip = 'Specifies the RGB-Value (Green).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(53; "RGB Value (Blue)"; Integer)
        {
            Caption = 'RGB Value (Blue)';
            ToolTip = 'Specifies the RGB-Value (Blue).';
            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
                ValidateColour("RGB Value");
            end;
        }
        field(54; "Picture (Media)"; MediaSet)
        {
            Caption = 'Picture (Media)';
            ToolTip = 'Specifies the picture of the assigned colour.';
        }
        field(5138670; "RGB Value"; Integer)
        {
            Caption = 'RGB Value';
            ToolTip = 'Specifies the RGB-Value.';
            trigger OnValidate()
            begin
                ValidateColour("RGB Value");
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");

                "RGB Hex Value" := CopyStr(TypeHelper.IntToHex("RGB Value"), 1, MaxStrLen("RGB Hex Value"));

                ColorFunctions_GC.ImportColourImageToColourAssigned("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)", Rec);
            end;
        }

        field(5138671; "RGB Hex Value"; Text[6])
        {
            Caption = 'RGB Hex Value';
            DataClassification = SystemMetadata;
            ToolTip = 'Specifies the RGB HEX-Value.';

            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("RGB Hex Value") then begin
                    "RGB Value" := ColorFunctions_GC.HexToInt("RGB Hex Value");
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
                end;
            end;
        }

    }

    keys
    {
        key(Key1; "Item No.", "Colour Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Colour Code", Picture, "Colour Description", "Picture (Media)")
        {
        }
        fieldgroup(Brick; "Colour Code", "Colour Description", Picture)
        {
        }
    }

    trigger OnDelete()
    var
        SeasonColour_LT: Record "BET FN Season Colour";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
    begin
        RecRefToCheck_GTR.GetTable(Rec);
        FashCheckMgt_GC.CheckDelete(RecRefToCheck_GTR);

        SeasonColour_LT.Reset();
        SeasonColour_LT.SetRange(SeasonColour_LT."Item No.", "Item No.");
        SeasonColour_LT.SetRange(SeasonColour_LT."Colour Code", "Colour Code");
        SeasonColour_LT.DeleteAll();
        VendorColoursAssigned_LT.Reset();
        VendorColoursAssigned_LT.SetRange("Item No.", "Item No.");
        VendorColoursAssigned_LT.SetRange("Colour Code", "Colour Code");
        if not VendorColoursAssigned_LT.IsEmpty() then
            VendorColoursAssigned_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SeasonColour_LT: Record "BET FN Season Colour";
        ColourAllocationToDefaultItemNotAllowedErr: Label 'It is not allowed to allocate Colour to Default Item.';
        SkipInsertSeasonColour: Boolean;
    begin
        Item_GT.Get("Item No.");
        if Item_GT."BET FN Ident Nos Type Enum" = Item_GT."BET FN Ident Nos Type Enum"::Default then
            Error(ColourAllocationToDefaultItemNotAllowedErr);

        TestField("Colour Code");

        FashionSetup_LT.Get();
        if FashionSetup_LT."Use Colour Seasons" then begin
            SkipInsertSeasonColour := false;
            OnBeforeOnInsertInsertSeasonColour(Rec, Item_GT, SkipInsertSeasonColour);
            if not SkipInsertSeasonColour then begin
                Item_GT.TestField("BET FN Season");
                if not SeasonColour_LT.Get("Item No.", "Colour Code", Item_GT."BET FN Season") then begin
                    SeasonColour_LT.Init();
                    SeasonColour_LT."Item No." := "Item No.";
                    SeasonColour_LT."Colour Code" := "Colour Code";
                    SeasonColour_LT."Season Code" := Item_GT."BET FN Season";
                    SeasonColour_LT.Insert();
                end;
            end;
        end;

        // Fashion NOS...
        "Restocking by" := Item_GT."BET FN Replenishment By";
        NOS := Item_GT."BET FN NOS";
        "Active For Replenishment" := NOS;
        "NOS Starting Date" := Item_GT."BET FN NOS Starting Date";
        "NOS Ending Date" := Item_GT."BET FN NOS Ending Date";
    end;

    trigger OnRename()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        VendorColour_LT: Record "BET FN Vendor Colour";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        Item_LT: Record Item;
        PurchaseLine_LT: Record "Purchase Line";
        Vendor_LT: Record Vendor;
        ColourCodeMustNotBeEmptyErr: Label 'Colour Code cannot be empty.';
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        FashionSetup_LT.Get();
        Item_LT.Get("Item No.");
        if FashionSetup_LT."Use Vendor Colour as Internal" and Vendor_LT.Get(Item_LT."Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" then begin
            if "Colour Code" = '' then
                Error(ColourCodeMustNotBeEmptyErr);
            VendorColour_LT.Get(Vendor_LT."No.", "Colour Code");
            if VendorColoursAssigned_LT.Get("Item No.", xRec."Colour Code", Vendor_LT."No.", xRec."Colour Code") then
                VendorColoursAssigned_LT.Delete();
            //Purch. Line umbenennen (da keine Validierung TableRelation)
            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetCurrentKey("No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date");
            PurchaseLine_LT.SetRange("No.", "Item No.");
            PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
            PurchaseLine_LT.SetRange("BET FN Colour", xRec."Colour Code");
            if not PurchaseLine_LT.IsEmpty() then begin
                PurchaseLine_LT.ModifyAll("BET FN Vendor Colour Code", "Colour Code");
                PurchaseLine_LT.ModifyAll("BET FN Vendor Colour Desc", VendorColour_LT."Vendor Colour Description 2");
                PurchaseLine_LT.ModifyAll("BET FN Colour Description", "Colour Description");
                PurchaseLine_LT.ModifyAll("BET FN Colour", "Colour Code");
            end;
        end else
            Error(RenameNotAllowedErr);
    end;

    trigger OnModify()
    begin
        if (xRec.NOS <> NOS)
            and NOS
            and not "Active For Replenishment"
        then
            "Active For Replenishment" := true;
    end;

    var
        Item_GT: Record Item;
        ColorFunctions_GC: Codeunit "BET FN Colour Functions FN";
        FashCheckMgt_GC: Codeunit "BET FN Fashion Check Mgt";
        TypeHelper: Codeunit "Type Helper";
        RecRefToCheck_GTR: RecordRef;

    /// <summary>
    /// ValidateColour.
    /// </summary>
    /// <param name="Color_P">Integer.</param>
    procedure ValidateColour(Color_P: Integer)
    // var
    //     OutStream_L: OutStream;
    //     Width_L: Integer;
    //     Height_L: Integer;
    begin
        // Clear(Picture);
        // Picture.CreateOutStream(OutStream_L);
        // Width_L := 25;
        // Height_L := 25;
        // ColorFunctions_GC.CreateImageFromColor(Color_P, Width_L, Height_L, OutStream_L);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeColourCodeOnValidate(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStatisticColourCodeOnValidate(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnInsertInsertSeasonColour(Rec: Record "BET FN Colours Assigned"; Item_GT: Record Item; var SkipInsertSeasonColour: Boolean)
    begin
    end;
}

