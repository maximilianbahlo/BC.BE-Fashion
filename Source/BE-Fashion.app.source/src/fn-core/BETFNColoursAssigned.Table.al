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
    DrillDownPageID = "BET FN Assigned Colours";
    LookupPageID = "BET FN Assigned Colours";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'Code10=> Code35;';
            TableRelation = "BET FN Colour";

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
                Item_LT: Record Item;
                FashionSetup_LT: Record "BET FN Fashion Setup";
                VendorColours_LT: Record "BET FN Vendor Colour";
                Colour_LT: Record "BET FN Colour";
                StatisticColour_LT: Record "BET FN Statistic Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
            begin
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
                            "Colour Description" := VendorColours_LT."Vendor Colour Description";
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
                        VendorColoursAssigned_LT."Vendor Colour Description" := VendorColours_LT."Vendor Colour Description";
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
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'Text30=>Text50';
        }
        field(5; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";

            trigger OnValidate()
            var
                StatisticColour_LT: Record "BET FN Statistic Colour";
                FashionSetup_LT: Record "BET FN Fashion Setup";
                ItemVariant_LT: Record "Item Variant";
                Vendor_LT: Record Vendor;
                VendorColours_LT: Record "BET FN Vendor Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
            begin

                //beterna MTH 15.02.17...
                Item_GT.Get("Item No.");
                FashionSetup_LT.Get();
                if "Statistic Colour Code" <> '' then begin
                    if FashionSetup_LT."Source for Colour Description" = FashionSetup_LT."Source for Colour Description"::"Statistic Colour" then begin
                        StatisticColour_LT.Get("Statistic Colour Code");
                        "Colour Description" := StatisticColour_LT.Description;
                    end;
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

            CalcFormula = Count("BET FN Season Colour" WHERE("Item No." = FIELD("Item No."),
                                                       "Colour Code" = FIELD("Colour Code")));
            Caption = 'Season Colours';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "Last Season"; Code[10])
        {

            CalcFormula = Max("BET FN Season Colour"."Season Code" WHERE("Item No." = FIELD("Item No."),
                                                                   "Colour Code" = FIELD("Colour Code")));
            Caption = 'Last Season';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "Restocking by"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Restocking by';
            Description = 'NOS';
            OptionCaption = ' ,Keep on Stock Quantities,Sales';
            OptionMembers = " ","Keep on Stock Quantities",Sales;
        }
        field(34; NOS; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS';
            Description = 'NOS';
        }
        field(35; "NOS Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Starting Date';
            Description = 'NOS';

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
            DataClassification = CustomerContent;
            Caption = 'NOS Ending Date';
            Description = 'NOS';

            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                // Fashion NOS
                ReplenishmentMgt_LC.CheckStartEndDate("NOS Starting Date", "NOS Ending Date");
            end;
        }
        field(50; Picture; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            Description = 'PDM';
            SubType = Bitmap;
        }
        field(51; "RGB Value (Red)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Red)';
            Description = 'PDM';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
#if ONPREM
                ValidateColour("RGB Value");
#endif
            end;
        }
        field(52; "RGB Value (Green)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Green)';
            Description = 'PDM';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
#if ONPREM
                ValidateColour("RGB Value");
#endif
            end;
        }
        field(53; "RGB Value (Blue)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Blue)';
            Description = 'PDM';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
#if ONPREM
                ValidateColour("RGB Value");
#endif
            end;
        }
        field(54; "Picture (Media)"; MediaSet)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture (Media)';
        }
        field(5138670; "RGB Value"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value';
            Description = 'PDM';

            trigger OnValidate()
            begin
#if ONPREM
                ValidateColour("RGB Value");
#endif
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
        field(5407541; "Webshop Colour"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Colour';
            Description = '[be-commerce]';
            //TableRelation = "BET FN WS Colour";
            ObsoleteState = Pending;
            ObsoleteReason = 'Moved to BE-Commerce';
            ObsoleteTag = 'Isolation BE-Commerce 15913';

        }
        field(5407542; "Webshop Colour Description"; Text[50])
        {
            //CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407569),
            //                                                     Code = FIELD("Webshop Colour"),
            //                                                     "Line Type" = CONST("Table ID")));
            Caption = 'Webshop Colour Description';
            Description = '[be-commerce]';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = 'Moved to BE-Commerce';
            ObsoleteTag = 'Isolation BE-Commerce 15913';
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
        fieldgroup(DropDown; "Colour Code", "Colour Description", "Picture (Media)")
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
    begin
        Item_GT.Get("Item No.");
        if Item_GT."BET FN Identification Nos Type" = Item_GT."BET FN Identification Nos Type"::Default then
            Error(ColourAllocationToDefaultItemNotAllowedErr);

        TestField("Colour Code");

        FashionSetup_LT.Get();
        if FashionSetup_LT."Use Colour Seasons" then begin
            Item_GT.TestField("BET FN Season");
            if not SeasonColour_LT.Get("Item No.", "Colour Code", Item_GT."BET FN Season") then begin
                SeasonColour_LT.Init();
                SeasonColour_LT."Item No." := "Item No.";
                SeasonColour_LT."Colour Code" := "Colour Code";
                SeasonColour_LT."Season Code" := Item_GT."BET FN Season";
                SeasonColour_LT.Insert();
            end;
        end;

        // Fashion NOS...
        "Restocking by" := Item_GT."BET FN Replenishment By";
        NOS := Item_GT."BET FN NOS";
        "NOS Starting Date" := Item_GT."BET FN NOS Starting Date";
        "NOS Ending Date" := Item_GT."BET FN NOS Ending Date";
        // ...Fashion NOS
    end;

    // trigger OnModify()
    // var
    //     WebshopMgt_LC: Codeunit "Webshop Mgt.";
    // begin
    // beterna OST 12.01.18
    // jetzt über Events
    // WebshopMgt_LC.CallUpdateItemFromColour(Rec,xRec,'');   // [be-commerce]
    // end;

    trigger OnRename()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Vendor_LT: Record Vendor;
        Item_LT: Record Item;
        VendorColour_LT: Record "BET FN Vendor Colour";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        PurchaseLine_LT: Record "Purchase Line";
        RenameNotAllowedErr: Label 'Rename not allowed.';
        ColourCodeMustNotBeEmptyErr: Label 'Colour Code cannot be empty.';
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
                PurchaseLine_LT.ModifyAll("BET FN Vendor Colour Desc", VendorColour_LT."Vendor Colour Description");
                PurchaseLine_LT.ModifyAll("BET FN Colour Description", "Colour Description");
                PurchaseLine_LT.ModifyAll("BET FN Colour", "Colour Code");
            end;
        end else
            // ..beterna DAN 17.11.17
            Error(RenameNotAllowedErr);
    end;

    var
        Item_GT: Record Item;
        FashCheckMgt_GC: Codeunit "BET FN Fashion Check Mgt";
        ColorFunctions_GC: Codeunit "BET FN Colour Functions FN";
        RecRefToCheck_GTR: RecordRef;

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
}

