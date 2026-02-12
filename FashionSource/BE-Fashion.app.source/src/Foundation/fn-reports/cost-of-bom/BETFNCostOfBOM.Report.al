/// <summary>
/// [cost-of-bom]
/// Modules: 
/// </summary>
report 5138644 "BET FN Cost Of BOM"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/CostofBOM.rdlc';
    Caption = 'Cost of BOM';
    Extensible = true;
    Permissions = tabledata "BET FN Cost Of BOM" = rmid,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Production BOM Header" = r;

    dataset
    {
        dataitem(Item; Item)
        {
            DataItemTableView = sorting("No.");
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
            column(ModelVariant_GT_Colour; ModelVariant_GT."BET FN Colour")
            {
            }
            column(ModelVariant_GT_Size; ModelVariant_GT."BET FN Size")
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
                DataItemTableView = sorting(Number);
                dataitem("Integer"; "Integer")
                {
                    DataItemTableView = sorting(Number);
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
                    column(BomComponent_Level___Ingredient_Colour_; BomComponent[Level]."BET FN Ingredient Colour")
                    {
                    }
                    column(BomComponent_Level___Ingredient_Size_; BomComponent[Level]."BET FN Ingredient Size")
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

                        TempCostOfBOM_GTT.Init();
                        TempCostOfBOM_GTT."Prod. BOM" := BomComponent[Level]."Production BOM No.";
                        TempCostOfBOM_GTT."Line No." := LineNo_G;

                        TempCostOfBOMAtachLine_GTT.Reset();
                        TempCostOfBOMAtachLine_GTT.SetRange(Level, Level - 1);
                        if TempCostOfBOMAtachLine_GTT.Find('+') then
                            TempCostOfBOM_GTT."Attach to Line No." := TempCostOfBOMAtachLine_GTT."Line No.";

                        TempCostOfBOM_GTT."Model No." := BomComponent[Level]."BET FN Model No";
                        TempCostOfBOM_GTT."Model Variant" := BomComponent[Level]."BET FN Model Variant";
                        TempCostOfBOM_GTT."Ingredient No." := BomComponent[Level]."No.";
                        TempCostOfBOM_GTT."Ingredient Variant" := BomComponent[Level]."Variant Code";

                        Item_LT.Get(BomComponent[Level]."No.");
                        TempCostOfBOM_GTT."Ingredient Replenishment Syst" := Item_LT."Replenishment System";
                        TempCostOfBOM_GTT.Level := Level;
                        TempCostOfBOM_GTT."BOM Qty Total." := BOMQty;
                        TempCostOfBOM_GTT.Insert();

                        TempCostOfBOMAtachLine_GTT.Init();
                        TempCostOfBOMAtachLine_GTT.TransferFields(TempCostOfBOM_GTT);
                        TempCostOfBOMAtachLine_GTT.Insert();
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
                                      CopyStr(VersionMgt.GetBOMVersion(CompItem."Production BOM No.", "Calc.Date", false), 1, 10);
                                    BomComponent[NextLevel].SetRange("Production BOM No.", CompItem."Production BOM No.");
                                    BomComponent[NextLevel].SetRange("Version Code", VersionCode[NextLevel]);
                                    BomComponent[NextLevel].SetFilter("Starting Date", '%1|..%2', 0D, "Calc.Date");
                                    BomComponent[NextLevel].SetFilter("Ending Date", '%1|%2..', 0D, "Calc.Date");

                                    BomComponent[NextLevel].SetRange("BET FN Model Variant", BomComponent[Level]."Variant Code");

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
                                VersionCode[NextLevel] := CopyStr(VersionMgt.GetBOMVersion(ProdBOM."No.", "Calc.Date", false), 1, MaxStrLen(VersionCode[NextLevel]));
                                BomComponent[NextLevel].SetRange("Production BOM No.", NoList[NextLevel]);
                                BomComponent[NextLevel].SetRange("Version Code", VersionCode[NextLevel]);
                                BomComponent[NextLevel].SetFilter("Starting Date", '%1|..%2', 0D, "Calc.Date");
                                BomComponent[NextLevel].SetFilter("Ending Date", '%1|%2..', 0D, "Calc.Date");

                                BomComponent[NextLevel].SetRange("BET FN Model Variant", BomComponent[Level]."Variant Code");
                            end;
                    end;

                    if NextLevel <> Level then
                        Quantity[NextLevel] := BomComponent[NextLevel - 1].Quantity * QtyPerUnitOfMeasure * Quantity[Level];
                end;

                trigger OnPreDataItem()
                begin
                    Level := 1;

                    ProdBOM.Get(Item."Production BOM No.");

                    VersionCode[Level] := CopyStr(VersionMgt.GetBOMVersion(Item."Production BOM No.", "Calc.Date", false), 1, MaxStrLen(VersionCode[Level]));
                    Clear(BomComponent);
                    BomComponent[Level]."Production BOM No." := Item."Production BOM No.";
                    BomComponent[Level].SetRange("Production BOM No.", Item."Production BOM No.");
                    BomComponent[Level].SetRange("Version Code", VersionCode[Level]);
                    BomComponent[Level].SetFilter("Starting Date", '%1|..%2', 0D, "Calc.Date");
                    BomComponent[Level].SetFilter("Ending Date", '%1|%2..', 0D, "Calc.Date");

                    BomComponent[Level].SetRange("BET FN Model Variant", ModelVariant_G);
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
                ItemFilter := CopyStr(Item.GetFilters(), 1, MaxStrLen(ItemFilter));

                SetRange("No.", ItemNo_G);
                ModelVariant_GT.Reset();
                ModelVariant_GT.Get(ItemNo_G, ModelVariant_G);

                SetFilter("Production BOM No.", '<>%1', '');

                Item_LT.Get(ItemNo_G);

                TempCostOfBOM_GTT.Init();
                TempCostOfBOM_GTT."Line No." := LineNo_G;

                TempCostOfBOM_GTT."Model No." := ItemNo_G;
                TempCostOfBOM_GTT."Model Variant" := ModelVariant_G;
                TempCostOfBOM_GTT."Ingredient Replenishment Syst" := Item_LT."Replenishment System";

                TempCostOfBOM_GTT.Level := 0;

                TempCostOfBOM_GTT.Insert();
            end;
        }
        dataitem(CalcUnitCost; "Integer")
        {
            DataItemTableView = sorting(Number);

            trigger OnAfterGetRecord()
            var
                Item_LT: Record Item;
            begin
                // 1. EK Preis auf alle Einkaufsartikel schreiben
                TempCostOfBOM_GTT.Reset();
                TempCostOfBOM_GTT.SetRange("Ingredient Replenishment Syst", TempCostOfBOM_GTT."Ingredient Replenishment Syst"::Purchase);
                if TempCostOfBOM_GTT.Find('-') then
                    repeat
                        // EK Preisfindung umstellen + mit Menge multiplizieren
                        Item_LT.Get(TempCostOfBOM_GTT."Ingredient No.");
                        TempCostOfBOM_GTT."Unit Cost" := Item_LT."Last Direct Cost";
                        TempCostOfBOM_GTT."Unit Amount" := TempCostOfBOM_GTT."Unit Cost" * TempCostOfBOM_GTT."BOM Qty Total.";
                        TempCostOfBOM_GTT.Modify();
                    until TempCostOfBOM_GTT.Next() = 0;

                // TempCostOfBOMAtachLine_GTT aktualisieren
                TempCostOfBOMAtachLine_GTT.Reset();
                TempCostOfBOMAtachLine_GTT.DeleteAll();

                TempCostOfBOM_GTT.Reset();
                TempCostOfBOM_GTT.Find('-');
                repeat
                    TempCostOfBOMAtachLine_GTT.Init();
                    TempCostOfBOMAtachLine_GTT.TransferFields(TempCostOfBOM_GTT);
                    TempCostOfBOMAtachLine_GTT.Insert();
                until TempCostOfBOM_GTT.Next() = 0;

                // 2. für Baugruppen den Preis aus Einkausartikeln zusammenrechnen u. von höchster Ebene rückwärts addieren
                TempCostOfBOM_GTT.Reset();
                TempCostOfBOM_GTT.SetCurrentKey(Level);
                TempCostOfBOM_GTT.Ascending(false);
                TempCostOfBOM_GTT.SetRange("Ingredient Replenishment Syst", TempCostOfBOM_GTT."Ingredient Replenishment Syst"::"Prod. Order");
                if TempCostOfBOM_GTT.Find('-') then
                    repeat
                        // Filtern auf Zugehörige Zeilennr.
                        TempCostOfBOMAtachLine_GTT.Reset();
                        TempCostOfBOMAtachLine_GTT.SetRange("Attach to Line No.", TempCostOfBOM_GTT."Line No.");
                        if TempCostOfBOMAtachLine_GTT.Find('-') then
                            repeat
                                TempCostOfBOM_GTT."Unit Amount" := TempCostOfBOM_GTT."Unit Amount" + TempCostOfBOMAtachLine_GTT."Unit Amount";
                                TempCostOfBOM_GTT.Modify();
                            until TempCostOfBOMAtachLine_GTT.Next() = 0;

                        // Wert auf anderer Tmp.Tab. aktualisieren
                        TempCostOfBOMAtachLine_GTT.Reset();
                        TempCostOfBOMAtachLine_GTT.Get(TempCostOfBOM_GTT."Line No.");
                        TempCostOfBOMAtachLine_GTT."Unit Amount" := TempCostOfBOM_GTT."Unit Amount";
                        TempCostOfBOMAtachLine_GTT.Modify();

                    until TempCostOfBOM_GTT.Next() = 0;

                /*
                // Test für Ergebnisse
                CostOfBOMTmp_GT.Reset();
                CostOfBOMTmp_GT.Find('-');
                repeat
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
            DataItemTableView = sorting(Number);
            column(PADSTR____CostOfBOMTmp_GT_Level________FORMAT_CostOfBOMTmp_GT_Level_; PadStr('', TempCostOfBOM_GTT.Level, ' ') + Format(TempCostOfBOM_GTT.Level))
            {
            }
            column(NoToPrint_G; NoToPrint_G)
            {
            }
            column(CostOfBOMTmp_GT__Unit_Cost_; TempCostOfBOM_GTT."Unit Cost")
            {
            }
            column(CostOfBOMTmp_GT__BOM_Qty_Total__; TempCostOfBOM_GTT."BOM Qty Total.")
            {
            }
            column(CostOfBOMTmp_GT__Unit_Amount_; TempCostOfBOM_GTT."Unit Amount")
            {
            }
            column(Item_GT_Description; Item_GT.Description)
            {
            }
            column(IngredientVariant_GT_Size; IngredientVariant_GT."BET FN Size")
            {
            }
            column(IngredientVariant_GT_Colour; IngredientVariant_GT."BET FN Colour")
            {
            }
            column(PrintCost_Number; Number)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if FirstLineZeile_G then
                    if TempCostOfBOM_GTT.Find('-') then
                        FirstLineZeile_G := false
                    else
                        TempCostOfBOM_GTT.Next(1);

                Item_GT.Reset();
                if not Item_GT.Get(TempCostOfBOM_GTT."Ingredient No.") then
                    Item_GT.Get(TempCostOfBOM_GTT."Model No.");

                IngredientVariant_GT.Reset();
                if not IngredientVariant_GT.Get(TempCostOfBOM_GTT."Ingredient No.", TempCostOfBOM_GTT."Ingredient Variant") then
                    IngredientVariant_GT.Get(TempCostOfBOM_GTT."Model No.", TempCostOfBOM_GTT."Model Variant");

                if TempCostOfBOM_GTT."Ingredient No." <> '' then
                    NoToPrint_G := TempCostOfBOM_GTT."Ingredient No."
                else
                    NoToPrint_G := TempCostOfBOM_GTT."Model No.";
            end;

            trigger OnPreDataItem()
            begin
                TempCostOfBOM_GTT.Reset();
                SetRange(Number, 1, TempCostOfBOM_GTT.Count());
                FirstLineZeile_G := true;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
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
        TempCostOfBOM_GTT: Record "BET FN Cost Of BOM" temporary;
        TempCostOfBOMAtachLine_GTT: Record "BET FN Cost Of BOM" temporary;
        CompItem: Record Item;
        Item_GT: Record Item;
        UpperLevelItem: Record Item;
        IngredientVariant_GT: Record "Item Variant";
        ModelVariant_GT: Record "Item Variant";
        ProdBOM: Record "Production BOM Header";
        BomComponent: array[99] of Record "Production BOM Line";
        UOMMgt: Codeunit "Unit of Measure Management";
        VersionMgt: Codeunit VersionManagement;
        FirstLineZeile_G: Boolean;
        ModelVariant_G: Code[10];
        VersionCode: array[99] of Code[10];
        ItemNo_G: Code[20];
        NoList: array[99] of Code[20];
        NoToPrint_G: Code[20];
        "Calc.Date": Date;
        BOMQty: Decimal;
        QtyPerUnitOfMeasure: Decimal;
        Quantity: array[99] of Decimal;
        Level: Integer;
        LineNo_G: Integer;
        NextLevel: Integer;
        AmountCaptionLbl: Label 'Amount';
        AsOfLbl: Label 'As of ';
        BomComponent_Level___No__CaptionLbl: Label 'No.';
        BomComponent_Level__DescriptionCaptionLbl: Label 'Description';
        BOMQtyCaptionLbl: Label 'Total Qty.';
        ColourCaptionLbl: Label 'Colour';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        PADSTR____Level________FORMAT_Level_CaptionLbl: Label 'Level';
        Quantity_Explosion_of_BOMCaptionLbl: Label 'Quantity Explosion of BOM';
        SizeCaptionLbl: Label 'Size';
        "StückpreisCaptionLbl": Label 'Unit Price';
        NoListType: array[99] of Option Item,"Production BOM";
        ItemFilter: Text[250];
}

