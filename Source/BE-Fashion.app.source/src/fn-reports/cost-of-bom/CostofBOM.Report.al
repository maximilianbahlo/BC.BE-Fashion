report 5138644 "Cost of BOM"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/CostofBOM.rdlc';
    Caption = 'Cost of BOM';

    dataset
    {
        dataitem(Item; Item)
        {
            DataItemTableView = SORTING("No.");
            column(Text000___FORMAT__Calc_Date__; AsOfLbl + Format("Calc.Date"))
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(USERID; UserId())
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(Item_TABLECAPTION__________ItemFilter; Item.TableCaption() + ': ' + ItemFilter)
            {
            }
            column(Item__No__; "No.")
            {
            }
            column(Item_Description; Description)
            {
            }
            column(ModelVariant_GT_Colour; ModelVariant_GT.Colour)
            {
            }
            column(ModelVariant_GT_Size; ModelVariant_GT.Size)
            {
            }
            column(Quantity_Explosion_of_BOMCaption; Quantity_Explosion_of_BOMCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(BOMQtyCaption; BOMQtyCaptionLbl)
            {
            }
            column(BomComponent_Level__DescriptionCaption; BomComponent_Level__DescriptionCaptionLbl)
            {
            }
            column(BomComponent_Level___No__Caption; BomComponent_Level___No__CaptionLbl)
            {
            }
            column(PADSTR____Level________FORMAT_Level_Caption; PADSTR____Level________FORMAT_Level_CaptionLbl)
            {
            }
            column("StückpreisCaption"; StückpreisCaptionLbl)
            {
            }
            column(ColourCaption; ColourCaptionLbl)
            {
            }
            column(SizeCaption; SizeCaptionLbl)
            {
            }
            column(AmountCaption; AmountCaptionLbl)
            {
            }
            dataitem(BOMLoop; "Integer")
            {
                DataItemTableView = SORTING(Number);
                dataitem("Integer"; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    MaxIteration = 1;
                    column(BomComponent_Level___No__; BomComponent[Level]."No.")
                    {
                    }
                    column(BomComponent_Level__Description; BomComponent[Level].Description)
                    {
                    }
                    column(BOMQty; BOMQty)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(PADSTR____Level________FORMAT_Level_; PadStr('', Level, ' ') + Format(Level))
                    {
                    }
                    column(BomComponent_Level__Quantity; BomComponent[Level].Quantity)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(BomComponent_Level___Unit_of_Measure_Code_; BomComponent[Level]."Unit of Measure Code")
                    {
                    }
                    column(BomComponent_Level___Ingredient_Colour_; BomComponent[Level]."Ingredient Colour")
                    {
                    }
                    column(BomComponent_Level___Ingredient_Size_; BomComponent[Level]."Ingredient Size")
                    {
                    }
                    column(Integer_Number; Number)
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        Item_LT: Record Item;
                    begin
                        BOMQty := Quantity[Level] * QtyPerUnitOfMeasure * BomComponent[Level].Quantity;

                        CostOfBOMTmp_GTT.Init();
                        CostOfBOMTmp_GTT."Prod. BOM" := BomComponent[Level]."Production BOM No.";
                        CostOfBOMTmp_GTT."Line No." := LineNo_G;

                        CostOfBOMAtachLineTmp_GTT.Reset();
                        CostOfBOMAtachLineTmp_GTT.SetRange(Level, Level - 1);
                        if CostOfBOMAtachLineTmp_GTT.Find('+') then
                            CostOfBOMTmp_GTT."Attach to Line No." := CostOfBOMAtachLineTmp_GTT."Line No.";

                        CostOfBOMTmp_GTT."Model No." := BomComponent[Level]."Model No.";
                        CostOfBOMTmp_GTT."Model Variant" := BomComponent[Level]."Model Variant";
                        CostOfBOMTmp_GTT."Ingredient No." := BomComponent[Level]."No.";
                        CostOfBOMTmp_GTT."Ingredient Variant" := BomComponent[Level]."Variant Code";

                        Item_LT.Get(BomComponent[Level]."No.");
                        CostOfBOMTmp_GTT."Ingredient Replenishment Syst" := Item_LT."Replenishment System";
                        CostOfBOMTmp_GTT.Level := Level;
                        CostOfBOMTmp_GTT."BOM Qty Total." := BOMQty;
                        CostOfBOMTmp_GTT.Insert();

                        CostOfBOMAtachLineTmp_GTT.Init();
                        CostOfBOMAtachLineTmp_GTT.TransferFields(CostOfBOMTmp_GTT);
                        CostOfBOMAtachLineTmp_GTT.Insert();
                    end;

                    trigger OnPostDataItem()
                    begin
                        Level := NextLevel;

                        if CompItem."Production BOM No." <> '' then
                            UpperLevelItem := CompItem;
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    BomItem: Record Item;
                begin
                    LineNo_G := LineNo_G + 10000;

                    while BomComponent[Level].Next() = 0 do begin
                        Level := Level - 1;
                        if Level < 1 then
                            CurrReport.Break();
                        if NoListType[Level] = NoListType[Level] ::Item then
                            UpperLevelItem.Get(NoList[Level])
                        else
                            UpperLevelItem."Production BOM No." := NoList[Level];
                        BomComponent[Level].SetRange("Production BOM No.", UpperLevelItem."Production BOM No.");
                        BomComponent[Level].SetRange("Version Code", VersionCode[Level]);
                    end;

                    NextLevel := Level;
                    Clear(CompItem);
                    QtyPerUnitOfMeasure := 1;
                    case BomComponent[Level].Type of
                        BomComponent[Level].Type::Item:
                            begin
                                CompItem.Get(BomComponent[Level]."No.");
                                if CompItem."Production BOM No." <> '' then begin
                                    NextLevel := Level + 1;
                                    Clear(BomComponent[NextLevel]);
                                    NoList[NextLevel] := CompItem."No.";
                                    VersionCode[NextLevel] :=
                                      VersionMgt.GetBOMVersion(CompItem."Production BOM No.", "Calc.Date", false);
                                    BomComponent[NextLevel].SetRange("Production BOM No.", CompItem."Production BOM No.");
                                    BomComponent[NextLevel].SetRange("Version Code", VersionCode[NextLevel]);
                                    BomComponent[NextLevel].SetFilter("Starting Date", '%1|..%2', 0D, "Calc.Date");
                                    BomComponent[NextLevel].SetFilter("Ending Date", '%1|%2..', 0D, "Calc.Date");

                                    BomComponent[NextLevel].SetRange("Model Variant", BomComponent[Level]."Variant Code");

                                    QtyPerUnitOfMeasure :=
                                      UOMMgt.GetQtyPerUnitOfMeasure(
                                        Item,
                                        Item."Base Unit of Measure") /
                                      UOMMgt.GetQtyPerUnitOfMeasure(
                                        CompItem,
                                        VersionMgt.GetBOMUnitOfMeasure(
                                          CompItem."Production BOM No.", VersionCode[NextLevel]));
                                end;
                                if Level > 1 then begin
                                    BomItem.Get(BomComponent[Level - 1]."No.");
                                    QtyPerUnitOfMeasure :=
                                      UOMMgt.GetQtyPerUnitOfMeasure(
                                        BomItem,
                                        BomComponent[Level - 1]."Unit of Measure Code")
                                        /
                                      UOMMgt.GetQtyPerUnitOfMeasure(
                                        BomItem,
                                        VersionMgt.GetBOMUnitOfMeasure(
                                          BomItem."Production BOM No.", VersionCode[Level]));
                                end;
                            end;
                        BomComponent[Level].Type::"Production BOM":
                            begin
                                ProdBOM.Get(BomComponent[Level]."No.");
                                NextLevel := Level + 1;
                                Clear(BomComponent[NextLevel]);
                                NoListType[NextLevel] := NoListType[NextLevel] ::"Production BOM";
                                NoList[NextLevel] := ProdBOM."No.";
                                VersionCode[NextLevel] := VersionMgt.GetBOMVersion(ProdBOM."No.", "Calc.Date", false);
                                BomComponent[NextLevel].SetRange("Production BOM No.", NoList[NextLevel]);
                                BomComponent[NextLevel].SetRange("Version Code", VersionCode[NextLevel]);
                                BomComponent[NextLevel].SetFilter("Starting Date", '%1|..%2', 0D, "Calc.Date");
                                BomComponent[NextLevel].SetFilter("Ending Date", '%1|%2..', 0D, "Calc.Date");

                                BomComponent[NextLevel].SetRange("Model Variant", BomComponent[Level]."Variant Code");
                            end;
                    end;

                    if NextLevel <> Level then
                        Quantity[NextLevel] := BomComponent[NextLevel - 1].Quantity * QtyPerUnitOfMeasure * Quantity[Level];
                end;

                trigger OnPreDataItem()
                begin
                    Level := 1;

                    ProdBOM.Get(Item."Production BOM No.");

                    VersionCode[Level] := VersionMgt.GetBOMVersion(Item."Production BOM No.", "Calc.Date", false);
                    Clear(BomComponent);
                    BomComponent[Level]."Production BOM No." := Item."Production BOM No.";
                    BomComponent[Level].SetRange("Production BOM No.", Item."Production BOM No.");
                    BomComponent[Level].SetRange("Version Code", VersionCode[Level]);
                    BomComponent[Level].SetFilter("Starting Date", '%1|..%2', 0D, "Calc.Date");
                    BomComponent[Level].SetFilter("Ending Date", '%1|%2..', 0D, "Calc.Date");

                    BomComponent[Level].SetRange("Model Variant", ModelVariant_G);
                    NoList[Level] := Item."No.";
                    NoListType[Level] := NoListType[Level] ::Item;
                    Quantity[Level] :=
                      UOMMgt.GetQtyPerUnitOfMeasure(Item, Item."Base Unit of Measure") /
                      UOMMgt.GetQtyPerUnitOfMeasure(
                        Item,
                        VersionMgt.GetBOMUnitOfMeasure(
                          Item."Production BOM No.", VersionCode[Level]));

                    UpperLevelItem := Item;
                end;
            }

            trigger OnPreDataItem()
            var
                Item_LT: Record Item;
            begin
                ItemFilter := Item.GetFilters();

                SetRange("No.", ItemNo_G);
                ModelVariant_GT.Reset();
                ModelVariant_GT.Get(ItemNo_G, ModelVariant_G);

                SetFilter("Production BOM No.", '<>%1', '');

                Item_LT.Get(ItemNo_G);

                CostOfBOMTmp_GTT.Init();
                CostOfBOMTmp_GTT."Line No." := LineNo_G;

                CostOfBOMTmp_GTT."Model No." := ItemNo_G;
                CostOfBOMTmp_GTT."Model Variant" := ModelVariant_G;
                CostOfBOMTmp_GTT."Ingredient Replenishment Syst" := Item_LT."Replenishment System";

                CostOfBOMTmp_GTT.Level := 0;

                CostOfBOMTmp_GTT.Insert();
            end;
        }
        dataitem(CalcUnitCost; "Integer")
        {
            DataItemTableView = SORTING(Number);

            trigger OnAfterGetRecord()
            var
                Item_LT: Record Item;
            begin
                // 1. EK Preis auf alle Einkaufsartikel schreiben
                CostOfBOMTmp_GTT.Reset();
                CostOfBOMTmp_GTT.SetRange("Ingredient Replenishment Syst", CostOfBOMTmp_GTT."Ingredient Replenishment Syst"::Purchase);
                if CostOfBOMTmp_GTT.Find('-') then
                    repeat
                        // EK Preisfindung umstellen + mit Menge multiplizieren
                        Item_LT.Get(CostOfBOMTmp_GTT."Ingredient No.");
                        CostOfBOMTmp_GTT."Unit Cost" := Item_LT."Last Direct Cost";
                        CostOfBOMTmp_GTT."Unit Amount" := CostOfBOMTmp_GTT."Unit Cost" * CostOfBOMTmp_GTT."BOM Qty Total.";
                        CostOfBOMTmp_GTT.Modify();
                    until CostOfBOMTmp_GTT.Next() = 0;

                // CostOfBOMAtachLineTmp_GTT aktualisieren
                CostOfBOMAtachLineTmp_GTT.Reset();
                CostOfBOMAtachLineTmp_GTT.DeleteAll();

                CostOfBOMTmp_GTT.Reset();
                CostOfBOMTmp_GTT.Find('-');
                repeat
                    CostOfBOMAtachLineTmp_GTT.Init();
                    CostOfBOMAtachLineTmp_GTT.TransferFields(CostOfBOMTmp_GTT);
                    CostOfBOMAtachLineTmp_GTT.Insert();
                until CostOfBOMTmp_GTT.Next() = 0;

                // 2. für Baugruppen den Preis aus Einkausartikeln zusammenrechnen u. von höchster Ebene rückwärts addieren
                CostOfBOMTmp_GTT.Reset();
                CostOfBOMTmp_GTT.SetCurrentKey(Level);
                CostOfBOMTmp_GTT.Ascending(false);
                CostOfBOMTmp_GTT.SetRange("Ingredient Replenishment Syst", CostOfBOMTmp_GTT."Ingredient Replenishment Syst"::"Prod. Order");
                if CostOfBOMTmp_GTT.Find('-') then
                    repeat
                        // Filtern auf Zugehörige Zeilennr.
                        CostOfBOMAtachLineTmp_GTT.Reset();
                        CostOfBOMAtachLineTmp_GTT.SetRange("Attach to Line No.", CostOfBOMTmp_GTT."Line No.");
                        if CostOfBOMAtachLineTmp_GTT.Find('-') then
                            repeat
                                CostOfBOMTmp_GTT."Unit Amount" := CostOfBOMTmp_GTT."Unit Amount" + CostOfBOMAtachLineTmp_GTT."Unit Amount";
                                CostOfBOMTmp_GTT.Modify();
                            until CostOfBOMAtachLineTmp_GTT.Next() = 0;

                        // Wert auf anderer Tmp.Tab. aktualisieren
                        CostOfBOMAtachLineTmp_GTT.Reset();
                        CostOfBOMAtachLineTmp_GTT.Get(CostOfBOMTmp_GTT."Line No.");
                        CostOfBOMAtachLineTmp_GTT."Unit Amount" := CostOfBOMTmp_GTT."Unit Amount";
                        CostOfBOMAtachLineTmp_GTT.Modify();

                    until CostOfBOMTmp_GTT.Next() = 0;

                /*
                // Test für Ergebnisse
                CostOfBOMTmp_GT.Reset();
                CostOfBOMTmp_GT.Find('-');
                REPEAT
                  CostOfBOM_LT.Init();
                  CostOfBOM_LT.TRANSFERFIELDS(CostOfBOMTmp_GT);
                  CostOfBOM_LT.Insert();
                until CostOfBOMTmp_GT.Next() = 0;
                */

            end;

            trigger OnPreDataItem()
            begin
                SetRange(Number, 1);
            end;
        }
        dataitem(PrintCost; "Integer")
        {
            DataItemTableView = SORTING(Number);
            column(PADSTR____CostOfBOMTmp_GT_Level________FORMAT_CostOfBOMTmp_GT_Level_; PadStr('', CostOfBOMTmp_GTT.Level, ' ') + Format(CostOfBOMTmp_GTT.Level))
            {
            }
            column(NoToPrint_G; NoToPrint_G)
            {
            }
            column(CostOfBOMTmp_GT__Unit_Cost_; CostOfBOMTmp_GTT."Unit Cost")
            {
            }
            column(CostOfBOMTmp_GT__BOM_Qty_Total__; CostOfBOMTmp_GTT."BOM Qty Total.")
            {
            }
            column(CostOfBOMTmp_GT__Unit_Amount_; CostOfBOMTmp_GTT."Unit Amount")
            {
            }
            column(Item_GT_Description; Item_GT.Description)
            {
            }
            column(IngredientVariant_GT_Size; IngredientVariant_GT.Size)
            {
            }
            column(IngredientVariant_GT_Colour; IngredientVariant_GT.Colour)
            {
            }
            column(PrintCost_Number; Number)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if FirstLineZeile_G then
                    if CostOfBOMTmp_GTT.Find('-') then
                        FirstLineZeile_G := false
                    else
                        CostOfBOMTmp_GTT.Next(1);

                Item_GT.Reset();
                if not Item_GT.Get(CostOfBOMTmp_GTT."Ingredient No.") then
                    Item_GT.Get(CostOfBOMTmp_GTT."Model No.");

                IngredientVariant_GT.Reset();
                if not IngredientVariant_GT.Get(CostOfBOMTmp_GTT."Ingredient No.", CostOfBOMTmp_GTT."Ingredient Variant") then
                    IngredientVariant_GT.Get(CostOfBOMTmp_GTT."Model No.", CostOfBOMTmp_GTT."Model Variant");

                if CostOfBOMTmp_GTT."Ingredient No." <> '' then
                    NoToPrint_G := CostOfBOMTmp_GTT."Ingredient No."
                else
                    NoToPrint_G := CostOfBOMTmp_GTT."Model No.";
            end;

            trigger OnPreDataItem()
            begin
                CostOfBOMTmp_GTT.Reset();
                SetRange(Number, 1, CostOfBOMTmp_GTT.Count());
                FirstLineZeile_G := true;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Item No."; ItemNo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item';
                        ToolTip = 'Specifies the Item.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Item_LT: Record Item;
                        begin
                            ItemNo_G := '';
                            Item_LT.Reset();
                            Item_LT.SetFilter("Production BOM No.", '<>%1', '');
                            if Page.RunModal(0, Item_LT) = Action::LookupOK then
                                ItemNo_G := Item_LT."No.";
                        end;
                    }
                    field("Model Variant"; ModelVariant_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Model Variant';
                        ToolTip = 'Specifies the Model Variant.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemVariant_LT: Record "Item Variant";
                        begin
                            ModelVariant_G := '';
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetRange("Item No.", ItemNo_G);
                            if Page.RunModal(0, ItemVariant_LT) = Action::LookupOK then
                                ModelVariant_G := ItemVariant_LT.Code;
                        end;
                    }
                    field("Calc. Date"; "Calc.Date")
                    {
                        ApplicationArea = All;
                        Caption = 'Calculation Date';
                        ToolTip = 'Specifies the Calculation Date.';
                        Visible = false;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            "Calc.Date" := WorkDate();
        end;
    }

    labels
    {
    }

    var
        ProdBOM: Record "Production BOM Header";
        BomComponent: array[99] of Record "Production BOM Line";
        UpperLevelItem: Record Item;
        CompItem: Record Item;
        ModelVariant_GT: Record "Item Variant";
        Item_GT: Record Item;
        IngredientVariant_GT: Record "Item Variant";
        CostOfBOMTmp_GTT: Record "Cost of BOM" temporary;
        CostOfBOMAtachLineTmp_GTT: Record "Cost of BOM" temporary;
        UOMMgt: Codeunit "Unit of Measure Management";
        VersionMgt: Codeunit VersionManagement;
        AsOfLbl: Label 'As of ';
        ItemFilter: Text[250];
        "Calc.Date": Date;
        NoListType: array[99] of Option Item,"Production BOM";
        NoList: array[99] of Code[20];
        VersionCode: array[99] of Code[10];
        Quantity: array[99] of Decimal;
        QtyPerUnitOfMeasure: Decimal;
        Level: Integer;
        NextLevel: Integer;
        BOMQty: Decimal;
        ModelVariant_G: Code[10];
        ItemNo_G: Code[20];
        LineNo_G: Integer;
        FirstLineZeile_G: Boolean;
        NoToPrint_G: Code[20];
        Quantity_Explosion_of_BOMCaptionLbl: Label 'Quantity Explosion of BOM';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        BOMQtyCaptionLbl: Label 'Total Qty.';
        BomComponent_Level__DescriptionCaptionLbl: Label 'Description';
        BomComponent_Level___No__CaptionLbl: Label 'No.';
        PADSTR____Level________FORMAT_Level_CaptionLbl: Label 'Level';
        "StückpreisCaptionLbl": Label 'Unit Price';
        ColourCaptionLbl: Label 'Colour';
        SizeCaptionLbl: Label 'Size';
        AmountCaptionLbl: Label 'Amount';
}

