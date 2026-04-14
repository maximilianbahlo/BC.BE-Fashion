/// <summary>
/// [nos]
/// Modules: 
/// </summary>
report 5079387 "BET FN NOS Proposal Create"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'NOS Proposal Create';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Keep In Stock Qties" = rid,
                      tabledata "BET FN NOS Proposal Header" = r,
                      tabledata "BET FN NOS Proposal Line" = r,
                      tabledata "Item" = rm,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r;

    dataset
    {
        dataitem("NOS Proposal Header"; "BET FN NOS Proposal Header")
        {
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            var
                KeepInStock_LT: Record "BET FN Keep In Stock Qties";
                Item_LT: Record Item;
                Location_LT: Record Location;
                LotQtyLineRef: RecordRef;
                LotQtyLineFieldRef: FieldRef;
                QtyCode: Code[10];
                VarCode_L: Code[10];
                i: Integer;
            begin
                NOSPropLin_GT.Reset();
                NOSPropLin_GT.SetRange("Document No.", "NOS Proposal Header"."No.");
                NOSPropLin_GT.SetRange("Line Type", NOSPropLin_GT."Line Type"::Quantity);
                NOSPropLin_GT.SetFilter("Total Quantity", '>0');

                Location_LT.Reset();
                Location_LT.SetRange("BET FN Location Price Group", "NOS Proposal Header"."Price Group");
                Location_LT.SetRange("Use As In-Transit", false);
                if Location_LT.Find('-') then
                    repeat

                        if DelBefore then begin
                            KeepInStock_LT.Reset();
                            KeepInStock_LT.SetCurrentKey("Location Code");
                            KeepInStock_LT.SetRange("Location Code", Location_LT.Code);
                            KeepInStock_LT.DeleteAll();
                        end;
                        if NOSPropLin_GT.Find('-') then
                            repeat
                                for i := NOSPropLin_GT.FieldNo(NOSPropLin_GT."Field 1") to NOSPropLin_GT.FieldNo(NOSPropLin_GT."Field 20") do begin
                                    QtyCode := '';
                                    DefaultQty := 0;
                                    LotQtyLineRef.GetTable(NOSPropLin_GT);
                                    LotQtyLineFieldRef := LotQtyLineRef.Field(i);
                                    QtyCode := Format(LotQtyLineFieldRef.Value());
                                    if Evaluate(DefaultQty, QtyCode) then begin
                                        VarCode_L := CheckVariantExists(NOSPropLin_GT, i);
                                        if (VarCode_L <> '') and (DefaultQty <> 0) then begin
                                            ItemVar_GT.Get(NOSPropLin_GT."Item No.", VarCode_L);
                                            CreateLine(Location_LT, ItemVar_GT, "NOS Proposal Header", DefaultQty);
                                        end;
                                    end;
                                end;
                                Item_LT.Get(NOSPropLin_GT."Item No.");
                                if (not Item_LT."BET FN NOS") or (Item_LT."BET FN Replenishment By" <> Item_LT."BET FN Replenishment By"::"Keep in Stock Quantities") then begin
                                    case true of
                                        (not Item_LT."BET FN NOS"):
                                            Item_LT.Validate("BET FN NOS", true);
                                        (Item_LT."BET FN Replenishment By" <> Item_LT."BET FN Replenishment By"::"Keep in Stock Quantities"):
                                            Item_LT.Validate("BET FN Replenishment By", Item_LT."BET FN Replenishment By"::"Keep in Stock Quantities");
                                    end;
                                    Item_LT.Modify(true);
                                end;
                            until NOSPropLin_GT.Next() = 0;
                    until Location_LT.Next() = 0;
            end;

            trigger OnPreDataItem()
            var
                CreateNewVariantsLbl: Label 'Create new Variants\';
            begin
                DialWindow.Open(CreateNewVariantsLbl + '@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');

                Sum := Count() * Loca_GT.Count();
                Counter := 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        DelBefore := true;
    end;

    var
        NOSPropLin_GT: Record "BET FN NOS Proposal Line";
        ItemVar_GT: Record "Item Variant";
        Loca_GT: Record Location;
        DelBefore: Boolean;
        DefaultQty: Decimal;
        DialWindow: Dialog;
        Counter: Integer;
        "Sum": Integer;

    /// <summary>
    /// CheckVariantExists.
    /// </summary>
    /// <param name="LotLineLoc">Record "BET FN NOS Proposal Line".</param>
    /// <param name="FieldNoLoc">Integer.</param>
    /// <returns>Return variable ItemVarCode of type Code[10].</returns>
    procedure CheckVariantExists(LotLineLoc: Record "BET FN NOS Proposal Line"; FieldNoLoc: Integer) ItemVarCode: Code[10]
    var
        LotSizeLineLoc: Record "BET FN NOS Proposal Line";
        ItemVar: Record "Item Variant";
        LotSizeLineRef: RecordRef;
        LotSizeLineFieldRef: FieldRef;
        SizeCodeLoc: Code[10];
    begin
        ItemVarCode := '';
        if LotLineLoc."Line Type" = LotLineLoc."Line Type"::Quantity then begin
            LotSizeLineLoc.Reset();
            LotSizeLineLoc.SetRange("Document No.", LotLineLoc."Document No.");
            LotSizeLineLoc.SetRange("Item No.", LotLineLoc."Item No.");
            LotSizeLineLoc.SetRange("Size Run", LotLineLoc."Size Run");
            LotSizeLineLoc.SetRange("Line Type", LotSizeLineLoc."Line Type"::Size);
            LotSizeLineLoc.SetFilter("Line No.", '<%1', LotLineLoc."Line No.");

            if LotSizeLineLoc.FindLast() then begin

                LotSizeLineRef.GetTable(LotSizeLineLoc);
                LotSizeLineFieldRef := LotSizeLineRef.Field(FieldNoLoc);
                SizeCodeLoc := Format(LotSizeLineFieldRef.Value());
                ItemVar.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                ItemVar.SetRange("Item No.", LotLineLoc."Item No.");
                ItemVar.SetRange("BET FN Size Run", LotLineLoc."Size Run");
                ItemVar.SetRange("BET FN Colour", LotLineLoc.Colour);
                ItemVar.SetRange("BET FN Size", SizeCodeLoc);

                if ItemVar.FindFirst() then
                    ItemVarCode := ItemVar.Code;
            end;
        end;
    end;

    /// <summary>
    /// CreateLine.
    /// </summary>
    /// <param name="Loca_PT">Record Location.</param>
    /// <param name="ItemVar_PT">Record "Item Variant".</param>
    /// <param name="NOSPropHead_PT">Record "BET FN NOS Proposal Header".</param>
    /// <param name="Qty_P">Decimal.</param>
    procedure CreateLine(Loca_PT: Record Location; ItemVar_PT: Record "Item Variant"; NOSPropHead_PT: Record "BET FN NOS Proposal Header"; Qty_P: Decimal)
    var
        KeepInStock_LT: Record "BET FN Keep In Stock Qties";
        Item_LT: Record Item;
    begin
        Counter := Counter + 1;
        DialWindow.Update(1, Round(Counter / Sum * 10000, 1));
        if not KeepInStock_LT.Get(ItemVar_PT."Item No.", ItemVar_PT.Code, Loca_PT.Code, 0D) then begin
            Item_LT.Get(ItemVar_PT."Item No.");
            KeepInStock_LT.Init();
            KeepInStock_LT."Item No." := ItemVar_PT."Item No.";
            KeepInStock_LT."Variant Code" := ItemVar_PT.Code;
            KeepInStock_LT.Colour := ItemVar_PT."BET FN Colour";
            KeepInStock_LT."Size Run" := ItemVar_PT."BET FN Size Run";
            KeepInStock_LT.Size := ItemVar_PT."BET FN Size";
            KeepInStock_LT."Location Code" := Loca_PT.Code;
            KeepInStock_LT."Unit of Measure" := Item_LT."Purch. Unit of Measure";
            KeepInStock_LT."Starting Date" := NOSPropHead_PT."Start Date";
            KeepInStock_LT."Ending Date" := NOSPropHead_PT."Ending Date";
            KeepInStock_LT."Keep in Stock Quantity" := Qty_P;
            KeepInStock_LT."Source Type" := KeepInStock_LT."Source Type"::"NOS Proposal";
            KeepInStock_LT."Source No." := NOSPropHead_PT."No.";
            KeepInStock_LT.Insert();
        end;
    end;
}

