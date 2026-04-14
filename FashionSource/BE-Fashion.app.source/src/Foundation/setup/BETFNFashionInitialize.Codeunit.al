/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5079200 "BET FN Fashion Initialize"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = ri,
                      tabledata "Item Tracking Code" = ri,
                      tabledata "No. Series" = ri,
                      tabledata "No. Series Line" = ri;

    trigger OnRun()
    begin
        if not FashionSetup_GT.Get() then begin
            FashionSetup_GT.Init();
            FashionSetup_GT."Default Distribution Option" := FashionSetup_GT."Default Distribution Option"::Ranking;
            FashionSetup_GT."Create GTIN automatically" := true;
            CreateItemTracking();
            CreateNoSeries();

            FashionSetup_GT.Insert();
        end;
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        AllocationTxt: Label 'Allocation', MaxLength = 20;
        BundleTxt: Label 'BUNDLE', MaxLength = 20;
        ConsgmInvTxt: Label 'ConsgmInv', MaxLength = 20;
        DistribuTxt: Label 'Distribu', MaxLength = 20;
        GTINCodesTxt: Label 'GTIN Codes';
        GTINTxt: Label 'GTIN', Locked = true;
        GIDNOTxt: Label 'G-IDNO', MaxLength = 10;
        GratifiTxt: Label 'Gratifi', MaxLength = 20;
        GroupIdentNosTxt: Label 'Group Ident Nos.', MaxLength = 100;
        NoSeriesTxt: Label 'No. Series';
        NosPropTxt: Label 'NOSPROP', MaxLength = 20;
        OrdPropTxt: Label 'ORD_PROP', MaxLength = 20;
        PackageTxt: Label 'PACKAGE', MaxLength = 20;
        PricelistTxt: Label 'PRICELIST', MaxLength = 20;
        PriceReduPlusTxt: Label 'PriceRedu+', MaxLength = 20;
        PriceReduTxt: Label 'PriceRedu', MaxLength = 20;
        ProdPlanTxt: Label 'ProdPlan', MaxLength = 20;
        RecBookTxt: Label 'Rec_Book', MaxLength = 20;
        SalDistribTxt: Label 'SalDistrib', MaxLength = 20;
        SalOrdCorrTxt: Label 'SalOrdCorr', MaxLength = 20;
        SIDNOTxt: Label 'S-IDNO', MaxLength = 10;
        SingleIdentNosTxt: Label 'Single Ident Nos.', MaxLength = 100;
        StBinCheckTxt: Label 'StBinCheck', MaxLength = 20;
        StocktakTxt: Label 'Stocktak', MaxLength = 20;

    /// <summary>
    /// CreateItemTracking.
    /// </summary>
    procedure CreateItemTracking()
    var
        ItemTrackingCode_LT: Record "Item Tracking Code";
    begin
        FashionSetup_GT."Tracking Code Group Ident" := GIDNOTxt;
        if not ItemTrackingCode_LT.Get(GIDNOTxt) then begin
            ItemTrackingCode_LT.Init();
            ItemTrackingCode_LT.Code := CopyStr(GIDNOTxt, 1, MaxStrLen(ItemTrackingCode_LT.Code));
            ItemTrackingCode_LT.Description := GroupIdentNosTxt;
            ItemTrackingCode_LT."Lot Specific Tracking" := true;
            ItemTrackingCode_LT."Lot Info. Inbound Must Exist" := true;
            ItemTrackingCode_LT."Lot Info. Outbound Must Exist" := true;
            ItemTrackingCode_LT."Lot Warehouse Tracking" := true;
            ItemTrackingCode_LT."Lot Purchase Inbound Tracking" := true;
            ItemTrackingCode_LT."Lot Purchase Outbound Tracking" := true;
            ItemTrackingCode_LT."Lot Sales Inbound Tracking" := true;
            ItemTrackingCode_LT."Lot Sales Outbound Tracking" := true;
            ItemTrackingCode_LT."Lot Pos. Adjmt. Inb. Tracking" := true;
            ItemTrackingCode_LT."Lot Pos. Adjmt. Outb. Tracking" := true;
            ItemTrackingCode_LT."Lot Neg. Adjmt. Inb. Tracking" := true;
            ItemTrackingCode_LT."Lot Neg. Adjmt. Outb. Tracking" := true;
            ItemTrackingCode_LT."Lot Transfer Tracking" := true;
            ItemTrackingCode_LT."Lot Manuf. Inbound Tracking" := true;
            ItemTrackingCode_LT."Lot Manuf. Outbound Tracking" := true;
            ItemTrackingCode_LT.Insert();
        end;
        FashionSetup_GT."Tracking Code Single Ident" := SIDNOTxt;
        if not ItemTrackingCode_LT.Get(SIDNOTxt) then begin
            ItemTrackingCode_LT.Init();
            ItemTrackingCode_LT.Code := CopyStr(SIDNOTxt, 1, MaxStrLen(ItemTrackingCode_LT.Code));
            ItemTrackingCode_LT.Description := SingleIdentNosTxt;
            ItemTrackingCode_LT."SN Specific Tracking" := true;
            ItemTrackingCode_LT."SN Info. Inbound Must Exist" := true;
            ItemTrackingCode_LT."SN Info. Outbound Must Exist" := true;
            ItemTrackingCode_LT."SN Warehouse Tracking" := true;
            ItemTrackingCode_LT."SN Purchase Inbound Tracking" := true;
            ItemTrackingCode_LT."SN Purchase Outbound Tracking" := true;
            ItemTrackingCode_LT."SN Sales Inbound Tracking" := true;
            ItemTrackingCode_LT."SN Sales Outbound Tracking" := true;
            ItemTrackingCode_LT."SN Pos. Adjmt. Inb. Tracking" := true;
            ItemTrackingCode_LT."SN Pos. Adjmt. Outb. Tracking" := true;
            ItemTrackingCode_LT."SN Neg. Adjmt. Inb. Tracking" := true;
            ItemTrackingCode_LT."SN Neg. Adjmt. Outb. Tracking" := true;
            ItemTrackingCode_LT."SN Transfer Tracking" := true;
            ItemTrackingCode_LT."SN Manuf. Inbound Tracking" := true;
            ItemTrackingCode_LT."SN Manuf. Outbound Tracking" := true;
            ItemTrackingCode_LT.Insert();
        end;
    end;

    /// <summary>
    /// CreateNoSeries.
    /// </summary>
    procedure CreateNoSeries()
    var
        NoSeries_LT: Record "No. Series";
        NoSeriesLine_LT: Record "No. Series Line";
        PrintjobTxt: Label 'LabelPrintJob', MaxLength = 20;
    begin
        FashionSetup_GT."Group Ident Nos." := GIDNOTxt;
        if not NoSeries_LT.Get(GIDNOTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := GIDNOTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + GroupIdentNosTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := GIDNOTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := '1000000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Single Ident Nos." := SIDNOTxt;
        if not NoSeries_LT.Get(SIDNOTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := SIDNOTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + SingleIdentNosTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := SIDNOTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := '20000000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        //DAN 13.10.16
        // FashionSetup_GT."Main Ident Nos." := Text5079202_G;
        // if not NoSeries_LT.Get(Text5079202_G) then begin
        //  NoSeries_LT.Init();
        //  NoSeries_LT.Code := Text5079202_G;
        //  NoSeries_LT.Description := Text5079207_G + ' ' + Text5079208_G;
        //  NoSeries_LT."Default Nos." :=true;
        //  NoSeries_LT."Manual Nos." := true;
        //  NoSeries_LT.Insert();
        //  NoSeriesLine_LT.Init();
        //  NoSeriesLine_LT."Series Code" := Text5079202_G;
        //  NoSeriesLine_LT."Line No." := 10000;
        //  NoSeriesLine_LT."Starting No." := '3000000';
        //  NoSeriesLine_LT."Increment-by No." := 1;
        //  NoSeriesLine_LT.Insert();
        // end;

        FashionSetup_GT."GTIN Codes" := GTINTxt;
        if not NoSeries_LT.Get(GTINTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := GTINTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + GTINCodesTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := GTINTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := '200000000000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Label Print Job Nos." := PrintjobTxt;
        if not NoSeries_LT.Get(PrintjobTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := PrintjobTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + PrintjobTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := PrintjobTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'PJ00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Distributions := DistribuTxt;
        if not NoSeries_LT.Get(DistribuTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := DistribuTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + DistribuTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := DistribuTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'VT00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Gratifications := GratifiTxt;
        if not NoSeries_LT.Get(GratifiTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := GratifiTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + GratifiTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := GratifiTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'BO00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Retail Price Reductions" := PriceReduTxt;
        if not NoSeries_LT.Get(PriceReduTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := PriceReduTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + PriceReduTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := PriceReduTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'AS00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Posted Retail Price Reductions" := PriceReduPlusTxt;
        if not NoSeries_LT.Get(PriceReduPlusTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := PriceReduPlusTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + PriceReduPlusTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := PriceReduPlusTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'GAS00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Stocktaking Bin Check" := StBinCheckTxt;
        if not NoSeries_LT.Get(StBinCheckTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := StBinCheckTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + StBinCheckTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := StBinCheckTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'FK00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Allocations := AllocationTxt;
        if not NoSeries_LT.Get(AllocationTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := AllocationTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + AllocationTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := AllocationTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'ZT00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Sales Order Corrections" := SalOrdCorrTxt;
        if not NoSeries_LT.Get(SalOrdCorrTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := SalOrdCorrTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + SalOrdCorrTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := SalOrdCorrTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'KS00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Sales Distribution" := SalDistribTxt;
        if not NoSeries_LT.Get(SalDistribTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := SalDistribTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + SalDistribTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := SalDistribTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'KS00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Productplanning := ProdPlanTxt;
        if not NoSeries_LT.Get(ProdPlanTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := ProdPlanTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + ProdPlanTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := ProdPlanTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'PP00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Stocktakings := StocktakTxt;
        if not NoSeries_LT.Get(StocktakTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := StocktakTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + StocktakTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := StocktakTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'PP00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Consignment Invoices" := ConsgmInvTxt;
        if not NoSeries_LT.Get(ConsgmInvTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := ConsgmInvTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + ConsgmInvTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := ConsgmInvTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'PP00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Receipt Book" := RecBookTxt;
        if not NoSeries_LT.Get(RecBookTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := RecBookTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + RecBookTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := RecBookTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'RB00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Whole Sale Price List" := PricelistTxt;
        if not NoSeries_LT.Get(PricelistTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := PricelistTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + PricelistTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := PricelistTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'PL00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Replenishments := OrdPropTxt;
        if not NoSeries_LT.Get(OrdPropTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := OrdPropTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + OrdPropTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := OrdPropTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'OP00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Bundle := BundleTxt;
        if not NoSeries_LT.Get(BundleTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := BundleTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + BundleTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := BundleTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'BU00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Posted Sales Order Corrections" := SalOrdCorrTxt;
        if not NoSeries_LT.Get(SalOrdCorrTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := SalOrdCorrTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + SalOrdCorrTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := SalOrdCorrTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'GKS00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Advices := SalOrdCorrTxt;
        if not NoSeries_LT.Get(SalOrdCorrTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := SalOrdCorrTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + SalOrdCorrTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := SalOrdCorrTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'AV00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Packages := PackageTxt;
        if not NoSeries_LT.Get(PackageTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := PackageTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + PackageTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := PackageTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'P00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."NOS Proposal" := NosPropTxt;
        if not NoSeries_LT.Get(NosPropTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := NosPropTxt;
            NoSeries_LT.Description := CopyStr(NoSeriesTxt + ' ' + NosPropTxt, 1, MaxStrLen(NoSeries_LT.Description));
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := NosPropTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'P00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;
    end;

    /// <summary>
    /// Standard Fashionchecks aktivieren
    /// </summary>
    procedure EnableDefaultFNChecks()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // Lagerortpflicht
        BETFNHelpersSetup.EnableLocationMandatory();

        // Verkaufsauftrag
        BETFNHelpersSetup.EnableSalesOrderReleaseChecks();
        BETFNHelpersSetup.EnableCentralWhseAsDefaultLocationInSalesOrder();
        BETFNHelpersSetup.EnableUnitPriceCheckInSalesDocument();

        // Artikelhierarchie
        BETFNHelpersSetup.EnableItemHierarchy();

        // FN Artikelvariante
        BETFNHelpersSetup.EnableFNItemVariant();

        // Warenausgang
        BETFNHelpersSetup.EnableInitQtyToShipInWhseShipment();
        BETFNHelpersSetup.EnableWarehouseShimentChecks();
        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // Wareneingang
        BETFNHelpersSetup.EnableCompleteWhseReceipts();

        // Reklagrund in Verkaufsgutschrif & -reklamation
        BETFNHelpersSetup.EnableReturnReasonInSalesDocs();

        BETFNHelpersSetup.EnableDirectUnitCostCheckInPurchDocument();

        // Reklagrund in Einkaufsgutschrif & -reklamation
        BETFNHelpersSetup.EnableReturnReasonInPurchaseDocs();

        // Buchungsgruppen
        BETFNHelpersSetup.DisablePostWithEmptVATBusPosGrAllowed(); // Buchung ohne Buchungsgruppe verbieten

        // Marke
        BETFNHelpersSetup.EnableBrandCheck();

        // EK-Bestellung
        BETFNHelpersSetup.EnableExpRecDateInPurchOrder();
        BETFNHelpersSetup.EnableOrderDateInPurchOrder();

        // BE-Warehouse Setup
        // Vorgabelänge für Lagerplatzcode deaktivieren
        BETFNHelpersSetup.DisableDefaultBinLength();

        // Warehouse Setup
        BETFNHelpersSetup.InitWarehouseSetup();

        // Fashion IC
        BETFNHelpersSetup.EnableFashionIC();

        // Direkte Umlagerung mit FN aktivieren
        BETFNHelpersSetup.EnablePostDirectTransferWithFN();

        // Artikelvariantenpflicht in Stückliste
        BETFNHelpersSetup.EnableItemVariantMandatoryForBOM();

        // Verkaufspreispflicht in Verkaufsbelegen aktivieren
        BETFNHelpersSetup.DisableNonGrossSalesPricenecess();
    end;

    /// <summary>
    /// Standard Fashionchecks deaktivieren
    /// </summary>
    procedure DisableDefaultFNChecks()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // Lagerortpflicht
        BETFNHelpersSetup.DisableLocationMandatory();

        // Verkaufsauftrag
        BETFNHelpersSetup.DisableSalesOrderReleaseChecks();
        BETFNHelpersSetup.DisableCentralWhseAsDefaultLocationInSalesOrder();
        BETFNHelpersSetup.DisableUnitPriceCheckInSalesDocument();

        // Artikelhierarchie
        BETFNHelpersSetup.DisableItemHierarchy();

        // FN Artikelvariante
        BETFNHelpersSetup.DisableFNItemVariant();

        // Warenausgang
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();
        BETFNHelpersSetup.DisableWarehouseShimentChecks();
        BETFNHelpersSetup.DisableCompleteWhseShipment();

        // Wareneingang
        BETFNHelpersSetup.DisableCompleteWhseReceipts();

        // Reklagrund in Verkaufsgutschrif & -reklamation
        BETFNHelpersSetup.DisableReturnReasonInSalesDocs();

        BETFNHelpersSetup.DisableDirectUnitCostCheckInPurchDocument();

        // Reklagrund in Einkaufsgutschrif & -reklamation
        BETFNHelpersSetup.DisableReturnReasonInPurchaseDocs();

        // Buchungsgruppen
        BETFNHelpersSetup.EnablePostWithEmptVATBusPosGrAllowed(); // Buchung ohne Buchungsgruppe erlauben

        // Marke
        BETFNHelpersSetup.DisableBrandCheck();

        // Buchen ohne Einstandspreis erlauben
        BETFNHelpersSetup.AllowPostingWithoutUnitCostOnAllLocations();

        // Vorgabelänge für Lagerplatzcode deaktivieren
        BETFNHelpersSetup.DisableDefaultBinLength();

        // EK-Bestellung
        BETFNHelpersSetup.DisableExpRecDateInPurchOrder();
        BETFNHelpersSetup.DisableOrderDateInPurchOrder();

        // Fashion IC
        BETFNHelpersSetup.DisableFashionIC();

        // Direkte Umlagerung mit FN deaktivieren
        BETFNHelpersSetup.DisablePostDirectTransferWithFN();

        // Artikelvariantenpflicht in Stückliste
        BETFNHelpersSetup.DisableItemVariantMandatoryForBOM();

        // Verkaufspreispflicht in Verkaufsbelegen aktivieren
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Disables No Suppress Commit error when posting
        BETFNHelpersSetup.DisableNoSuppressCommitErrorWhenPosting();
    end;

}

