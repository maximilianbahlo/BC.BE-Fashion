/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5079200 "BET FN Fashion Initialize"
{
    // BEDAV USC 07.06.13 Erweiterungen aus Fashion Setup eingebaut
    // BEDAV USC 26.08.15 in OnRun FashionSetup_GT."Receipt Propose Qty." := true; entfernt, da Feld nirgends verwendet wurde (Ticket 523)
    // BEDAV CLI 30.09.15 in OnRun FashionSetup_GT."Default Colour" auskommentiert


    trigger OnRun()
    begin
        if not FashionSetup_GT.Get() then begin
            FashionSetup_GT.Init();
            FashionSetup_GT."Default Distribution Option" := FashionSetup_GT."Default Distribution Option"::Ranking;
            FashionSetup_GT."Create EAN card automaticly" := true;
            //FashionSetup_GT."Default Colour" := '000'; //BEDAV CLI 30.09.15
            CreateItemTracking();
            CreateNoSeries();

            FashionSetup_GT.Insert();
        end;
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        AllocationTxt: Label 'Allocation';
        BundleTxt: Label 'BUNDLE';
        ConsgmInvTxt: Label 'ConsgmInv';
        DistribuTxt: Label 'Distribu';
        EANCodesTxt: Label 'EAN Codes';
        EANTxt: Label 'EAN';
        GIDNOTxt: Label 'G-IDNO';
        GratifiTxt: Label 'Gratifi';
        GroupIdentNosTxt: Label 'Group Ident Nos.';
        NoSeriesTxt: Label 'No. Series';
        NosPropTxt: Label 'NOSPROP';
        OrdPropTxt: Label 'ORD_PROP';
        PackageTxt: Label 'PACKAGE';
        PricelistTxt: Label 'PRICELIST';
        PriceReduPlusTxt: Label 'PriceRedu+';
        PriceReduTxt: Label 'PriceRedu';
        ProdPlanTxt: Label 'ProdPlan';
        RecBookTxt: Label 'Rec_Book';
        RedistribuTxt: Label 'Redistribu';
        SalDistribTxt: Label 'SalDistrib';
        SalOrdCorrTxt: Label 'SalOrdCorr';
        SIDNOTxt: Label 'S-IDNO';
        SingleIdentNosTxt: Label 'Single Ident Nos.';
        StBinCheckTxt: Label 'StBinCheck';
        StocktakTxt: Label 'Stocktak';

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
            ItemTrackingCode_LT.Code := GIDNOTxt;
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
            ItemTrackingCode_LT.Code := SIDNOTxt;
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
        PrintjobTxt: Label 'LabelPrintJob';
    begin
        FashionSetup_GT."Group Ident Nos." := GIDNOTxt;
        if not NoSeries_LT.Get(GIDNOTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := GIDNOTxt;
            NoSeries_LT.Description := NoSeriesTxt + ' ' + GroupIdentNosTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + SingleIdentNosTxt;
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

        FashionSetup_GT."EAN Codes" := EANTxt;
        if not NoSeries_LT.Get(EANTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := EANTxt;
            NoSeries_LT.Description := NoSeriesTxt + ' ' + EANCodesTxt;
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := EANTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := '200000000000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT."Label Print Job Nos." := PrintjobTxt;
        if not NoSeries_LT.Get(PrintjobTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := PrintjobTxt;
            NoSeries_LT.Description := NoSeriesTxt + ' ' + PrintjobTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + DistribuTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + GratifiTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + PriceReduTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + PriceReduPlusTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + StBinCheckTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + AllocationTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + SalOrdCorrTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + SalDistribTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + ProdPlanTxt;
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

        FashionSetup_GT.Redistribution := RedistribuTxt;
        if not NoSeries_LT.Get(RedistribuTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := RedistribuTxt;
            NoSeries_LT.Description := NoSeriesTxt + ' ' + RedistribuTxt;
            NoSeries_LT."Default Nos." := true;
            NoSeries_LT."Manual Nos." := true;
            NoSeries_LT.Insert();
            NoSeriesLine_LT.Init();
            NoSeriesLine_LT."Series Code" := RedistribuTxt;
            NoSeriesLine_LT."Line No." := 10000;
            NoSeriesLine_LT."Starting No." := 'PP00000';
            NoSeriesLine_LT."Increment-by No." := 1;
            NoSeriesLine_LT.Insert();
        end;

        FashionSetup_GT.Stocktakings := StocktakTxt;
        if not NoSeries_LT.Get(StocktakTxt) then begin
            NoSeries_LT.Init();
            NoSeries_LT.Code := StocktakTxt;
            NoSeries_LT.Description := NoSeriesTxt + ' ' + StocktakTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + ConsgmInvTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + RecBookTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + PricelistTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + OrdPropTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + BundleTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + SalOrdCorrTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + SalOrdCorrTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + PackageTxt;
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
            NoSeries_LT.Description := NoSeriesTxt + ' ' + NosPropTxt;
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

        // Buchungscodeunits Warenausgang/Wareneingang
        BETFNHelpersSetup.EnableUseFNWhsePostingCODs();

        // Reklagrund in Verkaufsgutschrif & -reklamation
        BETFNHelpersSetup.EnableReturnReasonInSalesDocs();

        // Reklagrund in Einkaufsgutschrif & -reklamation
        BETFNHelpersSetup.EnableReturnReasonInPurchaseDocs();

        // Buchungsgruppen
        BETFNHelpersSetup.DisablePostWithEmptVATBusPosGrAllowed(); // Buchung ohne Buchungsgruppe verbieten

        // Marke
        BETFNHelpersSetup.EnableBrandCheck();

        // EK-Bestellung
        BETFNHelpersSetup.EnableExpRecDateInPurchOrder();
        BETFNHelpersSetup.EnableOrderDateInPurchOrder();
        BETFNHelpersSetup.EnablePurchOrderReleaseChecks();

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

        // Buchungscodeunits Warenausgang/Wareneingang
        BETFNHelpersSetup.DisableUseFNWhsePostingCODs();

        // Reklagrund in Verkaufsgutschrif & -reklamation
        BETFNHelpersSetup.DisableReturnReasonInSalesDocs();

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
        BETFNHelpersSetup.DisablePurchOrderReleaseChecks();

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

