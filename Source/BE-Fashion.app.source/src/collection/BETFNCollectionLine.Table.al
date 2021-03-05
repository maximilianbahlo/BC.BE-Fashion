/// <summary>
/// [collection]
/// Modules: 
/// </summary>
table 5138709 "BET FN Collection Line"
{
    // BEDAV USC 29.08.13 Funktion CreateItemDummies repariert
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10

    Caption = 'Collection Line';
    DrillDownPageID = "BET FN Collection Line";
    LookupPageID = "BET FN Collection Line";

    fields
    {
        field(1; "Collection No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Collection';
            TableRelation = "BET FN Collection Header";
        }
        field(2; "Source Typ"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Typ';
            OptionCaption = 'Division,Main Waregroup,Item Category';
            OptionMembers = Abteilung,Haupwarengruppe,Warengruppe;
        }
        field(3; "Source Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code';
            TableRelation = IF ("Source Typ" = CONST(Abteilung)) "BET FN Division"
            ELSE
            IF ("Source Typ" = CONST(Haupwarengruppe)) "BET FN Main Waregroup"
            ELSE
            IF ("Source Typ" = CONST(Warengruppe)) "Item Category";

            trigger OnValidate()
            var
                ItemCat_LT: Record "Item Category";
                MainWareGr_LT: Record "BET FN Main Waregroup";
                Divis_LT: Record "BET FN Division";
            begin
                if "Source Code" = '' then
                    "Source Description" := ''
                else
                    case "Source Typ" of
                        0:
                            begin
                                Divis_LT.Get("Source Code");
                                "Source Description" := Divis_LT.Description;
                            end;
                        1:
                            begin
                                MainWareGr_LT.Get("Source Code");
                                "Source Description" := MainWareGr_LT.Description;
                            end;
                        2:
                            begin
                                ItemCat_LT.Get("Source Code");
                                "Source Description" := ItemCat_LT.Description;
                            end;
                    end;
            end;
        }
        field(4; "Source Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Description';
        }
        field(6; "Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Cost';

            trigger OnValidate()
            begin
                if "Unit Price" <> 0 then
                    "Profit %" := Round((1 - "Unit Cost" / "Unit Price") * 100, 0.01)
                else
                    "Profit %" := 0;
            end;
        }
        field(7; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price';

            trigger OnValidate()
            begin
                if "Unit Price" <> 0 then
                    "Profit %" := Round((1 - "Unit Cost" / "Unit Price") * 100, 0.01)
                else
                    "Profit %" := 0;

                "Planed Turnover" := "Planed Quantity of Sales" * "Unit Price";
            end;
        }
        field(8; "Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Price';
        }
        field(9; "Profit %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Profit %';

            trigger OnValidate()
            begin
                if "Profit %" <> 0 then
                    "Unit Price" := Round("Unit Cost" / (1 - "Profit %" / 100), 0.01)
                else
                    "Unit Price" := 0;
            end;
        }
        field(11; "Planed Quantity of Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Planed Quantity of Sales';
            DecimalPlaces = 0 : 0;

            trigger OnValidate()
            begin
                "Planed Turnover" := "Planed Quantity of Sales" * "Unit Price";
            end;
        }
        field(13; "Planed Turnover"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Planed Turnover';
            Editable = false;
        }
        field(15; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(16; "Buy-from Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Buy-from Vendor No.")));
            Caption = 'Buy-from Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Target Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Target Group';
            TableRelation = "BET FN Target Group";
        }
        field(21; "Price Level"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Level';
            TableRelation = "BET FN Price Level";
        }
        field(98; "Nos. Items planned"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Nos. Items planned';

            trigger OnValidate()
            begin
                "Nos. Styles" := "Nos. Items planned" * "Nos. Colours per Item planned";
            end;
        }
        field(99; "Nos. Colours per Item planned"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Nos. Colours per Item planned';
            InitValue = 1;
            MaxValue = 30;
            MinValue = 1;

            trigger OnValidate()
            begin
                "Nos. Styles" := "Nos. Items planned" * "Nos. Colours per Item planned";
            end;
        }
        field(100; "RGB Value"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value';
        }
        field(101; "Nos. of Items"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Item';
            Description = 'FlowField CalcFormula';
            Editable = false;
        }
        field(102; "Nos. Styles"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Nos. Styles';
            Editable = false;
        }
        field(5079351; FDim1; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashiondimension 1';
            TableRelation = "BET FN Fashion Dimension 1";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim1);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim1, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim1 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim1);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim1);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim1);
                end;
            end;
        }
        field(5079352; FDim2; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashiondimension 2';
            TableRelation = "BET FN Fashion Dimension 2";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim2);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim2, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim2 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim2);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim2);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim2);
                end;
            end;
        }
        field(5079353; FDim3; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashiondimension 3';
            TableRelation = "BET FN Fashion Dimension 3";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim3);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim3, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim3 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim3);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim3);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim3);
                end;
            end;
        }
        field(5079354; FDim4; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashiondimension 4';
            TableRelation = "BET FN Fashion Dimension 4";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim4);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim4, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim4 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim4);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim4);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim4);
                end;
            end;
        }
        field(5079355; FDim5; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashiondimension 5';
            TableRelation = "BET FN Fashion Dimension 5";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim5);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim5, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim5 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim5);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim5);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim5);
                end;
            end;
        }
        field(5079356; FDim6; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashiondimension 6';
            TableRelation = "BET FN Fashion Dimension 6";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim6);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim6, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim6 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim6);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim6);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim6);
                end;
            end;
        }
        field(5079357; FDim7; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashiondimension 7';
            TableRelation = "BET FN Fashion Dimension 7";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim7);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim7, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim7 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim7);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim7);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim7);
                end;
            end;
        }
        field(5079358; FDim8; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashiondimension 8';
            TableRelation = "BET FN Fashion Dimension 8";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim8);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim8, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim8 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim8);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim8);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim8);
                end;
            end;
        }
        field(5079359; FDim9; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashiondimension 9';
            TableRelation = "BET FN Fashion Dimension 9";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim9);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim9, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim9 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim9);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim9);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim9);
                end;
            end;
        }
        field(5079360; FDim10; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashiondimension 10';
            TableRelation = "BET FN Fashion Dimension 10";

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim10);
                if DimensionValue_LT.FindFirst() then
                    if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then
                        Validate(FDim10, DimensionValue_LT.Code);
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                DimensionValue_LT: Record "Dimension Value";
            begin
                if FDim10 <> '' then begin
                    FashionSetup_LT.Get();
                    DimensionValue_LT.SetRange(DimensionValue_LT."Dimension Code", FashionSetup_LT.FDim10);
                    DimensionValue_LT.SetRange(DimensionValue_LT.Code, FDim10);
                    if DimensionValue_LT.IsEmpty() then
                        Error(NotFoundErr, DimensionValue_LT.TableCaption(), FDim10);
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Collection No.", "Source Typ", "Source Code", "Target Group", "Price Level")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        NotFoundErr: Label '%1 %2 not found', Comment = '%1 %2';

    [Scope('OnPrem')]
    procedure CreateItemDummies(CollLine_PT: Record "BET FN Collection Line")
    var
        CollHead_LT: Record "BET FN Collection Header";
        Item_LT: Record Item;
        Div_LT: Record "BET FN Division";
        MWG_LT: Record "BET FN Main Waregroup";
        ItemCat_LT: Record "Item Category";
        NoSeriesMgmt_LC: Codeunit NoSeriesManagement;
        NoSeries_L: Code[10];
        i: Integer;
        k: Integer;
        NosItemsCreated_L: Integer;
        NosItemsReleased_L: Integer;
        ItemWithColoursMsg: Label 'Item with %1 colours', Comment = '%1';
    begin
        // BEDAV USC 29.08.13...
        // statt:
        // CollLine_PT.CALCFIELDS(CollLine_PT."Nos. of Items");
        // IF (CollLine_PT."Nos. Styles" > 0 ) AND (CollLine_PT."Nos. Styles" > CollLine_PT."Nos. of Items") THEN
        // i := CollLine_PT."Nos. Items planned" - CollLine_PT."Nos. of Items";
        NosItemsCreated_L := 0;
        NosItemsReleased_L := 0;
        CalcCreatedItems(CollLine_PT, NosItemsCreated_L, NosItemsReleased_L);
        if (CollLine_PT."Nos. Styles" > 0) and (CollLine_PT."Nos. Styles" > CollLine_PT."Nos. of Items") then
            i := CollLine_PT."Nos. Items planned" - NosItemsCreated_L;
        // ...BEDAV USC 29.08.13

        CollHead_LT.Get(CollLine_PT."Collection No.");
        CollHead_LT.TestField(Season);
        if i > 0 then begin
            for k := 1 to i do begin
                // Create Item
                Item_LT.Init();
                case CollLine_PT."Source Typ" of
                    CollLine_PT."Source Typ"::Abteilung:
                        begin
                            Div_LT.Get(CollLine_PT."Source Code");
                            Item_LT."BET FN Division" := Div_LT.Code;
                            Div_LT.TestField("Def. No. Series");
                            NoSeries_L := Div_LT."Def. No. Series";
                        end;
                    CollLine_PT."Source Typ"::Haupwarengruppe:
                        begin
                            MWG_LT.Get(CollLine_PT."Source Code");
                            Item_LT."BET FN Division" := MWG_LT.Division;
                            Item_LT."BET FN Main Waregroup" := MWG_LT.Code;
                            MWG_LT.TestField("Def. No. Series");
                            NoSeries_L := MWG_LT."Def. No. Series";
                        end;
                    CollLine_PT."Source Typ"::Warengruppe:
                        begin
                            ItemCat_LT.Get(CollLine_PT."Source Code");
                            Item_LT.Validate("Item Category Code", ItemCat_LT.Code);
                            Item_LT."BET FN Division" := ItemCat_LT."BET FN Division";
                            Item_LT."BET FN Main Waregroup" := ItemCat_LT."BET FN Main Waregroup";
                            Item_LT."BET FN Brand" := CollHead_LT."Brand Code";
                            Item_LT."Inventory Posting Group" := ItemCat_LT."BET FN Def Inventory Post Gr";
                            Item_LT."Gen. Prod. Posting Group" := ItemCat_LT."BET FN Def Gen Prod Post Gr";
                            Item_LT."VAT Bus. Posting Gr. (Price)" := ItemCat_LT."BET FN Def VAT Bus Post Gr Pr";
                            Item_LT."VAT Prod. Posting Group" := ItemCat_LT."BET FN Def VAT Prod Post Gr";

                            ItemCat_LT.TestField("BET FN Def No Series");
                            NoSeries_L := ItemCat_LT."BET FN Def No Series";
                        end;
                end;
                Item_LT."No." := NoSeriesMgmt_LC.GetNextNo(NoSeries_L, WorkDate(), true);
                Item_LT."No. Series" := NoSeries_L;
                Item_LT.Validate(Description, CollLine_PT."Source Description" + ' ' + Format(k));
                Item_LT."Description 2" := StrSubstNo(ItemWithColoursMsg, Format(CollLine_PT."Nos. Colours per Item planned"));
                Item_LT."Unit Price" := CollLine_PT."Gross Sales Price";
                Item_LT."BET FN Model Status" := Item_LT."BET FN Model Status"::Preparation;
                Item_LT."BET FN Item Type" := Item_LT."BET FN Item Type"::Production;
                Item_LT."BET FN Collection" := CollLine_PT."Collection No.";
                Item_LT."BET FN Season" := CollHead_LT.Season;
                Item_LT."BET FN Target Group" := CollLine_PT."Target Group";
                Item_LT."BET FN Price Level" := CollLine_PT."Price Level";

                Item_LT."BET FN FDim1" := CollLine_PT.FDim1;
                Item_LT."BET FN FDim2" := CollLine_PT.FDim2;
                Item_LT."BET FN FDim3" := CollLine_PT.FDim3;
                Item_LT."BET FN FDim4" := CollLine_PT.FDim4;
                Item_LT."BET FN FDim5" := CollLine_PT.FDim5;
                Item_LT."BET FN FDim6" := CollLine_PT.FDim6;
                Item_LT."BET FN FDim7" := CollLine_PT.FDim7;
                Item_LT."BET FN FDim8" := CollLine_PT.FDim8;
                Item_LT."BET FN FDim9" := CollLine_PT.FDim9;
                Item_LT."BET FN FDim10" := CollLine_PT.FDim10;
                Item_LT.Insert();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcCreatedItems(CollLine_PT: Record "BET FN Collection Line"; var NosCreated_P: Integer; var NosReleased_P: Integer)
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        Item_LT.SetCurrentKey("BET FN Collection");
        Item_LT.SetRange("BET FN Collection", CollLine_PT."Collection No.");
        Item_LT.SetRange("BET FN Target Group", CollLine_PT."Target Group");
        Item_LT.SetRange("BET FN Price Level", CollLine_PT."Price Level");
        case CollLine_PT."Source Typ" of
            CollLine_PT."Source Typ"::Abteilung:
                Item_LT.SetRange("BET FN Division", CollLine_PT."Source Code");
            CollLine_PT."Source Typ"::Haupwarengruppe:
                Item_LT.SetRange("BET FN Main Waregroup", CollLine_PT."Source Code");
            CollLine_PT."Source Typ"::Warengruppe:
                Item_LT.SetRange("Item Category Code", CollLine_PT."Source Code");
        end;
        NosCreated_P := Item_LT.Count();
        Item_LT.SetFilter("BET FN Model Status", '<>%1', Item_LT."BET FN Model Status"::Preparation);
        NosReleased_P := Item_LT.Count();
    end;
}

