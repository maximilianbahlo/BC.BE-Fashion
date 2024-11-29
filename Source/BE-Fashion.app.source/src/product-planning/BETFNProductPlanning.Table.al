/// <summary>
/// [product-planning]
/// Modules: 
/// </summary>
table 5079305 "BET FN Product Planning"
{
    // BEDAV USC 15.10.15 + 27.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 09.12.2018 - Feld 26 Product Group Code im Zuge Upgrade auf BC130 gelöscht
    //                        - Key "Season,Item No.,Colour,Vendor No.,Division,Item Category Code,Product Group Code" angepasst
    //                        - Code angepasst
    //                        - Parameter in Fkt. "FindPlan" gelöscht
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 61 No. Series

    Caption = 'Product Planning';
    DrillDownPageId = "BET FN Product Planning List";
    LookupPageId = "BET FN Product Planning List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            trigger OnValidate()
            begin
                if Code <> xRec.Code then begin
                    FashSetup_GT.Get();
                    NoSeries.TestManual(FashSetup_GT.Productplanning);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(3; "Plan Type"; Option)
        {
            Caption = 'Plan Type';
            InitValue = Item;
            OptionCaption = 'Colour,Item,Vendor,Product Group,Item Category,Division';
            OptionMembers = Colour,Item,Vendor,"Product Group","Item Category",Division;
            ToolTip = 'Specifies the Plan Type.';
            trigger OnValidate()
            begin
                TestField(Code);
            end;
        }
        field(21; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(22; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(23; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(24; Division; Code[10])
        {
            Caption = 'Divison Code';
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division.';
        }
        field(25; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(50; "Delivery Type"; Option)
        {
            Caption = 'Delivery Type';
            OptionCaption = 'Date,Periodicly';
            OptionMembers = Date,Periodicly;
            ToolTip = 'Specifies the Delivery Type.';
        }
        field(51; "1. Delivery Date"; Date)
        {
            Caption = '1. Delivery Date';
            ToolTip = 'Specifies the first Delivery Date.';
        }
        field(52; "Delivery Rhythm"; DateFormula)
        {
            Caption = 'Delivery Rhythm';
            ToolTip = 'Specifies the Delivery Rhythm.';
        }
        field(54; "Creating Date"; Date)
        {
            Caption = 'Creating Date';
            Editable = false;
            ToolTip = 'Specifies the Creating Date.';
        }
        field(55; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the End Date.';
        }
        field(60; "Not activ"; Boolean)
        {
            Caption = 'Not activ';
            InitValue = true;
            ToolTip = 'Specifies if product planning is inactive.';
            trigger OnValidate()
            begin
                if not "Not activ" then
                    TestField("End Date");
            end;
        }
        field(61; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; Season, "Item No.", Colour, "Vendor No.", Division, "Item Category Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        FashSetup_GT.Get();
        if Code = '' then begin
            FashSetup_GT.TestField(Productplanning);
            if NoSeries.AreRelated(FashSetup_GT.Productplanning, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashSetup_GT.Productplanning;
            Code := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Creating Date" := WorkDate();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        FashSetup_GT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        CompanyName_G: Text[30];

    /// <summary>
    /// FindPlan.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="VendorNo_P">Code[20].</param>
    /// <param name="DivisCode_P">Code[10].</param>
    /// <param name="ItemCatCode_P">Code[20].</param>
    /// <param name="SeasCode_P">Code[10].</param>
    /// <param name="FirstDeliveryDate_P">Date.</param>
    /// <param name="PlanningCode_P">VAR Code[10].</param>
    /// <returns>Return variable FullAvailabDate of type Date.</returns>
    [Obsolete('#32253 Pending removal - PlanningCode_P length 10-> 20. ', '24.2')]
    procedure FindPlan(ItemNo_P: Code[20]; ColourCode_P: Code[35]; VendorNo_P: Code[20]; DivisCode_P: Code[10]; ItemCatCode_P: Code[20]; SeasCode_P: Code[10]; FirstDeliveryDate_P: Date; var PlanningCode_P: Code[10]) FullAvailabDate: Date
    var
        Divis_LT: Record "BET FN Division";
        Plan_LT: Record "BET FN Product Planning";
        Season_LT: Record "BET FN Season";
        Item_LT: Record Item;
        ItemCat_LT: Record "Item Category";
        Vend_LT: Record Vendor;
        Found_L: Boolean;
    begin
        // BEDAV USC 27.10.15 ColourCode_P Code10 => Code35
        // beterna CLI 09.12.2018 Parameter ProdGroupCode_P gelöscht, Variable ProdGroup_LT gelöscht
        Found_L := false;
        if not Season_LT.Get(SeasCode_P) then begin
            FullAvailabDate := 0D;
            PlanningCode_P := '';
            exit;
        end;
        Plan_LT.Reset();

        if CompanyName_G <> '' then
            Plan_LT.ChangeCompany(CompanyName_G);

        Plan_LT.SetRange(Season, SeasCode_P);
        Plan_LT.SetRange("Not activ", false);
        Plan_LT.SetFilter("End Date", '>%1', WorkDate());

        // Farbe
        if (ColourCode_P <> '') and (ItemNo_P <> '') then begin
            Item_LT.Get(ItemNo_P);
            Plan_LT.SetRange("Plan Type", Plan_LT."Plan Type"::Colour);
            Plan_LT.SetRange("Item No.", ItemNo_P);
            Plan_LT.SetRange(Colour, ColourCode_P);
            if not Plan_LT.IsEmpty() then begin
                Found_L := true;
                Plan_LT.Find('-');
            end else
                Plan_LT.SetRange(Colour);
        end;

        // Artikel
        if not Found_L then
            if ItemNo_P <> '' then begin
                Plan_LT.SetRange("Plan Type", Plan_LT."Plan Type"::Item);
                if not Plan_LT.IsEmpty() then begin
                    Found_L := true;
                    Plan_LT.Find('-');
                end else
                    Plan_LT.SetRange(Plan_LT."Item No.");
            end;

        // Lieferant
        if not Found_L then
            if VendorNo_P <> '' then begin
                Vend_LT.Get(VendorNo_P);
                Plan_LT.SetRange("Plan Type", Plan_LT."Plan Type"::Vendor);
                Plan_LT.SetRange("Vendor No.", VendorNo_P);
                if not Plan_LT.IsEmpty() then begin
                    Found_L := true;
                    Plan_LT.Find('-');
                end else
                    Plan_LT.SetRange(Plan_LT."Vendor No.");
            end;

        // beterna CLI 09.12.2018...
        // // Produktgruppe
        // if not Found_L then begin
        //  if (ProdGroupCode_P <>'') and (ItemCatCode_P <> '') then begin
        //    ItemCat_LT.Get(ItemCatCode_P);
        //    ProdGroup_LT.Get(ItemCatCode_P,ProdGroupCode_P);
        //    Plan_LT.SetRange("Plan Type",Plan_LT."Plan Type"::"Product Group");
        //    Plan_LT.SetRange("Product Group Code",ProdGroupCode_P);
        //    Plan_LT.SetRange("Item Category Code",ItemCatCode_P);
        //    if not Plan_LT.IsEmpty() then begin
        //      Found_L := true;
        //      Plan_LT.Find('-');
        //    end else begin
        //      Plan_LT.SetRange("Product Group Code");
        //      Plan_LT.SetRange("Item Category Code");
        //    end;
        //  end;
        // end;
        // ...beterna CLI 09.12.2018

        // Warengruppe
        if not Found_L then
            if ItemCatCode_P <> '' then begin
                ItemCat_LT.Get(ItemCatCode_P);
                Plan_LT.SetRange("Plan Type", Plan_LT."Plan Type"::"Item Category");
                Plan_LT.SetRange("Item Category Code", ItemCatCode_P);
                if not Plan_LT.IsEmpty() then begin
                    Found_L := true;
                    Plan_LT.Find('-');
                end else
                    Plan_LT.SetRange("Item Category Code");
            end;

        // Abteilung
        if not Found_L then
            if DivisCode_P <> '' then begin
                Divis_LT.Get(DivisCode_P);
                Plan_LT.SetRange("Plan Type", Plan_LT."Plan Type"::Division);
                Plan_LT.SetRange(Division, DivisCode_P);
                if not Plan_LT.IsEmpty() then begin
                    Found_L := true;
                    Plan_LT.Find('-');
                end else
                    Plan_LT.SetRange(Division, DivisCode_P);
            end;

        if not Found_L then begin
            FullAvailabDate := 0D;
            PlanningCode_P := '';
        end else begin
#pragma warning disable AA0139
            PlanningCode_P := Plan_LT.Code;
#pragma warning restore AA0139
            if Plan_LT."Delivery Type" = Plan_LT."Delivery Type"::Date then
                FullAvailabDate := Plan_LT."1. Delivery Date"
            else
                FullAvailabDate := CalcDate(Plan_LT."Delivery Rhythm", FirstDeliveryDate_P);
        end;
    end;

    /// <summary>
    /// FindProductPlan.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="VendorNo">Code[20].</param>
    /// <param name="DivisCode">Code[10].</param>
    /// <param name="ItemCatCode">Code[20].</param>
    /// <param name="SeasCode">Code[10].</param>
    /// <param name="FirstDeliveryDate">Date.</param>
    /// <param name="PlanningCode">VAR Code[20].</param>
    /// <returns>Return variable FullAvailabDate of type Date.</returns>
    procedure FindProductPlan(ItemNo: Code[20]; ColourCode: Code[35]; VendorNo: Code[20]; DivisCode: Code[10]; ItemCatCode: Code[20]; SeasCode: Code[10]; FirstDeliveryDate: Date; var PlanningCode: Code[20]) FullAvailabDate: Date
    var
        Divis: Record "BET FN Division";
        Plan: Record "BET FN Product Planning";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        ItemCat: Record "Item Category";
        Vendor: Record Vendor;
        Found: Boolean;
    begin
        Found := false;
        if not BETFNSeason.Get(SeasCode) then begin
            FullAvailabDate := 0D;
            PlanningCode := '';
            exit;
        end;
        Plan.Reset();

        if CompanyName_G <> '' then
            Plan.ChangeCompany(CompanyName_G);

        Plan.SetRange(Season, SeasCode);
        Plan.SetRange("Not activ", false);
        Plan.SetFilter("End Date", '>%1', WorkDate());

        // Farbe
        if (ColourCode <> '') and (ItemNo <> '') then begin
            Item.Get(ItemNo);
            Plan.SetRange("Plan Type", Plan."Plan Type"::Colour);
            Plan.SetRange("Item No.", ItemNo);
            Plan.SetRange(Colour, ColourCode);
            if not Plan.IsEmpty() then begin
                Found := true;
                Plan.Find('-');
            end else
                Plan.SetRange(Colour);
        end;

        // Artikel
        if not Found then
            if ItemNo <> '' then begin
                Plan.SetRange("Plan Type", Plan."Plan Type"::Item);
                if not Plan.IsEmpty() then begin
                    Found := true;
                    Plan.Find('-');
                end else
                    Plan.SetRange(Plan."Item No.");
            end;

        // Lieferant
        if not Found then
            if VendorNo <> '' then begin
                Vendor.Get(VendorNo);
                Plan.SetRange("Plan Type", Plan."Plan Type"::Vendor);
                Plan.SetRange("Vendor No.", VendorNo);
                if not Plan.IsEmpty() then begin
                    Found := true;
                    Plan.Find('-');
                end else
                    Plan.SetRange(Plan."Vendor No.");
            end;

        // Warengruppe
        if not Found then
            if ItemCatCode <> '' then begin
                ItemCat.Get(ItemCatCode);
                Plan.SetRange("Plan Type", Plan."Plan Type"::"Item Category");
                Plan.SetRange("Item Category Code", ItemCatCode);
                if not Plan.IsEmpty() then begin
                    Found := true;
                    Plan.Find('-');
                end else
                    Plan.SetRange("Item Category Code");
            end;

        // Abteilung
        if not Found then
            if DivisCode <> '' then begin
                Divis.Get(DivisCode);
                Plan.SetRange("Plan Type", Plan."Plan Type"::Division);
                Plan.SetRange(Division, DivisCode);
                if not Plan.IsEmpty() then begin
                    Found := true;
                    Plan.Find('-');
                end else
                    Plan.SetRange(Division, DivisCode);
            end;

        if not Found then begin
            FullAvailabDate := 0D;
            PlanningCode := '';
        end else begin
            PlanningCode := Plan.Code;
            if Plan."Delivery Type" = Plan."Delivery Type"::Date then
                FullAvailabDate := Plan."1. Delivery Date"
            else
                FullAvailabDate := CalcDate(Plan."Delivery Rhythm", FirstDeliveryDate);
        end;
    end;

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="OldPlanning_PT">Record "BET FN Product Planning".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(OldPlanning_PT: Record "BET FN Product Planning"): Boolean
    var
        ProdPlanning_LT: Record "BET FN Product Planning";
    begin
        ProdPlanning_LT := Rec;
        FashSetup_GT.Get();
        FashSetup_GT.TestField(Productplanning);
        if NoSeries.LookupRelatedNoSeries(FashSetup_GT.Productplanning, OldPlanning_PT."No. Series", ProdPlanning_LT."No. Series") then begin
            Rec := ProdPlanning_LT;
            Rec.Code := NoSeries.GetNextNo(ProdPlanning_LT."No. Series");
            exit(true);
        end;

    end;

    /// <summary>
    /// SetCompanyName.
    /// </summary>
    /// <param name="CompanyName_P">Text[30].</param>
    procedure SetCompanyName(CompanyName_P: Text[30])
    begin
        CompanyName_G := CompanyName_P;
    end;

    /// <summary>
    /// PlanExistsForItem.
    /// </summary>
    /// <param name="Item_PT">Record Item.</param>
    /// <param name="ProdPlanning_PT">VAR Record "BET FN Product Planning".</param>
    /// <returns>Return variable Found of type Boolean.</returns>
    procedure PlanExistsForItem(Item_PT: Record Item; var ProdPlanning_PT: Record "BET FN Product Planning") Found: Boolean
    var
        ColourAssi_LT: Record "BET FN Colours Assigned";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        Colours_L: Text[250];
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Current Purchase Season" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Current Purchase Season"));

        ColourAssi_LT.Reset();
        ColourAssi_LT.SetRange("Item No.", Item_PT."No.");
        if ColourAssi_LT.Find('-') then
            repeat
                Colours_L := CopyStr(Colours_L + ColourAssi_LT."Colour Code" + '|', 1, MaxStrLen(Colours_L));
            until ColourAssi_LT.Next() = 0;
        Colours_L := DelChr(Colours_L, '>', '|');

        Found := false;
        ProdPlanning_PT.Reset();
        ProdPlanning_PT.SetRange(Season, FashionSetup_LT."Current Purchase Season");
        ProdPlanning_PT.SetRange("Not activ", false);
        ProdPlanning_PT.SetFilter("End Date", '>%1', WorkDate());

        // Colour
        if Colours_L <> '' then begin
            ProdPlanning_PT.SetRange("Plan Type", ProdPlanning_PT."Plan Type"::Colour);
            ProdPlanning_PT.SetRange("Item No.", Item_PT."No.");
            ProdPlanning_PT.SetFilter(Colour, Colours_L);
            if ProdPlanning_PT.Find('-') then begin
                Found := true;
                repeat
                    ProdPlanning_PT.Mark(true);
                until ProdPlanning_PT.Next() = 0;
            end;
            ProdPlanning_PT.SetRange(Colour);

            // Item
            ProdPlanning_PT.SetRange("Plan Type", ProdPlanning_PT."Plan Type"::Item);
            if ProdPlanning_PT.Find('-') then begin
                Found := true;
                repeat
                    ProdPlanning_PT.Mark(true);
                until ProdPlanning_PT.Next() = 0;
            end;
        end;
        ProdPlanning_PT.SetRange("Item No.");

        // Vendor
        if not Found then
            if Item_PT."Vendor No." <> '' then begin
                ProdPlanning_PT.SetRange("Plan Type", ProdPlanning_PT."Plan Type"::Vendor);
                ProdPlanning_PT.SetRange("Vendor No.", Item_PT."Vendor No.");
                if ProdPlanning_PT.Find('-') then begin
                    Found := true;
                    repeat
                        ProdPlanning_PT.Mark(true);
                    until ProdPlanning_PT.Next() = 0;
                end;
            end;
        ProdPlanning_PT.SetRange("Vendor No.");

        // Product Group
        if not Found then begin
            // beterna CLI 09.12.2018...
            //  if (Item_PT."Product Group Code" <> '') and (Item_PT."Item Category Code" <> '') then begin
            //    ProdPlanning_PT.SetRange("Plan Type",ProdPlanning_PT."Plan Type"::"Product Group");
            //    ProdPlanning_PT.SetRange("Product Group Code",Item_PT."Product Group Code");
            //    ProdPlanning_PT.SetRange("Item Category Code",Item_PT."Item Category Code");
            //    if ProdPlanning_PT.Find('-') then begin
            //      Found := true;
            //      repeat
            //        ProdPlanning_PT.MARK(true);
            //      until ProdPlanning_PT.Next() = 0;
            //    end;
            //    ProdPlanning_PT.SetRange("Product Group Code");
            //    ProdPlanning_PT.SetRange("Item Category Code");
            //  end;
            // ...beterna CLI 09.12.2018

            // Item Category
            if Item_PT."Item Category Code" <> '' then begin
                ProdPlanning_PT.SetRange("Plan Type", ProdPlanning_PT."Plan Type"::"Item Category");
                ProdPlanning_PT.SetRange("Item Category Code", Item_PT."Item Category Code");
                if ProdPlanning_PT.Find('-') then begin
                    Found := true;
                    repeat
                        ProdPlanning_PT.Mark(true);
                    until ProdPlanning_PT.Next() = 0;
                end;
                ProdPlanning_PT.SetRange("Item Category Code");
            end;

            // Division
            if Item_PT."BET FN Division" <> '' then begin
                ProdPlanning_PT.SetRange("Plan Type", ProdPlanning_PT."Plan Type"::Division);
                ProdPlanning_PT.SetRange(Division, Item_PT."BET FN Division");
                if ProdPlanning_PT.Find('-') then begin
                    Found := true;
                    repeat
                        ProdPlanning_PT.Mark(true);
                    until ProdPlanning_PT.Next() = 0;
                end;
                ProdPlanning_PT.SetRange(Division);
            end;
        end;

        if Found then begin
            ProdPlanning_PT.SetRange("Plan Type");
            // ProdPlanning_PT.SetRange("Product Group Code");  //beterna CLI 09.12.2018
            ProdPlanning_PT.SetRange("Item Category Code");
            ProdPlanning_PT.SetRange(Division);
            ProdPlanning_PT.MarkedOnly(true);
            ProdPlanning_PT.FindFirst();
        end;
    end;
}

