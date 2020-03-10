codeunit 5232585 "Production BOM Line Functions"
{
    // beterna KWE 03.01.2020 - angelegt

    trigger OnRun()
    begin
    end;

    procedure OnBeforeDelete_FN(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    var
        ProdBOMSize_LT: Record "Production BOM Size Matrix";
        ProdBOMColour_LT: Record "Production BOM Colour Matrix";
        ProdBOMLine_LT: Record "Production BOM Line";
        ProdBOMConsumption_LT: Record "Production BOM Consumption";
    begin
        // beterna KWE 03.01.2020
        // Übernommen aus TAB99000772 "Production BOM Line" - OnDelete()).
        with Rec do begin
            ProdBOMSize_LT.Reset();
            ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMSize_LT.SetRange("Production BOM No.", "Production BOM No.");
            ProdBOMSize_LT.SetRange("Prod. BOM Line No. Base", "Line No.");
            if not ProdBOMSize_LT.IsEmpty() then
                ProdBOMSize_LT.DeleteAll(true);

            ProdBOMColour_LT.Reset();
            ProdBOMColour_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMColour_LT.SetRange("Production BOM No.", "Production BOM No.");
            ProdBOMColour_LT.SetRange("Prod. BOM Line No. Base", "Line No.");
            if not ProdBOMColour_LT.IsEmpty() then
                ProdBOMColour_LT.DeleteAll(true);

            ProdBOMConsumption_LT.Reset();
            ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMConsumption_LT.SetRange("Production BOM No.", "Production BOM No.");
            ProdBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", "Line No.");
            if not ProdBOMConsumption_LT.IsEmpty() then
                ProdBOMConsumption_LT.DeleteAll(true);

            if "Base BOM" then begin
                ProdBOMLine_LT.Reset();
                ProdBOMLine_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                ProdBOMLine_LT.SetRange("Production BOM No.", "Production BOM No.");
                ProdBOMLine_LT.SetRange("Prod. BOM Line No. Base", "Line No.");
                if not ProdBOMLine_LT.IsEmpty() then
                    ProdBOMLine_LT.DeleteAll(true);
            end;
        end;
    end;

    procedure OnBeforeInsert_FN(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    begin
        // beterna KWE 03.01.2020
        // Übernommen aus TAB99000772 "Production BOM Line" - OnInsert().
        with Rec do
            TestField("Production BOM No.");    // beterna MTH 25.07.18
    end;

    procedure OnAfterInsert_FN(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    var
        ProdBOMHeader_LT: Record "Production BOM Header";
    begin
        // beterna KWE 03.01.2020
        // Übernommen aus TAB 99000772 "Production BOM Line" - OnInsert().
        if not RunTrigger then
            exit;

        CopyExternalTextLines_FN(Rec);

        ProdBOMHeader_LT.Get(Rec."Production BOM No.");

        // beterna MTH 25.07.18...
        Rec."Model No." := ProdBOMHeader_LT."Model No.";
        Rec."Model No. 2" := ProdBOMHeader_LT."Model No. 2";
        // ...beterna MTH 25.07.18
    end;

    procedure OnBeforeValidateNo_FN(var Rec: Record "Production BOM Line")
    var
        ProductionBOMColourMatrix_LT: Record "Production BOM Colour Matrix";
        ProductionBOMSizeMatrix_LT: Record "Production BOM Size Matrix";
        ProductionBOMConsumption_LT: Record "Production BOM Consumption";
        UpdateNotAllowedErr: Label 'Update not allowed, colour-/size matrix already exists.';
    begin
        // beterna KWE 03.01.2020
        // Übernommen aus TAB99000772 "Production BOM Line" - No. - OnValidate().
        with Rec do begin
            ProductionBOMColourMatrix_LT.Reset();
            ProductionBOMColourMatrix_LT.SetRange("Production BOM No.", "Production BOM No.");
            ProductionBOMColourMatrix_LT.SetRange("Prod. BOM Line No. Base", "Line No.");
            if not ProductionBOMColourMatrix_LT.IsEmpty() then
                Error(UpdateNotAllowedErr);

            ProductionBOMSizeMatrix_LT.Reset();
            ProductionBOMSizeMatrix_LT.SetRange("Production BOM No.", "Production BOM No.");
            ProductionBOMSizeMatrix_LT.SetRange("Prod. BOM Line No. Base", "Line No.");
            if not ProductionBOMSizeMatrix_LT.IsEmpty() then
                Error(UpdateNotAllowedErr);

            ProductionBOMConsumption_LT.Reset();
            ProductionBOMConsumption_LT.SetRange("Production BOM No.", "Production BOM No.");
            ProductionBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", "Line No.");
            if not ProductionBOMConsumption_LT.IsEmpty() then
                Error(UpdateNotAllowedErr);
        end;
    end;

    procedure OnValidateNoOnAfterAssignItemFields_FN(var ProductionBOMLine: Record "Production BOM Line"; Item: Record Item)
    var
        FashionSetup_LT: Record "Fashion Setup";
        ItemCat_LT: Record "Item Category";
    begin
        // beterna KWE 03.01.2020
        // Übernommen aus TAB99000772 "Production BOM Line" - No. - OnValidate().
        with ProductionBOMLine do begin
            // beterna CLI 08.07.2019...
            FashionSetup_LT.Get();
            if FashionSetup_LT."Use Item Category" then
                ItemCat_LT.Get(Item."Item Category Code");
            // ...beterna CLI 08.07.2019
            "Item Category Code" := Item."Item Category Code";
            //"Product Group"      := Item."Product Group Code";  // beterna CLI 09.12.2018
            "Ingredient Vendor No." := Item."Vendor No.";
            "Ingredient Vendor Item No." := Item."Vendor Item No.";
            "Description 2" := Item."Description 2";
            "Description 3" := Item."Description 3";
            "No. 2" := Item."No. 2";
            CopyExternalTextLines_FN(ProductionBOMLine);
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyExternalTextLines_FN(ProductionBOMLine_PT: Record "Production BOM Line")
    var
        ExtendedTextLine_LT: Record "Extended Text Line";
        ProductionBOMCommentLine_LT: Record "Production BOM Comment Line";
        NextCounter_L: Integer;
    begin
        // beterna KWE 03.01.2020
        // Übernommen aus TAB99000772 "Production BOM Line"
        if (ProductionBOMLine_PT.Type <> ProductionBOMLine_PT.Type::Item) or (ProductionBOMLine_PT."No." = '') or
         (ProductionBOMLine_PT."Line No." = 0)
        then
            exit;

        ProductionBOMCommentLine_LT.Reset();
        ProductionBOMCommentLine_LT.SetRange("Production BOM No.", ProductionBOMLine_PT."Production BOM No.");
        ProductionBOMCommentLine_LT.SetRange("BOM Line No.", ProductionBOMLine_PT."Line No.");
        ProductionBOMCommentLine_LT.SetRange("Version Code", ProductionBOMLine_PT."Version Code");
        if ProductionBOMCommentLine_LT.FindLast() then
            NextCounter_L := ProductionBOMCommentLine_LT."Line No." + 10000
        else
            NextCounter_L := 10000;

        ExtendedTextLine_LT.Reset();
        ExtendedTextLine_LT.SetRange("Table Name", ExtendedTextLine_LT."Table Name"::Item);
        ExtendedTextLine_LT.SetRange("No.", ProductionBOMLine_PT."No.");
        ExtendedTextLine_LT.SetRange("Language Code", '');
        if ExtendedTextLine_LT.Find('-') then
            repeat
                Clear(ProductionBOMCommentLine_LT);
                ProductionBOMCommentLine_LT.Init();
                ProductionBOMCommentLine_LT."Production BOM No." := ProductionBOMLine_PT."Production BOM No.";
                ProductionBOMCommentLine_LT."BOM Line No." := ProductionBOMLine_PT."Line No.";
                ProductionBOMCommentLine_LT."Version Code" := ProductionBOMLine_PT."Version Code";
                ProductionBOMCommentLine_LT."Line No." := NextCounter_L;
                NextCounter_L += 10000;
                ProductionBOMCommentLine_LT.Comment := ExtendedTextLine_LT.Text;
                ProductionBOMCommentLine_LT.Insert();
            until ExtendedTextLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CalculateAmounts_FN(var Rec: Record "Production BOM Line")
    begin
        // beterna KWE 03.01.2020
        // Übernommen aus TAB99000772 "Production BOM Line"
        Rec.Amount := Rec.Quantity * Rec.Factor * Rec."Calc. Price";
    end;
}
