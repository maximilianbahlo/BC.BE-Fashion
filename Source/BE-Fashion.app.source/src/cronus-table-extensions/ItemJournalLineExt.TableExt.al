tableextension 5079201 "Item Journal Line Ext" extends "Item Journal Line"
{
    // Fashion Keys:  Item No.,Variant Code
    // Fashion Bonus, IC, KONSI, WHS
    // 
    // BEDAV FL 26.09.14 Brutto VK-Preis (MW) aus der VK-Preistabelle über die "Lagerort Preisgruppe" am Lagerort
    // BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe für Umlagerung befüllen
    // BEPOS LL 150629 New Fields 5053250..5053254
    // BEDAV TK 06.07.2015 Behandlung Geschäftbuchungsgruppe
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 22.02.16 Zentrale EAN FKT.
    // BEDAV SF 10.03.16 new fields 5232680..5232681 LiefDiff
    // BEDAV CZ 14.03.16 Konsignationskennzeichen
    // BEDAV CLI 24.08.16 Fashion-Anpassungen Dimensionen
    // BEDAV DAN 07.10.16 Aufruf Tracking Line unabhängig von Fashion-Einrichtung
    // BEDAV BL 23.12.2016 Item Get() in CopyFromSalesLine korrigiert (#828)
    // 24.01.17 ### ohne Kommentierung ###
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // BEDAV SF 03.02.17 Gesperrt für Einkauf nur für Typ Einkauf prüfen
    // BEDAV TJ 08.02.17 new field 5232682 / Anp. Fkt. CopyFromSalesLine,CopyFromPurchLine
    // BEDAV TJ 13.02.18 Anp. Fkt. CopyFromSalesHeader,CopyFromPurchHeader
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna SFI 08.06.18 #1118 EP Ermittlung
    // beterna BL 30.07.2018 : #1031 CalcGrossSalesPrices_FN nur bei gefüllter Artikelnummer
    // beterna NL 24.08.2018 Erweiterung um Felder von BE-POS
    // beterna CLI 09.12.2018 - Feld 5707 "Product Group Code" - Property ObsoleteState von Removed auf Pending gesetzt um Fehlermeldung zu unterdrücken, Code angepasst
    // beterna SKe 09.04.2019 Feld 5407701 "Cr. Phys. Invt. for Con. Item" gelöscht, Anp. CopyFromPurchLine() KONSI-Code (EPIC #12679)
    // beterna KWE 05.08.2019 - Fkt. "InitFields_FN", "GetVariant_FN", "GetEANValues_FN", "GetSalesBonus_FN",
    //                          "GetEAN_FN", "ReservationIsDisabled_FN", "ShowNewDimensions_FN", "CalcGrossSalesPrices_FN",
    //                          "CreateNewDim_FN" in COD5079407 ausgelagert
    //                        - CopyFromSalesHeader(), CopyFromSalesLine(), CopyFromPurchLine(), CopyFromPurchHeader(): FN-Code in COD5407850 ausgelagert

    fields
    {
        field(5079204; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "Size Run" <> '' then
                    if "Ident Numbers Type" = "Ident Numbers Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);
                ItemJournalLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if Size <> '' then
                    if "Ident Numbers Type" = "Ident Numbers Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);
                ItemJournalLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ColourAssi_LT: Record "Colours Assigned";
                ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if Colour <> '' then
                    if "Ident Numbers Type" = "Ident Numbers Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);
                if ("Item No." <> '') and (Colour <> '') then begin
                    ColourAssi_LT.Get("Item No.", Colour);
                    "Statistic Colour Code" := ColourAssi_LT."Statistic Colour Code";  // BEDAV USC 15.10.15
                    "Colour Description" := ColourAssi_LT."Colour Description";
                end;
                ItemJournalLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079217; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 14.10.15';
            Editable = false;
            TableRelation = "Statistic Colour";
        }
        field(5079219; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = true;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            TableRelation = EAN;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
                ControlNo_L: Code[1];
                LengthMustBeErr: Label 'Length must be 13.';
                WrongEANErr: Label 'Wrong EAN.';
            begin
                if "EAN-Code" <> '' then begin
                    if StrLen("EAN-Code") <> 13 then
                        Error(LengthMustBeErr);
                    ControlNo_L := CopyStr("EAN-Code", 13, 1);
                    if ControlNo_L <> Format(StrCheckSum(CopyStr("EAN-Code", 1, 12), '131313131313')) then
                        Error(WrongEANErr);
                    ItemJournalLineFunctions_LC.GetEANValues_FN("EAN-Code", Rec);
                    if "Entry Type" = "Entry Type"::Transfer then
                        "Unit Amount" := 0;
                end;
            end;
        }
        field(5079225; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "Vendor Item No." <> '' then begin
                    Item_LT.SetCurrentKey("Vendor Item No.");
                    Item_LT.SetRange("Vendor Item No.", "Vendor Item No.");
                    if "Vendor No." <> '' then
                        Item_LT.SetRange("Vendor No.", "Vendor No.");
                    if Page.RunModal(Page::"Item List", Item_LT) = Action::LookupOK then
                        Validate("Item No.", Item_LT."No.");
                end else begin
                    Item_LT.SetCurrentKey("Vendor No.");
                    if "Vendor No." <> '' then
                        Item_LT.SetRange("Vendor No.", "Vendor No.");
                    if Page.RunModal(Page::"Item List", Item_LT) = Action::LookupOK then
                        Validate("Item No.", Item_LT."No.");
                end;
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ItemHasVendorItemNoErr: Label 'Item %1 has a Vendor Item No. %2, and not %3.', Comment = '%1, %2, %3';
            begin
                if "Vendor Item No." <> '' then begin
                    if "Item No." <> '' then begin
                        Item_LT.Get("Item No.");
                        if "Vendor Item No." <> Item_LT."Vendor Item No." then
                            Error(ItemHasVendorItemNoErr, "Item No.", Item_LT."Vendor Item No.", "Vendor Item No.");
                    end;
                    Item_LT.SetCurrentKey("Vendor Item No.");
                    Item_LT.SetRange("Vendor Item No.", "Vendor Item No.");
                    if "Vendor No." <> '' then
                        Item_LT.SetRange("Vendor No.", "Vendor No.");
                    if Item_LT.Find('-') then
                        if Item_LT.Next() = 0 then
                            Validate("Item No.", Item_LT."No.")
                        else
                            if Page.RunModal(Page::"Item List", Item_LT) = Action::LookupOK then
                                Validate("Item No.", Item_LT."No.");
                end;
            end;
        }
        field(5079226; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(5079230; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = Season;

            trigger OnLookup()
            var
                Item: Record Item;
                ItemIsRelatedToSeasonErr: Label 'Item %1 is related to Season %2.', Comment = '%1, %2';
            begin
                if Item."No." <> "Item No." then
                    Item.Get("Item No.");

                if (Season <> xRec.Season) and
                   ("Item No." <> '') and
                   (Item.Season <> Season)
                then
                    Error(ItemIsRelatedToSeasonErr, Item."No.", Item.Season);
            end;
        }
        field(5079231; "Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            TableRelation = "Sales Zone";
        }
        field(5079256; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = Season;
        }
        field(5079257; "Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            Editable = false;
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        field(5079265; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
        }
        field(5079270; "Source Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Purchaser Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079271; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
            Editable = false;
        }
        field(5079280; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Editable = false;
            TableRelation = Division;
        }
        field(5079281; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "Main Waregroup";
        }
        field(5079282; "Campaign No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign No.';
            TableRelation = Campaign;
        }
        field(5079310; "Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Label Price (LCY)';
        }
        field(5079311; "Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Type';
            TableRelation = "Label Type";
        }
        field(5079315; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';

            trigger OnValidate()
            var
                ItemCat_LT: Record "Item Category";
                Item_LT: Record Item;
                VATPostingSetup_LT: Record "VAT Posting Setup";
            begin
                if "Entry Type" = "Entry Type"::Sale then begin
                    Item_LT.Get("Item No.");
                    Item_LT.TestField(Blocked, false);

                    // IF Item_LT."Price Includes VAT" then begin  // BEDAV TK 06.07.2015
                    TestField("VAT Prod. Posting Group");
                    TestField("VAT Bus. Posting Gr. (Price)");  // BEDAV TK 06.07.2015
                    VATPostingSetup_LT.Get("VAT Bus. Posting Gr. (Price)", "VAT Prod. Posting Group");

                    case VATPostingSetup_LT."VAT Calculation Type" of
                        VATPostingSetup_LT."VAT Calculation Type"::"Reverse Charge VAT":
                            VATPostingSetup_LT."VAT %" := 0;
                        VATPostingSetup_LT."VAT Calculation Type"::"Sales Tax":
                            Error(
                              MustBeReducedErr +
                              YouCannotChangeErr, VATPostingSetup_LT.FieldCaption("VAT Calculation Type"),
                              VATPostingSetup_LT."VAT Calculation Type");
                    end;
                    "Unit Amount" := Round("Gross Sales Price (LCY)" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);

                    if ItemCat_LT.Get("Item Category Code") then
                        if (ItemCat_LT."Def. Calculation %" <> 0) and
                          ("Ident Numbers Type" = "Ident Numbers Type"::Default)
                        then
                            "Unit Cost" := Round(("Gross Sales Price (LCY)" / ((1 + ItemCat_LT."Def. Calculation %" / 100))));
                    // end;  // BEDAV TK 06.07.2015
                end;
                if ("Realized Gross Sales Price (L." = 0) and ("Entry Type" = "Entry Type"::Sale) then
                    "Realized Gross Sales Price (L." := "Gross Sales Price (LCY)";
                if ("Realized Gross Sales Price (L." <> 0) and ("Entry Type" = "Entry Type"::Sale) then
                    Validate("Realized Gross Sales Price (L.")
                else
                    "Discount Amount Gross (LCY)" := 0;

                "Valuation Price" := "Gross Sales Price (LCY)";
            end;
        }
        field(5079330; "Realized Gross Sales Price (L."; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Realized Gross Sales Price (L.';

            trigger OnValidate()
            var
                ItemCat_LT: Record "Item Category";
                Item_LT: Record Item;
                VATPostingSetup_LT: Record "VAT Posting Setup";
                OldUnitPrice_L: Decimal;
                NewUnitPrice_L: Decimal;
            begin
                if "Entry Type" = "Entry Type"::Sale then begin
                    Item_LT.Get("Item No.");
                    if "Realized Gross Sales Price (L." <> 0 then
                        Item_LT.TestField("Price Includes VAT", true);
                    Item_LT.TestField(Blocked, false);

                    // IF Item_LT."Price Includes VAT" then begin  // BEDAV TK 06.07.2015
                    TestField("VAT Prod. Posting Group");
                    TestField("VAT Bus. Posting Gr. (Price)");  // BEDAV TK 06.07.2015
                    VATPostingSetup_LT.Get("VAT Bus. Posting Gr. (Price)", "VAT Prod. Posting Group");

                    case VATPostingSetup_LT."VAT Calculation Type" of
                        VATPostingSetup_LT."VAT Calculation Type"::"Reverse Charge VAT":
                            VATPostingSetup_LT."VAT %" := 0;
                        VATPostingSetup_LT."VAT Calculation Type"::"Sales Tax":
                            Error(
                              MustBeReducedErr +
                              YouCannotChangeErr, VATPostingSetup_LT.FieldCaption("VAT Calculation Type"),
                              VATPostingSetup_LT."VAT Calculation Type");
                    end;
                    if (CurrFieldNo = FieldNo("Realized Gross Sales Price (L.")) and
                       ("Gross Sales Price (LCY)" = 0)
                    then begin
                        "Gross Sales Price (LCY)" := "Realized Gross Sales Price (L.";
                        "Valuation Price" := "Gross Sales Price (LCY)";
                    end;
                    OldUnitPrice_L := Round("Gross Sales Price (LCY)" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                    "Unit Amount" := OldUnitPrice_L;

                    // BEDAV AxS 12.05.14..
                    // statt:
                    // IF ("Realized Gross Sales Price (L." <> 0) AND
                    //("Realized Gross Sales Price (L." <> "Gross Sales Price (LCY)")
                    // then begin
                    if ("Realized Gross Sales Price (L." <> "Gross Sales Price (LCY)") then begin
                        // ..BEDAV AxS 12.05.14

                        NewUnitPrice_L := Round("Realized Gross Sales Price (L." / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                        "Unit Amount" := NewUnitPrice_L;
                        //GrossDiscount_L := (Quantity * "Gross Sales Price (LCY)") -
                        //                   (Quantity * "Realized Gross Sales Price (L.");
                        // BEDAV AxS 12.05.14..
                        // IF ("Discount Amount Gross (LCY)" > GrossDiscount_L) OR
                        // ("Discount Amount Gross (LCY)" = 0)
                        // THEN
                        // ..BEDAV AxS 12.05.14
                        "Discount Amount Gross (LCY)" := Quantity * ("Gross Sales Price (LCY)" - "Realized Gross Sales Price (L.");
                        "Discount Amount" := Round("Discount Amount Gross (LCY)" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                    end else begin
                        "Discount Amount Gross (LCY)" := 0;
                        "Discount Amount" := 0;
                    end;

                    if ("Item No." = "Item Category Code") and ItemCat_LT.Get("Item Category Code") then
                        if (ItemCat_LT."Def. Calculation %" <> 0) and
                           ("Ident Numbers Type" = "Ident Numbers Type"::Default)
                        then
                            "Unit Cost" := Round(("Gross Sales Price (LCY)" / ((1 + ItemCat_LT."Def. Calculation %" / 100))));

                    Validate("Unit Amount");
                    // end;  // BEDAV TK 06.07.2015
                end;
            end;
        }
        field(5079331; "Gross Staff Disc. Gr. (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Gross Staff Disc. Gr. (LCY)';
        }
        field(5079335; "Sale Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale Time';
        }
        field(5079336; "Cash Register No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cash Register No.';
        }
        field(5079337; "Sales Bonus"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Bonus';
            TableRelation = "Sales Bonus";
        }
        field(5079340; "From Import"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'From Import';
        }
        field(5079341; "Staff Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Staff Discount %';
        }
        field(5079351; FDim1; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "Fashion Dimension 1";
        }
        field(5079352; FDim2; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "Fashion Dimension 2";
        }
        field(5079353; FDim3; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "Fashion Dimension 2";
        }
        field(5079354; FDim4; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "Fashion Dimension 4";
        }
        field(5079355; FDim5; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "Fashion Dimension 5";
        }
        field(5079356; FDim6; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "Fashion Dimension 6";
        }
        field(5079357; FDim7; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "Fashion Dimension 7";
        }
        field(5079358; FDim8; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "Fashion Dimension 8";
        }
        field(5079359; FDim9; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "Fashion Dimension 9";
        }
        field(5079360; FDim10; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "Fashion Dimension 10";
        }
        field(5079361; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = Agent;
        }
        field(5079366; "Order Type (fix)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = IF ("Entry Type" = CONST(Purchase)) "Order Type".Code WHERE(Type = CONST(Purchase))
            ELSE
            IF ("Entry Type" = CONST(Sale)) "Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(5079368; "Discount Amount Gross (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Gross (LCY)';

            trigger OnValidate()
            var
                Item_LT: Record Item;
                VATPostingSetup_LT: Record "VAT Posting Setup";
                GrossDiscount_L: Decimal;
                GrossReduceMustNotBeLargerThanErr: Label 'Gross Reduce must not be larger than %1.', Comment = '%1';
            begin
                GrossDiscount_L := (Quantity * "Gross Sales Price (LCY)") -
                                   (Quantity * "Realized Gross Sales Price (L.");
                if "Discount Amount Gross (LCY)" > GrossDiscount_L then
                    Error(GrossReduceMustNotBeLargerThanErr, GrossDiscount_L);
                Item_LT.Get("Item No.");
                if "Realized Gross Sales Price (L." <> 0 then
                    Item_LT.TestField("Price Includes VAT", true);
                Item_LT.TestField(Blocked, false);
                if Item_LT."Price Includes VAT" then begin
                    TestField("VAT Prod. Posting Group");
                    VATPostingSetup_LT.Get("VAT Bus. Posting Gr. (Price)", "VAT Prod. Posting Group");
                    case VATPostingSetup_LT."VAT Calculation Type" of
                        VATPostingSetup_LT."VAT Calculation Type"::"Reverse Charge VAT":
                            VATPostingSetup_LT."VAT %" := 0;
                        VATPostingSetup_LT."VAT Calculation Type"::"Sales Tax":
                            Error(
                              MustBeReducedErr +
                              YouCannotChangeErr, VATPostingSetup_LT.FieldCaption("VAT Calculation Type"),
                              VATPostingSetup_LT."VAT Calculation Type");
                    end;
                    "Discount Amount" := Round("Discount Amount Gross (LCY)" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                end else
                    "Discount Amount" := "Discount Amount";
            end;
        }
        field(5079382; "Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079390; "Shipment Posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Posted';
        }
        field(5079391; "VAT Bus. Posting Gr. (Price)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079392; "VAT Prod. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Product Posting Group";
        }
        field(5079400; "Valuation Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Price';
            Editable = false;
        }
        field(5079401; "Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            Description = 'FN Bonus BEDAV THK 23.03.14';
            TableRelation = Contact;
        }
        field(5232650; "Whse. Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232651; "Whse. Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232652; "Whse. Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232653; "Whse. Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232654; "Whse. Source Subline No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Description = 'FN WHS';
            Editable = false;
        }
        field(5232655; "Whse. Source Document"; Option)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Document';
            Description = 'FN WHS';
            Editable = false;
            OptionCaption = ',S. Order,S. Invoice,S. Credit Memo,S. Return Order,P. Order,P. Invoice,P. Credit Memo,P. Return Order,Inb. Transfer,Outb. Transfer,Prod. Consumption,Item Jnl.,Phys. Invt. Jnl.,Reclass. Jnl.,Consumption Jnl.,Output Jnl.,BOM Jnl.,Serv Order,Whse. Receipt,Transfer';
            OptionMembers = ,"S. Order","S. Invoice","S. Credit Memo","S. Return Order","P. Order","P. Invoice","P. Credit Memo","P. Return Order","Inb. Transfer","Outb. Transfer","Prod. Consumption","Item Jnl.","Phys. Invt. Jnl.","Reclass. Jnl.","Consumption Jnl.","Output Jnl.","BOM Jnl.","Serv Order","Whse. Receipt",Transfer;
        }
        field(5232656; "Whse. Source Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code';
            Description = 'FN WHS';
            Editable = false;
            TableRelation = "Source Code";
        }
        field(5232657; "Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone Code';
            Description = 'FN WHS';
            Editable = false;
            NotBlank = true;
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5232658; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN WHS';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                // Fashion WHS...
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
                // ...Fashion WHS
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                CurrFieldNo_L: Integer;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion WHS...
                if "Item No. 2" <> '' then begin
                    CurrFieldNo_L := CurrFieldNo;
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
                // ...Fashion WHS
            end;
        }
        field(5232659; "New Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'New Gross Sales Price (LCY)';
            Description = 'FN, FL 29.09.14';

            trigger OnValidate()
            begin
                "New Valuation Price" := "New Gross Sales Price (LCY)";
            end;
        }
        field(5232660; "New Valuation Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Valuation Price';
            Description = 'FN, FL 29.09.14';
            Editable = false;
        }
        field(5232661; "Is IC Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is IC Sale';
            Description = 'FN IC BEDAV FL 15.10.14';
        }
        field(5232662; "Container No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container No.';
            Description = 'FN WHS';
        }
        field(5232663; "New Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'New Zone Code';
            Description = 'FN WHS';
            Editable = false;
            NotBlank = true;
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("New Location Code"));
        }
        field(5232680; "Origin Purch. Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin Order No.';
            Description = 'FN LDIFF BEDAV SF 10.03.16';
        }
        field(5232681; "Receipt Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Receipt Correction';
            Description = 'FN LDIFF BEDAV SF 10.03.16';
        }
        field(5232682; "Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany-Posting';
            Description = 'FN BEDAV TJ 08.02.17';
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407702; "Phys. Inventory Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Doc. No.';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            Editable = false;
        }
    }

    var
        MustBeReducedErr: Label '%1 must be reduced.', Comment = '%1';
        YouCannotChangeErr: Label 'You cannot change %1 when %2 is %3.', Comment = '%1, %2, %3';
}
