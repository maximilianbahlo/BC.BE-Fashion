/// <summary>
/// [price-list-wholesale]
/// Modules: 
/// </summary>
report 5079391 "BET FN Price List Creation"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Create Price List';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.", "Item Category Code", "BET FN Season";

            trigger OnAfterGetRecord()
            begin
                if (Item."No." = Item."Item Category Code") then
                    CurrReport.Skip();  // keine diversen Artikel

                ProzCnt_G := ProzCnt_G + 1;
                Window_G.Update(1, Round((9999 / Item.Count()) * ProzCnt_G, 1));
                PrListLine_GT.SetRange("Price List Code", PrListHeader_GT."Price List Code");
                if PrListHeader_GT."Price List Type" = PrListHeader_GT."Price List Type"::Item then begin
                    PrListLine_GT.SetRange(PrListLine_GT."Item No.", Item."No.");
                    if not PrListLine_GT.Find('-') then begin
                        PrListLine_GT.Init();
                        LineNo_G := LineNo_G + 10000;
                        PosNo_G := PosNo_G + 1;
                        PrListLine_GT."Line No." := LineNo_G;
                        PrListLine_GT."Pos." := PosNo_G;
                        PrListLine_GT."Price List Code" := PrListHeader_GT."Price List Code";
                        PrListLine_GT.Collection := PrListHeader_GT.Collection;
                        PrListLine_GT."Calculation Model" := PrListHeader_GT."Calculation Model";
                        PrListLine_GT."Item No." := Item."No.";
                        PrListLine_GT.Insert();
                        PrListLine_GT.Validate("Item No.");
                        PrListLine_GT.Modify();
                    end;
                end else begin
                    SizeRunAssi_GT.Reset();
                    SizeRunAssi_GT.SetCurrentKey("Item No.");
                    SizeRunAssi_GT.SetRange("Item No.", Item."No.");
                    ColoursAssi_GT.Reset();
                    ColoursAssi_GT.SetRange("Item No.", Item."No.");
                    if ColoursAssi_GT.Find('-') then
                        repeat
                            Clear(SizeCode_G);
                            if SizeRunAssi_GT.Find('-') then
                                repeat
                                    Variant_GT.Reset();
                                    Variant_GT.SetRange("Item No.", Item."No.");
                                    Variant_GT.SetRange("BET FN Colour", ColoursAssi_GT."Colour Code");
                                    Variant_GT.SetRange("BET FN Size Run", SizeRunAssi_GT."Size Run");
                                    i_G := 1;
                                    if Variant_GT.FindSet(true, false) then
                                        repeat
                                            SizeCode_G[i_G] := Variant_GT."BET FN Size";
                                            i_G := i_G + 1;
                                        until (i_G > 20) or (Variant_GT.Next() = 0);
                                    PrListLine_GT.SetRange("Item No.", Item."No.");
                                    PrListLine_GT.SetRange(Colour, ColoursAssi_GT."Colour Code");
                                    PrListLine_GT.SetRange("Size Run", SizeRunAssi_GT."Size Run");
                                    if not PrListLine_GT.Find('-') then begin
                                        PrListLine_GT.Init();
                                        LineNo_G := LineNo_G + 10000;
                                        PosNo_G := PosNo_G + 1;
                                        PrListLine_GT."Line No." := LineNo_G;
                                        PrListLine_GT."Pos." := PosNo_G;
                                        PrListLine_GT."Price List Code" := PrListHeader_GT."Price List Code";
                                        PrListLine_GT.Collection := PrListHeader_GT.Collection;
                                        PrListLine_GT."Calculation Model" := PrListHeader_GT."Calculation Model";
                                        PrListLine_GT."Item No." := Item."No.";
                                        PrListLine_GT.Insert();
                                        PrListLine_GT.Validate("Item No.");
                                        PrListLine_GT.Colour := ColoursAssi_GT."Colour Code";
                                        PrListLine_GT."Size Run" := SizeRunAssi_GT."Size Run";
                                        if SizeCode_G[1] <> '' then
                                            PrListLine_GT."Size 1" := SizeCode_G[1];
                                        if SizeCode_G[2] <> '' then
                                            PrListLine_GT."Size 2" := SizeCode_G[2];
                                        if SizeCode_G[3] <> '' then
                                            PrListLine_GT."Size 3" := SizeCode_G[3];
                                        if SizeCode_G[4] <> '' then
                                            PrListLine_GT."Size 4" := SizeCode_G[4];
                                        if SizeCode_G[5] <> '' then
                                            PrListLine_GT."Size 5" := SizeCode_G[5];
                                        if SizeCode_G[6] <> '' then
                                            PrListLine_GT."Size 6" := SizeCode_G[6];
                                        if SizeCode_G[7] <> '' then
                                            PrListLine_GT."Size 7" := SizeCode_G[7];
                                        if SizeCode_G[8] <> '' then
                                            PrListLine_GT."Size 8" := SizeCode_G[8];
                                        if SizeCode_G[9] <> '' then
                                            PrListLine_GT."Size 9" := SizeCode_G[9];
                                        if SizeCode_G[10] <> '' then
                                            PrListLine_GT."Size 10" := SizeCode_G[10];
                                        if SizeCode_G[11] <> '' then
                                            PrListLine_GT."Size 11" := SizeCode_G[11];
                                        if SizeCode_G[12] <> '' then
                                            PrListLine_GT."Size 12" := SizeCode_G[12];
                                        if SizeCode_G[13] <> '' then
                                            PrListLine_GT."Size 13" := SizeCode_G[13];
                                        if SizeCode_G[14] <> '' then
                                            PrListLine_GT."Size 14" := SizeCode_G[14];
                                        if SizeCode_G[15] <> '' then
                                            PrListLine_GT."Size 15" := SizeCode_G[15];
                                        if SizeCode_G[16] <> '' then
                                            PrListLine_GT."Size 16" := SizeCode_G[16];
                                        if SizeCode_G[17] <> '' then
                                            PrListLine_GT."Size 17" := SizeCode_G[17];
                                        if SizeCode_G[18] <> '' then
                                            PrListLine_GT."Size 18" := SizeCode_G[18];
                                        if SizeCode_G[19] <> '' then
                                            PrListLine_GT."Size 19" := SizeCode_G[19];
                                        if SizeCode_G[20] <> '' then
                                            PrListLine_GT."Size 20" := SizeCode_G[20];
                                        PrListLine_GT.Modify();
                                    end;
                                until SizeRunAssi_GT.Next() = 0;
                        until ColoursAssi_GT.Next() = 0;
                end;
            end;

            trigger OnPreDataItem()
            begin
                PrListLineTest_GT.Reset();
                PrListLineTest_GT.SetRange("Price List Code", PrListHeader_GT."Price List Code");
                if PrListLineTest_GT.Find('+') then begin
                    LineNo_G := PrListLineTest_GT."Line No." + 10000;
                    PosNo_G := PrListLineTest_GT."Pos.";
                end else begin
                    LineNo_G := 0;
                    PosNo_G := 0;
                end;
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

    trigger OnPostReport()
    begin
        Window_G.Close();
    end;

    trigger OnPreReport()
    begin
        Window_G.Open('Errichte Preisliste ...                           \' +
                    '@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@1@');
        ProzCnt_G := 0;
    end;

    var
        PrListLine_GT: Record "BET FN Price List Ln Whl Sale";
        PrListLineTest_GT: Record "BET FN Price List Ln Whl Sale";
        Variant_GT: Record "Item Variant";
        PrListHeader_GT: Record "BET FN Price List Whole Sale";
        ColoursAssi_GT: Record "BET FN Colours Assigned";
        SizeRunAssi_GT: Record "BET FN Size Runs Assigned";
        LineNo_G: Integer;
        Window_G: Dialog;
        ProzCnt_G: Integer;
        PosNo_G: Integer;
        SizeCode_G: array[20] of Code[10];
        i_G: Integer;

    [Scope('OnPrem')]
    procedure DefListe(PriceList_PT: Record "BET FN Price List Whole Sale")
    begin
        PrListHeader_GT := PriceList_PT;
        PrListHeader_GT.TestField("Calculation Model");
    end;
}

