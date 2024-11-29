/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079216 "BET FN Colours Assigned"
{
    // NOS
    // 
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV CLI 12.08.15 Prüfung Fashion Setup "Kreditor Farben als zugeordnete Farben benutzen" deaktiviert -> Prüfung erfolgt auf Kreditoren Kennzeichen "Einheitliche Kreditorenfarbtabelle"
    // BEDAV CLI 21.09.15 Prüfung auf Kennzeichen "Use Vendor Colours"
    // BEDAV USC 14.10.15 Feld Colour: Code Code10 => Code35, damit EDI-kompatibel; TableRelation Colour
    //                    Feld Colour: Description Text30 => Text50
    //                    Feld 21 House Colour entfernt
    //                    Feld 20 Statistic Colour Code angelegt
    // beterna DAN 18.05.17 #896 Erweiterung für FN-Dokumentenverwaltung
    // beterna DAN 17.11.17 Kreditorfarben
    // beterna OST 12.01.18 [be-commerce]-Umstellung auf Events
    // beterna MTH 15.02.17 Anp. Statistikfarbe
    // beterna SFI 14.08.18 auskommentiert (analog Colours)
    // beterna KWE 25.04.19 - Code-Isolierung: .NET Codeunit entfernt und durch ColorFunctions_GC ersetzt

    Caption = 'Colours Assigned';
    DataCaptionFields = "Item No.", "Colour Code";
    DrillDownPageId = "BET FN Assigned Colours";
    LookupPageId = "BET FN Assigned Colours";
    DataClassification = CustomerContent;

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
            Description = 'Code10=> Code35;';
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

                // beterna DAN 17.11.17 Kreditorfarben..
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
                            if StatisticColour_LT.Get(VendorColours_LT."Edit Statistic Colour Code") then
                                "Colour Description" := StatisticColour_LT.Description;
                    end;
                    "Statistic Colour Code" := VendorColours_LT."Edit Statistic Colour Code";
                    if StatisticColour_LT.Get(VendorColours_LT."Edit Statistic Colour Code") then begin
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
                    // ..beterna DAN 17.11.17 Kreditorfarben
                    Colour_LT.Get("Colour Code");
                    "Colour Description" := Colour_LT.Description;
                    "Statistic Colour Code" := Colour_LT."Statistic Colour Code";
                    "RGB Value (Red)" := Colour_LT."RGB Value (Red)";
                    "RGB Value (Green)" := Colour_LT."RGB Value (Green)";
                    Validate("RGB Value (Blue)", Colour_LT."RGB Value (Blue)");
                end;    // beterna DAN 17.11.17
            end;
        }
        field(4; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            Description = 'Text30=>Text50';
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

                //beterna MTH 15.02.17...
                Item_GT.Get("Item No.");
                FashionSetup_LT.Get();
                if "Statistic Colour Code" <> '' then
                    if FashionSetup_LT."Source for Colour Description" = FashionSetup_LT."Source for Colour Description"::"Statistic Colour" then begin
                        StatisticColour_LT.Get("Statistic Colour Code");
                        "Colour Description" := StatisticColour_LT.Description;
                    end;
                if FashionSetup_LT."Use Vendor Colour as Internal" and Vendor_LT.Get(Item_GT."Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" then begin
                    VendorColours_LT.Get(Item_GT."Vendor No.", "Colour Code");
                    VendorColours_LT."Edit Statistic Colour Code" := "Statistic Colour Code";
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
                //...beterna MTH 15.02.17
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
            Description = 'NOS';
            ToolTip = 'Specifies how the item will be restocked.';
        }
        field(34; NOS; Boolean)
        {
            Caption = 'NOS';
            Description = 'NOS';
            ToolTip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
        }
        field(35; "NOS Starting Date"; Date)
        {
            Caption = 'NOS Starting Date';
            Description = 'NOS';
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
            Description = 'NOS';
            ToolTip = 'Specifies the NOS Ending Date.';
            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                // Fashion NOS
                ReplenishmentMgt_LC.CheckStartEndDate("NOS Starting Date", "NOS Ending Date");
            end;
        }
        field(50; Picture; Media)
        {
            Caption = 'Picture';
            Description = 'PDM';
            ToolTip = 'Specifies the value of the ColourValue field.';
        }
        field(51; "RGB Value (Red)"; Integer)
        {
            Caption = 'RGB Value (Red)';
            Description = 'PDM';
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
            Description = 'PDM';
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
            Description = 'PDM';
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
            Description = 'PDM';
            ToolTip = 'Specifies the RGB-Value.';
            trigger OnValidate()
            begin
                ValidateColour("RGB Value");
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");

                ColorFunctions_GC.ImportColourImageToColourAssigned("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)", Rec);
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

        // beterna DAN 17.11.17 Kreditorfarben
        VendorColoursAssigned_LT.Reset();
        VendorColoursAssigned_LT.SetRange("Item No.", "Item No.");
        VendorColoursAssigned_LT.SetRange("Colour Code", "Colour Code");
        if not VendorColoursAssigned_LT.IsEmpty() then
            VendorColoursAssigned_LT.DeleteAll();
        // ..beterna DAN 17.11.17
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SeasonColour_LT: Record "BET FN Season Colour";
        ColourAllocationToDefaultItemNotAllowedErr: Label 'It is not allowed to allocate Colour to Default Item.';
        SkipInsertSeasonColour: Boolean;
    begin
        Item_GT.Get("Item No.");
        if Item_GT."BET FN Identification Nos Type" = Item_GT."BET FN Identification Nos Type"::Default then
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
        "NOS Starting Date" := Item_GT."BET FN NOS Starting Date";
        "NOS Ending Date" := Item_GT."BET FN NOS Ending Date";
        // ...Fashion NOS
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
        // beterna DAN 17.11.17 Kreditorfarben..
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
            // ..beterna DAN 17.11.17
            Error(RenameNotAllowedErr);
    end;

    var
        Item_GT: Record Item;
        ColorFunctions_GC: Codeunit "BET FN Colour Functions FN";
        FashCheckMgt_GC: Codeunit "BET FN Fashion Check Mgt";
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
        // beterna KWE 12.10.21 disabled ...
        // Clear(Picture);
        // Picture.CreateOutStream(OutStream_L);
        // Width_L := 25;
        // Height_L := 25;
        // ColorFunctions_GC.CreateImageFromColor(Color_P, Width_L, Height_L, OutStream_L);
        // ... beterna KWE 12.10.21 disabled
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeColourCodeOnValidate(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStatisticColourCodeOnValidate(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnInsertInsertSeasonColour(Rec: Record "BET FN Colours Assigned"; Item_GT: Record Item; var SkipInsertSeasonColour: Boolean)
    begin
    end;
}

