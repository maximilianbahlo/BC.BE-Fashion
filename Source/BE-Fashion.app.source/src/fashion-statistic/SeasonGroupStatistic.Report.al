report 5079384 "Season Group Statistic"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/SeasonGroupStatistic.rdlc';
    Caption = 'Age Group Statistic';

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number);
            column(USERID; UserId())
            {
            }
            column(Filter_Auswertungsebene______FilterDisplaytext_G; 'Filter Auswertungsebene: ' + FilterDisplaytext_G)
            {
            }
            column(FORMAT_TODAY_0_4____________FORMAT_TIME_; Format(Today(), 0, 4) + ' / ' + Format(Time()))
            {
            }
            column(COMPANYNAME; CompanyName())
            {
            }
            column(FORMAT_ADatum_G_; Format(ADatum_G))
            {
            }
            column(ASaison_G; ASaison_G)
            {
            }
            column(FORMAT_Dataitem_G_; Format(Dataitem_G))
            {
            }
            column(FORMAT_VDatum_G_; Format(VDatum_G))
            {
            }
            column(Saison_____ASaisoncode_G_1_; 'Saison ' + ASaisoncode_G[1])
            {
            }
            column(Saison_____ASaisoncode_G_2_; 'Saison ' + ASaisoncode_G[2])
            {
            }
            column(Saison_____ASaisoncode_G_3_; 'Saison ' + ASaisoncode_G[3])
            {
            }
            column(Saison_____ASaisoncode_G_4_; 'Saison ' + ASaisoncode_G[4])
            {
            }
            column(Saison_Neuer_; 'Saison Neuer')
            {
            }
            column("Saison_Älter_"; 'Saison Älter')
            {
            }
            column(Lagerbestand_; 'Lagerbestand')
            {
            }
            column(Saison_____VSaisoncode_G_1_; 'Saison ' + VSaisoncode_G[1])
            {
            }
            column(Saison_____VSaisoncode_G_2_; 'Saison ' + VSaisoncode_G[2])
            {
            }
            column(Saison_____VSaisoncode_G_3_; 'Saison ' + VSaisoncode_G[3])
            {
            }
            column(Saison_____VSaisoncode_G_4_; 'Saison ' + VSaisoncode_G[4])
            {
            }
            column(FORMAT_DruckWerte_G_; Format(DruckWerte_G))
            {
            }
            column(DruckWerteText_G; DruckWerteText_G)
            {
            }
            column(DruckWerteText_G_Control1117300013; DruckWerteText_G)
            {
            }
            column(DruckWerteText_G_Control1117300014; DruckWerteText_G)
            {
            }
            column(DruckWerteText_G_Control1117300015; DruckWerteText_G)
            {
            }
            column(DruckWerteText_G_Control1117300016; DruckWerteText_G)
            {
            }
            column(DruckWerteText_G_Control1117300017; DruckWerteText_G)
            {
            }
            column(DruckWerteText_G_Control1117300018; DruckWerteText_G)
            {
            }
            column(Filter_Gruppierungsebene______FilterDisplaytext2_G; 'Filter Gruppierungsebene: ' + FilterDisplaytext2_G)
            {
            }
            column(VWerte_G_7_2_; VWerte_G[7, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_5_1_; VWerte_G[5, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_5_2_; VWerte_G[5, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_6_1_; VWerte_G[6, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_6_2_; VWerte_G[6, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_7_1_; VWerte_G[7, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_4_2_; VWerte_G[4, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_4_1_; VWerte_G[4, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_3_2_; VWerte_G[3, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_3_1_; VWerte_G[3, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_2_2_; VWerte_G[2, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_2_1_; VWerte_G[2, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_1_1_; VWerte_G[1, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_1_1_; AWerte_G[1, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(Gesamtsumme_; 'Gesamtsumme')
            {
            }
            column(AWerte_G_2_2_; AWerte_G[2, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_2_1_; AWerte_G[2, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_3_2_; AWerte_G[3, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_3_1_; AWerte_G[3, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_4_2_; AWerte_G[4, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_4_1_; AWerte_G[4, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_5_1_; AWerte_G[5, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_5_2_; AWerte_G[5, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_6_1_; AWerte_G[6, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_6_2_; AWerte_G[6, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_7_1_; AWerte_G[7, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_7_2_; AWerte_G[7, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_8_1_; VWerte_G[8, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_8_1_; AWerte_G[8, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_9_1_; AWerte_G[9, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_9_1_; VWerte_G[9, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_8_2_; AWerte_G[8, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_8_2_; VWerte_G[8, 2])
            {
                DecimalPlaces = 0 : 0;
            }
            column(VWerte_G_9_1__VWerte_G_1_1_; VWerte_G[9, 1] + VWerte_G[1, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(AWerte_G_9_1__AWerte_G_1_1_; AWerte_G[9, 1] + AWerte_G[1, 1])
            {
                DecimalPlaces = 0 : 0;
            }
            column(Season_Group_StatisticCaption; Season_Group_StatisticCaptionLbl)
            {
            }
            column(Example_EvaluationCaption; Example_EvaluationCaptionLbl)
            {
            }
            column(BEDAV_Microsoft_Dynamics_NAV_FashionCaption; BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl)
            {
            }
            column(Evaluaution_of_the_inventory_by_seasonCaption; Evaluaution_of_the_inventory_by_seasonCaptionLbl)
            {
            }
            column(Two_Reporting_Levels_can_be_selected_Caption; Two_Reporting_Levels_can_be_selected_CaptionLbl)
            {
            }
            column(No____DescriptionCaption; No____DescriptionCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Season_Group_StatisticCaption_Control1000000110; Season_Group_StatisticCaption_Control1000000110Lbl)
            {
            }
            column(Reporting_Date__Caption; Reporting_Date__CaptionLbl)
            {
            }
            column(Reporting_Season__Caption; Reporting_Season__CaptionLbl)
            {
            }
            column(Reporting_Level__Caption; Reporting_Level__CaptionLbl)
            {
            }
            column(Comparison_Date_Caption; Comparison_Date_CaptionLbl)
            {
            }
            column(EmptyStringCaption; EmptyStringCaptionLbl)
            {
            }
            column(EmptyStringCaption_Control1000000195; EmptyStringCaption_Control1000000195Lbl)
            {
            }
            column(EmptyStringCaption_Control1000000197; EmptyStringCaption_Control1000000197Lbl)
            {
            }
            column(EmptyStringCaption_Control1000000199; EmptyStringCaption_Control1000000199Lbl)
            {
            }
            column(EmptyStringCaption_Control1000000201; EmptyStringCaption_Control1000000201Lbl)
            {
            }
            column(EmptyStringCaption_Control1000000203; EmptyStringCaption_Control1000000203Lbl)
            {
            }
            column(Print_Values_Caption; Print_Values_CaptionLbl)
            {
            }
            column(SSCaption; SSCaptionLbl)
            {
            }
            column(SSCaption_Control1117300024; SSCaption_Control1117300024Lbl)
            {
            }
            column(AWCaption; AWCaptionLbl)
            {
            }
            column(AWCaption_Control1117300026; AWCaption_Control1117300026Lbl)
            {
            }
            column(EmptyStringCaption_Control1117300037; EmptyStringCaption_Control1117300037Lbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(PCaption; PCaptionLbl)
            {
            }
            column(PPCaption; PPCaptionLbl)
            {
            }
            column(Integer_Number; Number)
            {
            }
            dataitem(Season; Season)
            {
                DataItemTableView = SORTING("Starting Date") ORDER(Descending);
                column(AWerte_G_1_1__Control1000000086; AWerte_G[1, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(Leveltext_G; Leveltext_G)
                {
                }
                column(AWerte_G_2_2__Control1000000216; AWerte_G[2, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_2_1__Control1000000217; AWerte_G[2, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_3_2__Control1000000218; AWerte_G[3, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_3_1__Control1000000219; AWerte_G[3, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_4_2__Control1000000220; AWerte_G[4, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_4_1__Control1000000221; AWerte_G[4, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_5_1__Control1000000222; AWerte_G[5, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_5_2__Control1000000223; AWerte_G[5, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_6_1__Control1000000224; AWerte_G[6, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_6_2__Control1000000225; AWerte_G[6, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_7_1__Control1000000226; AWerte_G[7, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_7_2__Control1000000227; AWerte_G[7, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_7_2__Control1000000228; VWerte_G[7, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_1_1__Control1000000229; VWerte_G[1, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_2_2__Control1000000231; VWerte_G[2, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_2_1__Control1000000232; VWerte_G[2, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_3_2__Control1000000233; VWerte_G[3, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_3_1__Control1000000234; VWerte_G[3, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_4_2__Control1000000235; VWerte_G[4, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_4_1__Control1000000236; VWerte_G[4, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_5_1__Control1000000237; VWerte_G[5, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_5_2__Control1000000238; VWerte_G[5, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_6_1__Control1000000239; VWerte_G[6, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_6_2__Control1000000240; VWerte_G[6, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_7_1__Control1000000241; VWerte_G[7, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_8_1__Control1117300019; AWerte_G[8, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_8_1__Control1117300020; VWerte_G[8, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_9_1__Control1117300027; AWerte_G[9, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_9_1__Control1117300028; VWerte_G[9, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_8_2__Control1117300032; AWerte_G[8, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_8_2__Control1117300033; VWerte_G[8, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte_G_9_1__VWerte_G_1_1__Control1117300043; VWerte_G[9, 1] + VWerte_G[1, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte_G_9_1__AWerte_G_1_1__Control1117300044; AWerte_G[9, 1] + AWerte_G[1, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(PCaption_Control1117300002; PCaption_Control1117300002Lbl)
                {
                }
                column(PPCaption_Control1117300005; PPCaption_Control1117300005Lbl)
                {
                }
                column(Season_Code; Code)
                {
                }

                trigger OnAfterGetRecord()
                var
                    Season_LT: Record Season;
                begin
                    Lfd2_G := Lfd2_G + 1;
                    Window_G.Update(3, Code);
                    Window_G.Update(4, Round(Lfd2_G / Ges2_G * 10000, 1));
                    Season_GT.Get(ASaison_G);

                    if ("Starting Date" <= Season_GT."Starting Date") and
                       (i_G < 7)
                    then
                        i_G := i_G + 1;

                    if i_G = 7 then   // letzte Spalte Ältere aufteilen in FS und HW
                        if Season."Season Type" = Season."Season Type"::Winter then
                            i_G := i_G + 1; // Winter in Array 8,1 schreiben

                    with FashionStatistic_GT do begin
                        SetRange(SeasonFT, Code);
                        SetRange(DateFT, ADatum_G);
                        case DruckWerte_G of
                            DruckWerte_G::Mengen:
                                begin
                                    CalcFields("Inventory Quantity");
                                    AWerte_G[i_G, 1] := AWerte_G[i_G, 1] + "Inventory Quantity";
                                    if Season."Season Type" = Season."Season Type"::Winter then
                                        AWerte_G[9, 1] := AWerte_G[9, 1] + "Inventory Quantity"
                                    else
                                        AWerte_G[1, 1] := AWerte_G[1, 1] + "Inventory Quantity";
                                    SetRange(DateFT, VDatum_G);
                                    Season_LT.Reset();
                                    if Season_LT.Get(Season."Season To Compare") then
                                        SetRange(SeasonFT, Season_LT.Code);
                                    CalcFields("Inventory Quantity");
                                    VWerte_G[i_G, 1] := VWerte_G[i_G, 1] + "Inventory Quantity";
                                    if Season."Season Type" = Season."Season Type"::Winter then
                                        VWerte_G[9, 1] := VWerte_G[9, 1] + "Inventory Quantity"
                                    else
                                        VWerte_G[1, 1] := VWerte_G[1, 1] + "Inventory Quantity";
                                end;
                            DruckWerte_G::"Bestand Wert EK":
                                begin
                                    CalcFields("Inventory Value (Cost)");
                                    AWerte_G[i_G, 1] := AWerte_G[i_G, 1] + "Inventory Value (Cost)";
                                    if Season."Season Type" = Season."Season Type"::Winter then
                                        AWerte_G[9, 1] := AWerte_G[9, 1] + "Inventory Value (Cost)"
                                    else
                                        AWerte_G[1, 1] := AWerte_G[1, 1] + "Inventory Value (Cost)";
                                    SetRange(DateFT, VDatum_G);
                                    Season_LT.Reset();
                                    if Season_LT.Get(Season."Season To Compare") then
                                        SetRange(SeasonFT, Season_LT.Code);
                                    CalcFields("Inventory Value (Cost)");
                                    VWerte_G[i_G, 1] := VWerte_G[i_G, 1] + "Inventory Value (Cost)";
                                    if Season."Season Type" = Season."Season Type"::Winter then
                                        VWerte_G[9, 1] := VWerte_G[9, 1] + "Inventory Value (Cost)"
                                    else
                                        VWerte_G[1, 1] := VWerte_G[1, 1] + "Inventory Value (Cost)";
                                end;
                        end;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    Ges2_G := Count();
                    Lfd2_G := 0;
                    i_G := 2;
                    Clear(AWerte_G);
                    Clear(VWerte_G);
                end;
            }
            dataitem(Ganzzahl2; "Integer")
            {
                DataItemTableView = SORTING(Number);
                column(Gesamtsumme__Control1117300102; 'Gesamtsumme')
                {
                }
                column(VWerte2_G_1_1_; VWerte2_G[1, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_1_1_; AWerte2_G[1, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_9_1_; VWerte2_G[9, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_9_1_; AWerte2_G[9, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_9_1__VWerte2_G_1_1_; VWerte2_G[9, 1] + VWerte2_G[1, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_9_1__AWerte2_G_1_1_; AWerte2_G[9, 1] + AWerte2_G[1, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_2_1_; VWerte2_G[2, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_2_1_; AWerte2_G[2, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_2_2_; VWerte2_G[2, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_2_2_; AWerte2_G[2, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_3_1_; VWerte2_G[3, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_3_1_; AWerte2_G[3, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_3_2_; VWerte2_G[3, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_3_2_; AWerte2_G[3, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_4_1_; VWerte2_G[4, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_4_1_; AWerte2_G[4, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_4_2_; VWerte2_G[4, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_4_2_; AWerte2_G[4, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_5_1_; VWerte2_G[5, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_5_1_; AWerte2_G[5, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_5_2_; AWerte2_G[5, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_5_2_; VWerte2_G[5, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_6_1_; AWerte2_G[6, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_6_1_; VWerte2_G[6, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_6_2_; AWerte2_G[6, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_6_2_; VWerte2_G[6, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_7_1_; AWerte2_G[7, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_7_1_; VWerte2_G[7, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_7_2_; AWerte2_G[7, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_7_2_; VWerte2_G[7, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_8_1_; AWerte2_G[8, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_8_1_; VWerte2_G[8, 1])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(AWerte2_G_8_2_; AWerte2_G[8, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(VWerte2_G_8_2_; VWerte2_G[8, 2])
                {
                    DecimalPlaces = 0 : 0;
                }
                column(PPCaption_Control1117300103; PPCaption_Control1117300103Lbl)
                {
                }
                column(PCaption_Control1117300105; PCaption_Control1117300105Lbl)
                {
                }
                column(Ganzzahl2_Number; Number)
                {
                }
                dataitem(Season2; Season)
                {
                    DataItemTableView = SORTING("Starting Date") ORDER(Descending);
                    column(VWerte2_G_1_1__Control1117300050; VWerte2_G[1, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_9_1__Control1117300052; VWerte2_G[9, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_9_1__VWerte2_G_1_1__Control1117300053; VWerte2_G[9, 1] + VWerte2_G[1, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_2_1__Control1117300054; VWerte2_G[2, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_2_2__Control1117300057; VWerte2_G[2, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_3_1__Control1117300058; VWerte2_G[3, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_3_2__Control1117300060; VWerte2_G[3, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_4_1__Control1117300062; VWerte2_G[4, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_4_2__Control1117300064; VWerte2_G[4, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_5_1__Control1117300067; VWerte2_G[5, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_5_2__Control1117300082; VWerte2_G[5, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_6_1__Control1117300085; VWerte2_G[6, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_6_2__Control1117300087; VWerte2_G[6, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_7_1__Control1117300090; VWerte2_G[7, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_7_2__Control1117300094; VWerte2_G[7, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_8_1__Control1117300097; VWerte2_G[8, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(VWerte2_G_8_2__Control1117300100; VWerte2_G[8, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_1_1__Control1117300068; AWerte2_G[1, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(Leveltext_G_Control1117300069; Leveltext_G)
                    {
                    }
                    column(AWerte2_G_2_2__Control1117300070; AWerte2_G[2, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_2_1__Control1117300071; AWerte2_G[2, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_3_2__Control1117300072; AWerte2_G[3, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_3_1__Control1117300073; AWerte2_G[3, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_4_2__Control1117300074; AWerte2_G[4, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_4_1__Control1117300075; AWerte2_G[4, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_5_1__Control1117300076; AWerte2_G[5, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_9_1__Control1117300078; AWerte2_G[9, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_9_1__AWerte2_G_1_1__Control1117300079; AWerte2_G[9, 1] + AWerte2_G[1, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_5_2__Control1117300081; AWerte2_G[5, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_6_1__Control1117300084; AWerte2_G[6, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_6_2__Control1117300086; AWerte2_G[6, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_7_1__Control1117300089; AWerte2_G[7, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_7_2__Control1117300093; AWerte2_G[7, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_8_1__Control1117300096; AWerte2_G[8, 1])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(AWerte2_G_8_2__Control1117300099; AWerte2_G[8, 2])
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(PPCaption_Control1117300049; PPCaption_Control1117300049Lbl)
                    {
                    }
                    column(PCaption_Control1117300077; PCaption_Control1117300077Lbl)
                    {
                    }
                    column(Season2_Code; Code)
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        Season_LT: Record Season;
                    begin
                        b_G += 1;
                        Window_G.Update(7, Code);
                        Window_G.Update(8, Round(b_G * 9999 / Count2_G, 1));
                        Season_GT.Get(ASaison_G);

                        if ("Starting Date" <= Season_GT."Starting Date") and
                           (i_G < 7)
                        then
                            i_G := i_G + 1;

                        if i_G = 7 then   // letzte Spalte Ältere aufteilen in FS und HW
                            if "Season Type" = "Season Type"::Winter then
                                i_G := i_G + 1; // Winter in Array 8,1 schreiben

                        with FashionStatistic_GT do begin
                            SetRange(SeasonFT, Code);
                            SetRange(DateFT, ADatum_G);
                            case DruckWerte_G of
                                DruckWerte_G::Mengen:
                                    begin
                                        CalcFields("Inventory Quantity");
                                        AWerte2_G[i_G, 1] := AWerte2_G[i_G, 1] + "Inventory Quantity";
                                        if Season2."Season Type" = Season2."Season Type"::Winter then
                                            AWerte2_G[9, 1] := AWerte2_G[9, 1] + "Inventory Quantity"
                                        else
                                            AWerte2_G[1, 1] := AWerte2_G[1, 1] + "Inventory Quantity";
                                        SetRange(DateFT, VDatum_G);
                                        Season_LT.Reset();
                                        if Season_LT.Get(Season2."Season To Compare") then
                                            SetRange(SeasonFT, Season_LT.Code);
                                        CalcFields("Inventory Quantity");
                                        VWerte2_G[i_G, 1] := VWerte2_G[i_G, 1] + "Inventory Quantity";
                                        if Season2."Season Type" = Season2."Season Type"::Winter then
                                            VWerte2_G[9, 1] := VWerte2_G[9, 1] + "Inventory Quantity"
                                        else
                                            VWerte2_G[1, 1] := VWerte2_G[1, 1] + "Inventory Quantity";
                                    end;
                                DruckWerte_G::"Bestand Wert EK":
                                    begin
                                        CalcFields("Inventory Value (Cost)");
                                        AWerte2_G[i_G, 1] := AWerte2_G[i_G, 1] + "Inventory Value (Cost)";
                                        if Season2."Season Type" = Season2."Season Type"::Winter then
                                            AWerte2_G[9, 1] := AWerte2_G[9, 1] + "Inventory Value (Cost)"
                                        else
                                            AWerte2_G[1, 1] := AWerte2_G[1, 1] + "Inventory Value (Cost)";
                                        SetRange(DateFT, VDatum_G);
                                        Season_LT.Reset();
                                        if Season_LT.Get(Season2."Season To Compare") then
                                            SetRange(SeasonFT, Season_LT.Code);
                                        CalcFields("Inventory Value (Cost)");
                                        VWerte2_G[i_G, 1] := VWerte2_G[i_G, 1] + "Inventory Value (Cost)";
                                        if Season2."Season Type" = Season2."Season Type"::Winter then
                                            VWerte2_G[9, 1] := VWerte2_G[9, 1] + "Inventory Value (Cost)"
                                        else
                                            VWerte2_G[1, 1] := VWerte2_G[1, 1] + "Inventory Value (Cost)";
                                    end;
                            end;
                        end;
                    end;

                    trigger OnPreDataItem()
                    begin
                        Count2_G := Count();
                        b_G := 0;
                        i_G := 2;
                        Clear(AWerte2_G);
                        Clear(VWerte2_G);
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    a_G += 1;
                    Window_G.Update(5, Displaytext2_G);
                    Window_G.Update(6, Round(a_G * 9999 / Count1_G, 1));

                    if not FirstRecord_G then
                        case PrintBy_G of
                            PrintBy_G::Lagerort:
                                begin
                                    Location2_GT.Next();
                                    SetFilterLocation(Location2_GT.Code);
                                end;
                        end
                    else
                        FirstRecord_G := false;
                end;

                trigger OnPreDataItem()
                begin
                    case PrintBy_G of
                        PrintBy_G::Lagerort:
                            with Location2_GT do begin
                                Reset();
                                SetRange("Use As In-Transit", false);
                                SetCurrentKey(Sequence);
                                if Filtertext2_G <> '' then
                                    SetFilter(Code, Filtertext2_G);
                                if Find('-') then
                                    Ganzzahl2.SetRange(Number, 1, Count())
                                else
                                    CurrReport.Break();
                                SetFilterLocation(Code);
                            end;
                        PrintBy_G::" ":
                            CurrReport.Break();
                    end;
                    FirstRecord_G := true;
                    Count1_G := Count();
                    a_G := 0;
                    for i_G := 1 to 9 do
                        ;// CurrReport.CreateTotals(AWerte2_G[i_G, 1], VWerte2_G[i_G, 1]);
                    FilterDisplaytext2_G := Filtertext2_G;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if Dataitem_G <> Dataitem_G::Lagerort then
                    if LocationFilter_G <> '' then
                        FashionStatistic_GT.SetFilter(LocFT, LocationFilter_G)
                    else
                        FashionStatistic_GT.SetRange(LocFT);

                if not FirstRecord_G then
                    case Dataitem_G of
                        Dataitem_G::Abteilung:
                            begin
                                Division_GT.Next();
                                SetFilterMainWaregroup(Division_GT.Code);
                            end;
                        Dataitem_G::Hauptwarengruppe:
                            begin
                                MainWaregroup_GT.Next();
                                SetFilterItemCategory(MainWaregroup_GT.Code);
                            end;
                        Dataitem_G::Warengruppe:
                            begin
                                ItemCategory_GT.Next();
                                SetFilterItemCategory(ItemCategory_GT.Code);
                            end;
                        Dataitem_G::Kreditor:
                            begin
                                Vendor_GT.Next();
                                SetFilterVendor(Vendor_GT."No.");
                            end;
                        Dataitem_G::Lagerort:
                            begin
                                Location_GT.Next();
                                SetFilterLocation(Location_GT.Code);
                            end;
                    end
                else
                    FirstRecord_G := false;

                Lfd_G := Lfd_G + 1;
                Window_G.Update(1, Displaytext_G);
                Window_G.Update(2, Round(Lfd_G / Ges_G * 10000, 1));
            end;

            trigger OnPreDataItem()
            begin
                if not FashionRepSetup_GT.Get(UserId()) then begin
                    FashionRepSetup_GT.Init();
                    FashionRepSetup_GT."User ID" := UserId();
                    FashionRepSetup_GT.Insert();
                end;
                FashionRepSetup_GT."ADate AGS" := ADatum_G;
                FashionRepSetup_GT."VDate AGS" := VDatum_G;
                FashionRepSetup_GT."ASeason AGS" := ASaison_G;
                FashionRepSetup_GT."Dataitem  (Age Stat.)" := Dataitem_G;
                FashionRepSetup_GT."Filter Text (Age Stat.)" := Filtertext_G;
                FashionRepSetup_GT."Location Filter (Age Stat.)" := LocationFilter_G;
                FashionRepSetup_GT."Print By (Age Stat.)" := PrintBy_G;
                FashionRepSetup_GT."Filter Text2 (Age Stat.)" := Filtertext2_G;
                FashionRepSetup_GT.Modify();


                Commit();
                Window_G.Open(CalculateLbl +
                             '@2@@@@@@@@@@@@@@@@@@@@@@\' +
                             '\' +
                             SeasonLbl +
                             '@4@@@@@@@@@@@@@@@@@@@@@@\' +
                             GroupingLbl +
                             CalculationLbl +
                             ' @6@@@@@@@@@@@@@@@@@@@@@\' +
                             '\' +
                             Season2Lbl +
                             ' @8@@@@@@@@@@@@@@@@@@@@@');

                FashionStatistic_GT.Reset();
                case Dataitem_G of
                    Dataitem_G::Abteilung:
                        with Division_GT do begin
                            Reset();
                            if Filtertext_G <> '' then
                                SetFilter(Code, Filtertext_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterDivision(Code);
                        end;
                    Dataitem_G::Hauptwarengruppe:
                        with MainWaregroup_GT do begin
                            Reset();
                            if Filtertext_G <> '' then
                                SetFilter(Code, Filtertext_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterMainWaregroup(Code);
                        end;
                    Dataitem_G::Warengruppe:
                        with ItemCategory_GT do begin
                            Reset();
                            if Filtertext_G <> '' then
                                SetFilter(Code, Filtertext_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterItemCategory(Code);
                        end;
                    Dataitem_G::Kreditor:
                        with Vendor_GT do begin
                            Reset();
                            if Filtertext_G <> '' then
                                SetFilter("No.", Filtertext_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterVendor("No.");
                        end;
                    Dataitem_G::Lagerort:
                        with Location_GT do begin
                            Reset();
                            SetCurrentKey(Sequence);
                            SetRange(Location_GT."Use As In-Transit", false);
                            if Filtertext_G <> '' then
                                SetFilter(Code, Filtertext_G);
                            if Find('-') then
                                Integer.SetRange(Number, 1, Count())
                            else
                                CurrReport.Break();
                            SetFilterLocation(Code);
                        end;
                    Dataitem_G::" ":
                        CurrReport.Break();
                end;
                // -----------------------------------------------------
                Ges_G := GetRangeMax(Number);
                FirstRecord_G := true;
                Lfd_G := 0;
                for i_G := 1 to 9 do
                    ; // CurrReport.CreateTotals(AWerte_G[i_G, 1], VWerte_G[i_G, 1]);
                FilterDisplaytext_G := Filtertext_G;
                if (LocationFilter_G <> '') and (Dataitem_G <> Dataitem_G::Lagerort) then begin
                    FashionStatistic_GT.SetFilter(LocFT, LocationFilter_G);
                    if FilterDisplaytext_G <> '' then
                        FilterDisplaytext_G := FilterDisplaytext_G + '; Lagerortfilter: ' + LocationFilter_G
                    else
                        FilterDisplaytext_G := 'Lagerortfilter: ' + LocationFilter_G;
                end;

                Season_GT.Get(ASaison_G);
                TempDate_G := Season_GT."Starting Date";
                i_G := 2;
                Clear(ASaisoncode_G);
                Season_GT.Reset();
                Season_GT.SetCurrentKey("Starting Date");
                Season_GT.Ascending(false);
                if Season_GT.Find('-') then
                    repeat
                        if (Season_GT."Starting Date" <= TempDate_G) and
                           (i_G < 7)
                        then
                            i_G := i_G + 1;
                        if i_G in [3, 4, 5, 6] then begin
                            ASaisoncode_G[i_G - 2] := Season_GT.Code;
                            VSaisoncode_G[i_G - 2] := Season_GT."Season To Compare";
                        end;
                    until Season_GT.Next() = 0;

                // DruckWertText belegen...
                case DruckWerte_G of
                    DruckWerte_G::Mengen:
                        DruckWerteText_G := 'Stück';
                    DruckWerte_G::"Bestand Wert EK":
                        DruckWerteText_G := 'Wert EK';
                    DruckWerte_G::"Bestand Wert VK":
                        DruckWerteText_G := 'Wert VK';
                end;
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

                    field("Reporting Date"; ADatum_G)
                    {
                        Caption = 'Reporting Date';
                    }
                    field("Comparison Date"; VDatum_G)
                    {
                        Caption = 'Comparison Date';
                    }
                    field("Reporting Level"; Dataitem_G)
                    {
                        Caption = 'Reporting Level';

                        trigger OnValidate()
                        begin
                            Filtertext_G := '';
                        end;
                    }
                    field("Print By"; PrintBy_G)
                    {
                        Caption = 'Grouping Level';

                        trigger OnValidate()
                        begin
                            Filtertext2_G := '';
                        end;
                    }
                    field("Location Filter"; LocationFilter_G)
                    {
                        Caption = 'Location Filter';
                        TableRelation = Location;
                    }

                    field("Reporting Season"; ASaison_G)
                    {
                        Caption = 'Reporting Season';
                        TableRelation = Season;
                    }
                    field("Print Values"; DruckWerte_G)
                    {
                        Caption = 'Print Values';
                    }
                    field("Filter Reporting Level"; Filtertext_G)
                    {
                        Caption = 'Filter Reporting Level';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            case Dataitem_G of
                                Dataitem_G::Abteilung:
                                    begin
                                        Division_GT.Reset();
                                        if Page.RunModal(0, Division_GT) = Action::LookupOK then
                                            Filtertext_G := Division_GT.Code;
                                    end;
                                Dataitem_G::Hauptwarengruppe:
                                    begin
                                        MainWaregroup_GT.Reset();
                                        if Page.RunModal(0, MainWaregroup_GT) = Action::LookupOK then
                                            Filtertext_G := MainWaregroup_GT.Code;
                                    end;
                                Dataitem_G::Warengruppe:
                                    begin
                                        ItemCategory_GT.Reset();
                                        if Page.RunModal(Page::"Item Categories", ItemCategory_GT) = Action::LookupOK then
                                            Filtertext_G := ItemCategory_GT.Code;
                                    end;
                                Dataitem_G::Kreditor:
                                    begin
                                        Vendor_GT.Reset();
                                        if Page.RunModal(Page::"Vendor List", Vendor_GT) = Action::LookupOK then
                                            Filtertext_G := Vendor_GT."No.";
                                    end;
                                Dataitem_G::Lagerort:
                                    begin
                                        Location_GT.Reset();
                                        if Page.RunModal(Page::"Location List", Location_GT) = Action::LookupOK then
                                            Filtertext_G := Location_GT.Name;
                                    end;
                            end;
                        end;
                    }

                    field("Filter Grouping Level"; Filtertext2_G)
                    {
                        Caption = 'Filter Grouping Level';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            case PrintBy_G of
                                /*
                                PrintBy_G::Abteilung : BEGIN
                                  TabInventoryPostingGroup.RESET;
                                  IF Page.RunModal(Page::"Inventory Posting Groups List",TabInventoryPostingGroup) = Action::LookupOK THEN
                                    Filtertext2_G := TabInventoryPostingGroup.Code;
                                END;
                                PrintBy_G::Hauptwarengruppen : BEGIN
                                  Division_GT.RESET;
                                  IF Page.RunModal(Page::"Hauptwarengruppen Übersicht",Division_GT) = Action::LookupOK THEN
                                    Filtertext2_G := Division_GT.Hauptwarengruppe;
                                END;
                                PrintBy_G::Warengruppen : BEGIN
                                  MainWaregroup_GT.RESET;
                                  IF Page.RunModal(Page::"Warengruppen Übersicht",MainWaregroup_GT) = Action::LookupOK THEN
                                    Filtertext2_G := MainWaregroup_GT.Warengruppe;
                                END;
                                PrintBy_G::Warenuntergruppe : BEGIN
                                  ItemCategory_GT.RESET;
                                  IF Page.RunModal(Page::"Item Categories",ItemCategory_GT) = Action::LookupOK THEN
                                    Filtertext2_G := ItemCategory_GT.Code;
                                END;
                                PrintBy_G::Kreditor : BEGIN
                                  Vendor_GT.RESET;
                                  IF Page.RunModal(Page::"Vendor List",Vendor_GT) = Action::LookupOK THEN
                                    Filtertext2_G := Vendor_GT."No.";
                                END;
                                */
                                PrintBy_G::Lagerort:
                                    begin
                                        Location_GT.Reset();
                                        if Page.RunModal(Page::"Location List", Location_GT) = Action::LookupOK then
                                            Filtertext2_G := Location_GT.Code;
                                    end;
                            end;

                        end;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if FashionRepSetup_GT.Get(UserId()) then begin
                ADatum_G := FashionRepSetup_GT."ADate AGS";
                VDatum_G := FashionRepSetup_GT."VDate AGS";
                ASaison_G := FashionRepSetup_GT."ASeason AGS";
                Dataitem_G := FashionRepSetup_GT."Dataitem  (Age Stat.)";
                Filtertext_G := FashionRepSetup_GT."Filter Text (Age Stat.)";
                LocationFilter_G := FashionRepSetup_GT."Location Filter (Age Stat.)";
                PrintBy_G := FashionRepSetup_GT."Print By (Age Stat.)";
                Filtertext2_G := FashionRepSetup_GT."Filter Text2 (Age Stat.)";
            end;
        end;
    }

    labels
    {
    }

    var
        Season_GT: Record Season;
        FashionStatistic_GT: Record "Fashion Statistic";
        FashionRepSetup_GT: Record "Fashion Reporting Setup";
        Division_GT: Record Division;
        MainWaregroup_GT: Record "Main Waregroup";
        ItemCategory_GT: Record "Item Category";
        Vendor_GT: Record Vendor;
        Location_GT: Record Location;
        Location2_GT: Record Location;
        Window_G: Dialog;
        ADatum_G: Date;
        VDatum_G: Date;
        TempDate_G: Date;
        ASaison_G: Code[100];
        Ges_G: Integer;
        Lfd_G: Integer;
        Ges2_G: Integer;
        Lfd2_G: Integer;
        i_G: Integer;
        Dataitem_G: Option " ",Abteilung,Hauptwarengruppe,Warengruppe,Kreditor,Lagerort;
        Filtertext_G: Text[250];
        FilterDisplaytext_G: Text[250];
        Leveltext_G: Text[250];
        Displaytext_G: Text[250];
        LocationFilter_G: Text[250];
        FirstRecord_G: Boolean;
        AWerte_G: array[9, 2] of Decimal;
        VWerte_G: array[9, 2] of Decimal;
        ASaisoncode_G: array[7] of Code[10];
        VSaisoncode_G: array[7] of Code[10];
        DruckWerte_G: Option Mengen,"Bestand Wert EK","Bestand Wert VK";
        DruckWerteText_G: Text[30];
        PrintBy_G: Option " ",Lagerort;
        Filtertext2_G: Text[250];
        AWerte2_G: array[9, 2] of Decimal;
        VWerte2_G: array[9, 2] of Decimal;
        Displaytext2_G: Text[250];
        FilterDisplaytext2_G: Text[250];
        Count1_G: Integer;
        a_G: Integer;
        Count2_G: Integer;
        b_G: Integer;
        CalculateLbl: Label 'Calculate  #1############\';
        SeasonLbl: Label 'Season    #3############\';
        GroupingLbl: Label 'Grouping\';
        CalculationLbl: Label 'Calculation #5#########\';
        Season2Lbl: Label 'Season  #7##########\';
        Season_Group_StatisticCaptionLbl: Label 'Season Group Statistic';
        Example_EvaluationCaptionLbl: Label 'Example Evaluation';
        BEDAV_Microsoft_Dynamics_NAV_FashionCaptionLbl: Label 'BEDAV Microsoft Dynamics NAV Fashion';
        Evaluaution_of_the_inventory_by_seasonCaptionLbl: Label 'Evaluaution of the inventory by season';
        Two_Reporting_Levels_can_be_selected_CaptionLbl: Label 'Two Reporting Levels can be selected.';
        No____DescriptionCaptionLbl: Label 'No. / Description';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Season_Group_StatisticCaption_Control1000000110Lbl: Label 'Season Group Statistic';
        Reporting_Date__CaptionLbl: Label 'Reporting Date :';
        Reporting_Season__CaptionLbl: Label 'Reporting Season :';
        Reporting_Level__CaptionLbl: Label 'Reporting Level :';
        Comparison_Date_CaptionLbl: Label 'Comparison Date:';
        EmptyStringCaptionLbl: Label '%';
        EmptyStringCaption_Control1000000195Lbl: Label '%';
        EmptyStringCaption_Control1000000197Lbl: Label '%';
        EmptyStringCaption_Control1000000199Lbl: Label '%';
        EmptyStringCaption_Control1000000201Lbl: Label '%';
        EmptyStringCaption_Control1000000203Lbl: Label '%';
        Print_Values_CaptionLbl: Label 'Print Values:';
        SSCaptionLbl: Label 'SS';
        SSCaption_Control1117300024Lbl: Label 'SS';
        AWCaptionLbl: Label 'AW';
        AWCaption_Control1117300026Lbl: Label 'AW';
        EmptyStringCaption_Control1117300037Lbl: Label '%';
        TotalCaptionLbl: Label 'Total';
        PCaptionLbl: Label 'P';
        PPCaptionLbl: Label 'PP';
        PCaption_Control1117300002Lbl: Label 'P';
        PPCaption_Control1117300005Lbl: Label 'PP';
        PPCaption_Control1117300103Lbl: Label 'PP';
        PCaption_Control1117300105Lbl: Label 'P';
        PPCaption_Control1117300049Lbl: Label 'PP';
        PCaption_Control1117300077Lbl: Label 'P';

    [Scope('OnPrem')]
    procedure SetFilterDivision(Code_P: Code[10])
    var
        Division_LT: Record Division;
    begin
        FashionStatistic_GT.SetRange(DivisFT, Code_P);
        Displaytext_G := 'Abteilung ' + Code_P;
        if Division_LT.Get(Code_P) then
            Leveltext_G := 'Abteilung ' + Code_P + ' ' + Division_LT.Description;
    end;

    [Scope('OnPrem')]
    procedure SetFilterMainWaregroup(Code_P: Code[10])
    var
        MainWaregroup_LT: Record "Main Waregroup";
    begin
        FashionStatistic_GT.SetRange(MainWGFT, Code_P);
        Displaytext_G := 'HWG ' + Code_P;
        if MainWaregroup_LT.Get(Code_P) then
            Leveltext_G := 'HWG ' + Code_P + ' ' + MainWaregroup_LT.Description;
    end;

    [Scope('OnPrem')]
    procedure SetFilterItemCategory(Code_P: Code[10])
    var
        ItemCat_LT: Record "Item Category";
    begin
        FashionStatistic_GT.SetRange(ItemCatFT, Code_P);
        Displaytext_G := 'WG ' + Code_P;
        if ItemCat_LT.Get(Code_P) then
            Leveltext_G := 'WG ' + Code_P + ' ' + ItemCat_LT.Description;
    end;

    [Scope('OnPrem')]
    procedure SetFilterVendor(Code_P: Code[20])
    var
        Vendor_LT: Record Vendor;
    begin
        FashionStatistic_GT.SetRange(VendorFT, Code_P);
        Displaytext_G := 'Kreditor ' + Code_P;
        if Vendor_LT.Get(Code_P) then
            Leveltext_G := 'Kreditor ' + Code_P + ' ' + Vendor_LT.Name;
    end;

    [Scope('OnPrem')]
    procedure SetFilterLocation(Code_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        FashionStatistic_GT.SetRange(LocFT, Code_P);
        Displaytext_G := 'Lagerort ' + Code_P;
        if Location_LT.Get(Code_P) then
            Leveltext_G := 'Lagerort' + Code_P + ' ' + Location_LT.Name;
    end;
}

