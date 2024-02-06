/// <summary>
/// [cronus-table-extensions]
/// Modules: [sales-bonus] [intercompany] [consignment]
/// </summary>
tableextension 5079201 "BET FN Item Journal Line Ext" extends "Item Journal Line"
{
    // Fashion Keys:  Item No.,Variant Code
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
    // beterna SKe 09.04.2019 Feld 5407701 "Cr. Phys. Invt. for Con. Item" gelöscht, Anp. CopyFromPurchLine() [consignment]-Code (EPIC #12679)
    // beterna KWE 05.08.2019 - Fkt. "InitFields_FN", "GetVariant_FN", "GetEANValues_FN", "GetSalesBonus_FN",
    //                          "GetEAN_FN", "ReservationIsDisabled_FN", "ShowNewDimensions_FN", "CalcGrossSalesPrices_FN",
    //                          "CreateNewDim_FN" in COD5079407 ausgelagert
    //                        - CopyFromSalesHeader(), CopyFromSalesLine(), CopyFromPurchLine(), CopyFromPurchHeader(): FN-Code in COD5407850 ausgelagert

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "BET FN Size Run" <> '' then
                    if "BET FN Identification Nos Type" = "BET FN Identification Nos Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);
                ItemJournalLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));

            trigger OnValidate()
            var
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "BET FN Size" <> '' then
                    if "BET FN Identification Nos Type" = "BET FN Identification Nos Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);
                ItemJournalLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ColourAssi_LT: Record "BET FN Colours Assigned";
                ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
                IdentNoTypeDefaultNotAllowedErr: Label 'Ident No Type Default is not allowed.';
            begin
                if "BET FN Colour" <> '' then
                    if "BET FN Identification Nos Type" = "BET FN Identification Nos Type"::Default then
                        Error(IdentNoTypeDefaultNotAllowedErr);
                if ("Item No." <> '') and ("BET FN Colour" <> '') then begin
                    ColourAssi_LT.Get("Item No.", "BET FN Colour");
                    "BET FN Statistic Colour Code" := ColourAssi_LT."Statistic Colour Code";  // BEDAV USC 15.10.15
                    "BET FN Colour Description" := ColourAssi_LT."Colour Description";
                end;
                ItemJournalLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079219; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = true;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN EAN".Code where("Item No." = field("Item No."));
            ValidateTableRelation = false;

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
                    ItemJournalLineFunctions_LC.GetEANValues_FN("BET FN EAN Code", Rec);
                    if "Entry Type" = "Entry Type"::Transfer then
                        "Unit Amount" := 0;
                end;
            end;
        }
        field(5079225; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field BET FN Vendor Item No 50';
            ObsoleteTag = '23.1';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "BET FN Vendor Item No" <> '' then begin
                    Item_LT.SetCurrentKey("Vendor Item No.");
                    Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No");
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
                Item_LT: Record Item;
                ItemHasVendorItemNoErr: Label 'Item %1 has a Vendor Item No. %2, and not %3.', Comment = '%1, %2, %3';
            begin
                if "BET FN Vendor Item No" <> '' then begin
                    if "Item No." <> '' then begin
                        Item_LT.Get("Item No.");
                        if "BET FN Vendor Item No" <> Item_LT."Vendor Item No." then
                            Error(ItemHasVendorItemNoErr, "Item No.", Item_LT."Vendor Item No.", "BET FN Vendor Item No");
                    end;
                    Item_LT.SetCurrentKey("Vendor Item No.");
                    Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No");
                    if "BET FN Vendor No" <> '' then
                        Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Item_LT.Find('-') then
                        if Item_LT.Next() = 0 then
                            Validate("Item No.", Item_LT."No.")
                        else
                            if Page.RunModal(Page::"Item List", Item_LT) = Action::LookupOK then
                                Validate("Item No.", Item_LT."No.");
                end;
            end;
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
                Item_LT: Record Item;
                ItemHasVendorItemNoErr: Label 'Item %1 has a Vendor Item No. %2, and not %3.', Comment = '%1, %2, %3';
            begin
                if "BET FN Vendor Item No 50" <> '' then begin
                    if "Item No." <> '' then begin
                        Item_LT.Get("Item No.");
                        if "BET FN Vendor Item No 50" <> Item_LT."Vendor Item No." then
                            Error(ItemHasVendorItemNoErr, "Item No.", Item_LT."Vendor Item No.", "BET FN Vendor Item No 50");
                    end;
                    Item_LT.SetCurrentKey("Vendor Item No.");
                    Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No 50");
                    if "BET FN Vendor No" <> '' then
                        Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Item_LT.Find('-') then
                        if Item_LT.Next() = 0 then
                            Validate("Item No.", Item_LT."No.")
                        else
                            if Page.RunModal(Page::"Item List", Item_LT) = Action::LookupOK then
                                Validate("Item No.", Item_LT."No.");
                end;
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
                Item: Record Item;
                ItemIsRelatedToSeasonErr: Label 'Item %1 is related to Season %2.', Comment = '%1, %2';
            begin
                if Item."No." <> "Item No." then
                    Item.Get("Item No.");

                if ("BET FN Season" <> xRec."BET FN Season") and
                   ("Item No." <> '') and
                   (Item."BET FN Season" <> "BET FN Season")
                then
                    Error(ItemIsRelatedToSeasonErr, Item."No.", Item."BET FN Season");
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

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ItemCat_LT: Record "Item Category";
                VATPostingSetup_LT: Record "VAT Posting Setup";
                BETFNItemJnlLineFunctions: Codeunit "BET FN Item Jnl Line Funcs";
            begin
                if "Entry Type" = "Entry Type"::Sale then begin
                    Item_LT.Get("Item No.");
                    Item_LT.TestField(Blocked, false);

                    // if Item_LT."Price Includes VAT" then begin  // BEDAV TK 06.07.2015
                    TestField("BET FN VAT Prod Posting Group");
                    TestField("BET FN VAT Bus Posting Gr Pr");  // BEDAV TK 06.07.2015
                    VATPostingSetup_LT.Get("BET FN VAT Bus Posting Gr Pr", "BET FN VAT Prod Posting Group");

                    case VATPostingSetup_LT."VAT Calculation Type" of
                        VATPostingSetup_LT."VAT Calculation Type"::"Reverse Charge VAT":
                            VATPostingSetup_LT."VAT %" := 0;
                        VATPostingSetup_LT."VAT Calculation Type"::"Sales Tax":
                            Error(
                              MustBeReducedErr +
                              YouCannotChangeErr, VATPostingSetup_LT.FieldCaption("VAT Calculation Type"),
                              VATPostingSetup_LT."VAT Calculation Type");
                    end;
                    "Unit Amount" := Round("BET FN Gross Sales Price LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);

                    if ItemCat_LT.Get("Item Category Code") then
                        if (ItemCat_LT."BET FN Def Calculation Pctg" <> 0) and
                          ("BET FN Identification Nos Type" = "BET FN Identification Nos Type"::Default)
                        then
                            "Unit Cost" := Round(("BET FN Gross Sales Price LCY" / ((1 + ItemCat_LT."BET FN Def Calculation Pctg" / 100))));
                    // end;  // BEDAV TK 06.07.2015
                end;
                if ("BET FN Real Gs Sales Pr LCY" = 0) and ("Entry Type" = "Entry Type"::Sale) then
                    "BET FN Real Gs Sales Pr LCY" := "BET FN Gross Sales Price LCY";
                if ("BET FN Real Gs Sales Pr LCY" <> 0) and ("Entry Type" = "Entry Type"::Sale) then
                    Validate("BET FN Real Gs Sales Pr LCY")
                else
                    "BET FN Discount Amount Gs LCY" := 0;

                "BET FN Valuation Price" := "BET FN Gross Sales Price LCY";

                // [consignment]
                if (Rec."BET FN Gross Sales Price LCY" <> xRec."BET FN Gross Sales Price LCY") then
                    BETFNItemJnlLineFunctions.CalcUnitCostConsignment(Rec);
            end;
        }
        field(5079330; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Realized Gross Sales Price (L.';

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ItemCat_LT: Record "Item Category";
                VATPostingSetup_LT: Record "VAT Posting Setup";
                BETFNItemJnlLineFunctions: Codeunit "BET FN Item Jnl Line Funcs";
                NewUnitPrice_L: Decimal;
                OldUnitPrice_L: Decimal;
            begin
                if "Entry Type" = "Entry Type"::Sale then begin
                    Item_LT.Get("Item No.");
                    Item_LT.TestField(Blocked, false);

                    // if Item_LT."Price Includes VAT" then begin  // BEDAV TK 06.07.2015
                    TestField("BET FN VAT Prod Posting Group");
                    TestField("BET FN VAT Bus Posting Gr Pr");  // BEDAV TK 06.07.2015
                    VATPostingSetup_LT.Get("BET FN VAT Bus Posting Gr Pr", "BET FN VAT Prod Posting Group");

                    case VATPostingSetup_LT."VAT Calculation Type" of
                        VATPostingSetup_LT."VAT Calculation Type"::"Reverse Charge VAT":
                            VATPostingSetup_LT."VAT %" := 0;
                        VATPostingSetup_LT."VAT Calculation Type"::"Sales Tax":
                            Error(
                              MustBeReducedErr +
                              YouCannotChangeErr, VATPostingSetup_LT.FieldCaption("VAT Calculation Type"),
                              VATPostingSetup_LT."VAT Calculation Type");
                    end;
                    if (CurrFieldNo = FieldNo("BET FN Real Gs Sales Pr LCY")) and
                       ("BET FN Gross Sales Price LCY" = 0)
                    then begin
                        "BET FN Gross Sales Price LCY" := "BET FN Real Gs Sales Pr LCY";
                        "BET FN Valuation Price" := "BET FN Gross Sales Price LCY";
                    end;
                    OldUnitPrice_L := Round("BET FN Gross Sales Price LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                    "Unit Amount" := OldUnitPrice_L;

                    // BEDAV AxS 12.05.14..
                    // statt:
                    // if ("Realized Gross Sales Price (L." <> 0) AND
                    //("Realized Gross Sales Price (L." <> "Gross Sales Price (LCY)")
                    // then begin
                    if ("BET FN Real Gs Sales Pr LCY" <> "BET FN Gross Sales Price LCY") then begin
                        // ..BEDAV AxS 12.05.14

                        NewUnitPrice_L := Round("BET FN Real Gs Sales Pr LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                        "Unit Amount" := NewUnitPrice_L;
                        //GrossDiscount_L := (Quantity * "Gross Sales Price (LCY)") -
                        //                   (Quantity * "Realized Gross Sales Price (L.");
                        // BEDAV AxS 12.05.14..
                        // if ("Discount Amount Gross (LCY)" > GrossDiscount_L) OR
                        // ("Discount Amount Gross (LCY)" = 0)
                        // then
                        // ..BEDAV AxS 12.05.14
                        "BET FN Discount Amount Gs LCY" := Quantity * ("BET FN Gross Sales Price LCY" - "BET FN Real Gs Sales Pr LCY");
                        "Discount Amount" := Round("BET FN Discount Amount Gs LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                    end else begin
                        "BET FN Discount Amount Gs LCY" := 0;
                        "Discount Amount" := 0;
                    end;

                    if ("Item No." = "Item Category Code") and ItemCat_LT.Get("Item Category Code") then
                        if (ItemCat_LT."BET FN Def Calculation Pctg" <> 0) and
                           ("BET FN Identification Nos Type" = "BET FN Identification Nos Type"::Default)
                        then
                            "Unit Cost" := Round(("BET FN Gross Sales Price LCY" / ((1 + ItemCat_LT."BET FN Def Calculation Pctg" / 100))));

                    Validate("Unit Amount");
                    // end;  // BEDAV TK 06.07.2015
                end;

                // [consignment]
                if (Rec."BET FN Real Gs Sales Pr LCY" <> xRec."BET FN Real Gs Sales Pr LCY") then
                    BETFNItemJnlLineFunctions.CalcUnitCostConsignment(Rec);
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
        }
        field(5079336; "BET FN Cash Register No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cash Register No.';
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
            ObsoleteState = Pending;
            ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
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
                Item_LT: Record Item;
                VATPostingSetup_LT: Record "VAT Posting Setup";
                GrossDiscount_L: Decimal;
                GrossReduceMustNotBeLargerThanErr: Label 'Gross Reduce must not be larger than %1.', Comment = '%1';
            begin
                GrossDiscount_L := (Quantity * "BET FN Gross Sales Price LCY") -
                                   (Quantity * "BET FN Real Gs Sales Pr LCY");
                if "BET FN Discount Amount Gs LCY" > GrossDiscount_L then
                    Error(GrossReduceMustNotBeLargerThanErr, GrossDiscount_L);
                Item_LT.Get("Item No.");
                if "BET FN Real Gs Sales Pr LCY" <> 0 then
                    Item_LT.TestField("Price Includes VAT", true);
                Item_LT.TestField(Blocked, false);
                if Item_LT."Price Includes VAT" then begin
                    TestField("BET FN VAT Prod Posting Group");
                    VATPostingSetup_LT.Get("BET FN VAT Bus Posting Gr Pr", "BET FN VAT Prod Posting Group");
                    case VATPostingSetup_LT."VAT Calculation Type" of
                        VATPostingSetup_LT."VAT Calculation Type"::"Reverse Charge VAT":
                            VATPostingSetup_LT."VAT %" := 0;
                        VATPostingSetup_LT."VAT Calculation Type"::"Sales Tax":
                            Error(
                              MustBeReducedErr +
                              YouCannotChangeErr, VATPostingSetup_LT.FieldCaption("VAT Calculation Type"),
                              VATPostingSetup_LT."VAT Calculation Type");
                    end;
                    "Discount Amount" := Round("BET FN Discount Amount Gs LCY" / (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                end else
                    "Discount Amount" := "Discount Amount";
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

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                // Fashion WHS...
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("BET FN Item No 2", Item_LT."No. 2");
                // ...Fashion WHS
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                CurrFieldNo_L: Integer;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion WHS...
                if "BET FN Item No 2" <> '' then begin
                    CurrFieldNo_L := CurrFieldNo;
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Item No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
                // ...Fashion WHS
            end;
        }
        field(5232659; "BET FN New Gross Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'New Gross Sales Price (LCY)';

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

    var
        MustBeReducedErr: Label '%1 must be reduced.', Comment = '%1';
        YouCannotChangeErr: Label 'You cannot change %1 when %2 is %3.', Comment = '%1, %2, %3';
}
