/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407678 "BET FN MDE Control Line Mgt"
{

    trigger OnRun()
    begin
    end;


    procedure CreateControlLines(var MDEControlLine_PT: Record "BET FN MDE Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EntryNo_L: Integer;
        UpdateListTxt: Label 'Update List: ';
    begin
        if InitLines_P then
            EntryNo_L := 1;

        DeleteLinesBefore(MDEControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange(ControlLineCompanySetup_LT."Show in MDE Log.Control Center", true);
        ControlLineCompanySetup_LT.SetRange("Company Name", CompanyName);
        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(ControlLineCompanySetup_LT.Count, UpdateListTxt);
        if ControlLineCompanySetup_LT.Find('-') then begin
            repeat
                DialogMgt_LC.UpdateDialog(0);

                CalcValues(MDEControlLine_PT, ControlLineCompanySetup_LT."Company Name", EntryNo_L);

            until ControlLineCompanySetup_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure InitLine(var MDEControlLine_PT: Record "BET FN MDE Control Line"; CompanyName_P: Text[50]; Type_P: Integer; var EntryNo_P: Integer)
    begin
        MDEControlLine_PT.Init();
        MDEControlLine_PT."Enty No." := EntryNo_P;
        MDEControlLine_PT.Company := CompanyName_P;
        MDEControlLine_PT."Picking Type" := Type_P;
        MDEControlLine_PT.Insert();

        EntryNo_P += 1;
    end;

    local procedure DeleteLinesBefore(var MDEControlLine_PT: Record "BET FN MDE Control Line"; InitLines_P: Boolean)
    begin
        if InitLines_P and MDEControlLine_PT.IsTemporary() then begin
            MDEControlLine_PT.Reset();
            MDEControlLine_PT.DeleteAll();
        end;
    end;

    local procedure CalcValues(var MDEControlLine_PTT: Record "BET FN MDE Control Line" temporary; CompanyName_P: Text; var EntryNo_P: Integer)
    var
        i_L: Integer;
    begin
        //0   = Einzelauftrag
        //1   = Multi
        //2   = EIn Artikel Auftrag
        //9   = Gesamt
        for i_L := 0 to 2 do begin
            InitLine(MDEControlLine_PTT, CompanyName_P, i_L, EntryNo_P);
            //WA
            CalcWarehouseShipments(MDEControlLine_PTT, CompanyName_P, i_L);

            //WA Qty.
            CalcQtyWarehouseShipments(MDEControlLine_PTT, CompanyName_P, i_L);

            //KOM
            CalcWarehouseActivities(MDEControlLine_PTT, CompanyName_P, i_L);

            //KOM Qty.
            CalcQtyWarehouseActivities(MDEControlLine_PTT, CompanyName_P, i_L);

            //KOM POS
            CalcWarehouseActivityLines(MDEControlLine_PTT, CompanyName, i_L);

        end;

        CalcTotalPerCompany(MDEControlLine_PTT, CompanyName_P, EntryNo_P);
    end;

    local procedure CalcWarehouseShipments(var MDEControlLine_PTT: Record "BET FN MDE Control Line" temporary; ComanyName_P: Text; PickingType_P: Integer)
    var
        GetWhseShipmentForStatistic_LQ: Query "BET FN Get Whse Shpt For Stats";
    begin
        //0   = Einzelauftrag
        //1   = Multi
        //2   = EIn Artikel Auftrag
        //9  = Gesamt

        Clear(GetWhseShipmentForStatistic_LQ);
        GetWhseShipmentForStatistic_LQ.SetRange(Picking_Type, PickingType_P);

        //WA's
        if GetWhseShipmentForStatistic_LQ.Open() then
            if GetWhseShipmentForStatistic_LQ.Read() then
                MDEControlLine_PTT."No.of.Whse.Shipments" := GetWhseShipmentForStatistic_LQ.Count_;

        //WA's offen
        GetWhseShipmentForStatistic_LQ.SetRange(Status, GetWhseShipmentForStatistic_LQ.Status::Open);
        if GetWhseShipmentForStatistic_LQ.Open() then
            if GetWhseShipmentForStatistic_LQ.Read() then
                MDEControlLine_PTT."No.of.Whse.Shipments(open)" := GetWhseShipmentForStatistic_LQ.Count_;

        //WA's freigegeben
        GetWhseShipmentForStatistic_LQ.SetRange(Status, GetWhseShipmentForStatistic_LQ.Status::Released);
        if GetWhseShipmentForStatistic_LQ.Open() then
            if GetWhseShipmentForStatistic_LQ.Read() then
                MDEControlLine_PTT."No.of.Whse.Shipments(Released)" := GetWhseShipmentForStatistic_LQ.Count_;

        //WA's in Kommissionierung
        GetWhseShipmentForStatistic_LQ.SetRange(Status);
        GetWhseShipmentForStatistic_LQ.SetRange(Document_Status, GetWhseShipmentForStatistic_LQ.Document_Status::"Partially Picked");
        if GetWhseShipmentForStatistic_LQ.Open() then
            if GetWhseShipmentForStatistic_LQ.Read() then
                MDEControlLine_PTT."No.of.Whse.Shipments(InPick)" := GetWhseShipmentForStatistic_LQ.Count_;


        //WA's Kommissionierung abgeschlossen
        GetWhseShipmentForStatistic_LQ.SetFilter(Document_Status, '>%1', GetWhseShipmentForStatistic_LQ.Document_Status::"Partially Picked");
        if GetWhseShipmentForStatistic_LQ.Open() then
            if GetWhseShipmentForStatistic_LQ.Read() then
                MDEControlLine_PTT."No.of.Whse.Shipments(PickFin)" := GetWhseShipmentForStatistic_LQ.Count_;

        MDEControlLine_PTT.Modify();
    end;

    local procedure CalcWarehouseActivities(var MDEControlLine_PTT: Record "BET FN MDE Control Line" temporary; ComanyName_P: Text; PickingType_P: Integer)
    var
        GetWhseActivitiesForStatistic_LQ: Query "BET FN Get Whse ActivsForStats";
    begin
        //0   = Einzelauftrag
        //1   = Multi
        //2   = EIn Artikel Auftrag
        //9  = Gesamt

        //Menge Kommissionierung
        //Menge Kommissionierung (nicht zugewiesen)
        //Menge Kommissionierung (zugewiesen nicht gestartet)

        //Menge Kommissionierung (gestartet)

        Clear(GetWhseActivitiesForStatistic_LQ);
        GetWhseActivitiesForStatistic_LQ.SetRange(Picking_Type, PickingType_P);

        //Kommissionierungen
        if GetWhseActivitiesForStatistic_LQ.Open() then
            if GetWhseActivitiesForStatistic_LQ.Read() then
                MDEControlLine_PTT."No of.Whs.Activities" := GetWhseActivitiesForStatistic_LQ.Count_;

        //Kommissionierung (nicht zugewiesen)
        GetWhseActivitiesForStatistic_LQ.SetRange(Assigned_User_ID, '');
        if GetWhseActivitiesForStatistic_LQ.Open() then
            if GetWhseActivitiesForStatistic_LQ.Read() then
                MDEControlLine_PTT."No of.Whs.Activities(not ass)" := GetWhseActivitiesForStatistic_LQ.Count_;

        //Kommissionierung (zugewiesen nicht gestartet)
        GetWhseActivitiesForStatistic_LQ.SetFilter(Assigned_User_ID, '<>%1', '');
        GetWhseActivitiesForStatistic_LQ.SetRange(Last_Registering_No, '');
        if GetWhseActivitiesForStatistic_LQ.Open() then
            if GetWhseActivitiesForStatistic_LQ.Read() then
                MDEControlLine_PTT."No of.Whs.Activities(nstarted)" := GetWhseActivitiesForStatistic_LQ.Count_;

        //Kommissionierung (gestartet)
        GetWhseActivitiesForStatistic_LQ.SetRange(Assigned_User_ID);
        GetWhseActivitiesForStatistic_LQ.SetFilter(Last_Registering_No, '<>%1', '');
        if GetWhseActivitiesForStatistic_LQ.Open() then
            if GetWhseActivitiesForStatistic_LQ.Read() then
                MDEControlLine_PTT."No of.Whs.Activities(started)" := GetWhseActivitiesForStatistic_LQ.Count_;

        MDEControlLine_PTT.Modify();
    end;

    local procedure CalcQtyWarehouseActivities(var MDEControlLine_PTT: Record "BET FN MDE Control Line" temporary; ComanyName_P: Text; PickingType_P: Integer)
    var
        GetWhseQtyActivitiesForStat_LQ: Query "BET FN GetWhseQtyActivsForStat";
    begin
        //0   = Einzelauftrag
        //1   = Multi
        //2   = EIn Artikel Auftrag
        //9  = Gesamt

        //Menge Kommissionierung
        //Menge Kommissionierung (nicht zugewiesen)
        //Menge Kommissionierung (zugewiesen nicht gestartet)
        //Menge Kommissionierung (gestartet)

        Clear(GetWhseQtyActivitiesForStat_LQ);
        GetWhseQtyActivitiesForStat_LQ.SetRange(Picking_Type, PickingType_P);

        //Kommissionierungen
        if GetWhseQtyActivitiesForStat_LQ.Open() then
            if GetWhseQtyActivitiesForStat_LQ.Read() then
                MDEControlLine_PTT."Qty.in Whse.Activities" := GetWhseQtyActivitiesForStat_LQ.Sum_Total_Quantity_Outstand_Ta;

        //Kommissionierung (nicht zugewiesen)
        GetWhseQtyActivitiesForStat_LQ.SetRange(Assigned_User_ID, '');
        if GetWhseQtyActivitiesForStat_LQ.Open() then
            if GetWhseQtyActivitiesForStat_LQ.Read() then
                MDEControlLine_PTT."Qty.in Whse.Activities(notass)" := GetWhseQtyActivitiesForStat_LQ.Sum_Total_Quantity_Outstand_Ta;

        //Kommissionierung (zugwiesen nicht gestartat)
        GetWhseQtyActivitiesForStat_LQ.SetFilter(Assigned_User_ID, '<>%1', '');
        GetWhseQtyActivitiesForStat_LQ.SetRange(Last_Registering_No, '');
        if GetWhseQtyActivitiesForStat_LQ.Open() then
            if GetWhseQtyActivitiesForStat_LQ.Read() then
                MDEControlLine_PTT."Qty.inWhse.Activities(nstarted" := GetWhseQtyActivitiesForStat_LQ.Sum_Total_Quantity_Outstand_Ta;

        //Kommissionierung (gestartet)
        GetWhseQtyActivitiesForStat_LQ.SetRange(Assigned_User_ID);
        GetWhseQtyActivitiesForStat_LQ.SetFilter(Last_Registering_No, '<>%1', '');
        if GetWhseQtyActivitiesForStat_LQ.Open() then
            if GetWhseQtyActivitiesForStat_LQ.Read() then
                MDEControlLine_PTT."Qty.inWhse.Activities(started)" := GetWhseQtyActivitiesForStat_LQ.Sum_Total_Quantity_Outstand_Ta;

        MDEControlLine_PTT.Modify();
    end;

    local procedure CalcQtyWarehouseShipments(var MDEControlLine_PTT: Record "BET FN MDE Control Line" temporary; ComanyName_P: Text; PickingType_P: Integer)
    var
        GetWhseShipmentQtyForStatistic_LQ: Query "BET FN GetWhseShptQtyForStats";
    begin
        //0   = Einzelauftrag
        //1   = Multi
        //2   = EIn Artikel Auftrag
        //9  = Gesamt

        Clear(GetWhseShipmentQtyForStatistic_LQ);
        GetWhseShipmentQtyForStatistic_LQ.SetRange(Picking_Type, PickingType_P);

        //WA's
        if GetWhseShipmentQtyForStatistic_LQ.Open() then
            if GetWhseShipmentQtyForStatistic_LQ.Read() then
                MDEControlLine_PTT."Qty.Whse.Shipments" := GetWhseShipmentQtyForStatistic_LQ.Sum_Total_Quantity_Outstanding;

        //WA's offen
        GetWhseShipmentQtyForStatistic_LQ.SetRange(Status, GetWhseShipmentQtyForStatistic_LQ.Status::Open);
        if GetWhseShipmentQtyForStatistic_LQ.Open() then
            if GetWhseShipmentQtyForStatistic_LQ.Read() then
                MDEControlLine_PTT."Qty.Whse.Shipments(open)" := GetWhseShipmentQtyForStatistic_LQ.Sum_Total_Quantity_Outstanding;

        //WA's freigegeben
        GetWhseShipmentQtyForStatistic_LQ.SetRange(Status, GetWhseShipmentQtyForStatistic_LQ.Status::Released);
        if GetWhseShipmentQtyForStatistic_LQ.Open() then
            if GetWhseShipmentQtyForStatistic_LQ.Read() then
                MDEControlLine_PTT."Qty.Whse.Shipments(Released)" := GetWhseShipmentQtyForStatistic_LQ.Sum_Total_Quantity_Outstanding;

        //WA's in Kommissionierung
        GetWhseShipmentQtyForStatistic_LQ.SetRange(Document_Status, GetWhseShipmentQtyForStatistic_LQ.Document_Status::"Partially Picked");
        if GetWhseShipmentQtyForStatistic_LQ.Open() then
            if GetWhseShipmentQtyForStatistic_LQ.Read() then
                MDEControlLine_PTT."Qty.Whse.Shipments(InPick)" := GetWhseShipmentQtyForStatistic_LQ.Sum_Total_Quantity_Outstanding;


        //WA's Kommissionierung abgeschlossen
        GetWhseShipmentQtyForStatistic_LQ.SetFilter(Document_Status, '>%1', GetWhseShipmentQtyForStatistic_LQ.Document_Status::"Partially Picked");
        if GetWhseShipmentQtyForStatistic_LQ.Open() then
            if GetWhseShipmentQtyForStatistic_LQ.Read() then
                MDEControlLine_PTT."Qty.Whse.Shipments(PickFin)" := GetWhseShipmentQtyForStatistic_LQ.Sum_Total_Quantity_Outstanding;

        MDEControlLine_PTT.Modify();
    end;

    local procedure CalcWarehouseActivityLines(var MDEControlLine_PTT: Record "BET FN MDE Control Line" temporary; ComanyName_P: Text; PickingType_P: Integer)
    var
        GetWhseActivityLinForStatistic_LQ: Query "BET FN GetWhseActivLnForStats";
    begin
        //0   = Einzelauftrag
        //1   = Multi
        //2   = EIn Artikel Auftrag
        //9  = Gesamt

        //Menge POS Kommissionierung
        //Menge POS Kommissionierung (nicht zugewiesen)
        //Menge POS Kommissionierung (zugewiesen nicht gestartet)

        //Menge POS Kommissionierung (gestartet)

        Clear(GetWhseActivityLinForStatistic_LQ);
        GetWhseActivityLinForStatistic_LQ.SetRange(Picking_Type, PickingType_P);

        //Kommissionierungen
        if GetWhseActivityLinForStatistic_LQ.Open() then
            if GetWhseActivityLinForStatistic_LQ.Read() then
                MDEControlLine_PTT."No of.POS Whs.Activities" := GetWhseActivityLinForStatistic_LQ.Count_;

        //Kommissionierung (nicht zugewiesen)
        GetWhseActivityLinForStatistic_LQ.SetRange(Assigned_User_ID, '');
        if GetWhseActivityLinForStatistic_LQ.Open() then
            if GetWhseActivityLinForStatistic_LQ.Read() then
                MDEControlLine_PTT."No of.POS Activities(not ass)" := GetWhseActivityLinForStatistic_LQ.Count_;

        //Kommissionierung (zugewiesen nicht gestartet)
        GetWhseActivityLinForStatistic_LQ.SetFilter(Assigned_User_ID, '<>%1', '');
        GetWhseActivityLinForStatistic_LQ.SetRange(Last_Registering_No, '');
        if GetWhseActivityLinForStatistic_LQ.Open() then
            if GetWhseActivityLinForStatistic_LQ.Read() then
                MDEControlLine_PTT."No of.POS Activities(nstarted)" := GetWhseActivityLinForStatistic_LQ.Count_;

        //Kommissionierung (gestartet)
        GetWhseActivityLinForStatistic_LQ.SetRange(Assigned_User_ID);
        GetWhseActivityLinForStatistic_LQ.SetFilter(Last_Registering_No, '<>%1', '');
        if GetWhseActivityLinForStatistic_LQ.Open() then
            if GetWhseActivityLinForStatistic_LQ.Read() then
                MDEControlLine_PTT."No of.POS Activities(started)" := GetWhseActivityLinForStatistic_LQ.Count_;

        MDEControlLine_PTT.Modify();
    end;

    local procedure CalcTotalPerCompany(var MDEControlLine_PTT: Record "BET FN MDE Control Line" temporary; ComanyName_P: Text; var EntryNo_P: Integer)
    var
        TempSaveMDEControlLine_LTT: Record "BET FN MDE Control Line" temporary;
    begin
        //Summe über alle ziehen
        MDEControlLine_PTT.Reset();
        MDEControlLine_PTT.SetRange(Company, ComanyName_P);

        MDEControlLine_PTT.CalcSums("No.of.Whse.Shipments",
                                    "No.of.Whse.Shipments(open)",
                                    "No.of.Whse.Shipments(InPick)",
                                    "No.of.Whse.Shipments(Released)",
                                    "No.of.Whse.Shipments(PickFin)",
                                    "No of.Whs.Activities",
                                    "No of.Whs.Activities(not ass)",
                                    "No of.Whs.Activities(started)",
                                    "Qty.in Whse.Activities",
                                    "Qty.in Whse.Activities(notass)",
                                    "Qty.inWhse.Activities(started)",
                                    "Qty.Whse.Shipments",
                                    "Qty.Whse.Shipments(open)",
                                    "Qty.Whse.Shipments(Released)",
                                    "Qty.Whse.Shipments(InPick)",
                                    "Qty.Whse.Shipments(PickFin)",
                                    "No of.Whs.Activities(nstarted)",
                                    "Qty.inWhse.Activities(nstarted"
                                    );

        MDEControlLine_PTT.CalcSums("No of.POS Whs.Activities",
                                    "No of.POS Activities(not ass)",
                                    "No of.POS Activities(started)",
                                    "No of.POS Activities(nstarted)"
                                    );
        TempSaveMDEControlLine_LTT := MDEControlLine_PTT;

        InitLine(MDEControlLine_PTT, ComanyName_P, 9, EntryNo_P);
        MDEControlLine_PTT."No.of.Whse.Shipments" := TempSaveMDEControlLine_LTT."No.of.Whse.Shipments";
        MDEControlLine_PTT."No.of.Whse.Shipments(open)" := TempSaveMDEControlLine_LTT."No.of.Whse.Shipments(open)";
        MDEControlLine_PTT."No.of.Whse.Shipments(Released)" := TempSaveMDEControlLine_LTT."No.of.Whse.Shipments(Released)";
        MDEControlLine_PTT."No.of.Whse.Shipments(InPick)" := TempSaveMDEControlLine_LTT."No.of.Whse.Shipments(InPick)";
        MDEControlLine_PTT."No.of.Whse.Shipments(PickFin)" := TempSaveMDEControlLine_LTT."No.of.Whse.Shipments(PickFin)";

        MDEControlLine_PTT."Qty.Whse.Shipments" := TempSaveMDEControlLine_LTT."Qty.Whse.Shipments";
        MDEControlLine_PTT."Qty.Whse.Shipments(open)" := TempSaveMDEControlLine_LTT."Qty.Whse.Shipments(open)";
        MDEControlLine_PTT."Qty.Whse.Shipments(Released)" := TempSaveMDEControlLine_LTT."Qty.Whse.Shipments(Released)";
        MDEControlLine_PTT."Qty.Whse.Shipments(InPick)" := TempSaveMDEControlLine_LTT."Qty.Whse.Shipments(InPick)";
        MDEControlLine_PTT."Qty.Whse.Shipments(PickFin)" := TempSaveMDEControlLine_LTT."Qty.Whse.Shipments(PickFin)";

        MDEControlLine_PTT."No of.Whs.Activities" := TempSaveMDEControlLine_LTT."No of.Whs.Activities";
        MDEControlLine_PTT."No of.Whs.Activities(not ass)" := TempSaveMDEControlLine_LTT."No of.Whs.Activities(not ass)";
        MDEControlLine_PTT."No of.Whs.Activities(started)" := TempSaveMDEControlLine_LTT."No of.Whs.Activities(started)";
        MDEControlLine_PTT."No of.Whs.Activities(nstarted)" := TempSaveMDEControlLine_LTT."No of.Whs.Activities(nstarted)";

        MDEControlLine_PTT."Qty.in Whse.Activities" := TempSaveMDEControlLine_LTT."Qty.in Whse.Activities";
        MDEControlLine_PTT."Qty.in Whse.Activities(notass)" := TempSaveMDEControlLine_LTT."Qty.in Whse.Activities(notass)";
        MDEControlLine_PTT."Qty.inWhse.Activities(started)" := TempSaveMDEControlLine_LTT."Qty.inWhse.Activities(started)";
        MDEControlLine_PTT."Qty.inWhse.Activities(nstarted" := TempSaveMDEControlLine_LTT."Qty.inWhse.Activities(nstarted";

        MDEControlLine_PTT."No of.POS Whs.Activities" := TempSaveMDEControlLine_LTT."No of.POS Whs.Activities";
        MDEControlLine_PTT."No of.POS Activities(started)" := TempSaveMDEControlLine_LTT."No of.POS Activities(started)";
        MDEControlLine_PTT."No of.POS Activities(nstarted)" := TempSaveMDEControlLine_LTT."No of.POS Activities(nstarted)";
        MDEControlLine_PTT."No of.POS Activities(not ass)" := TempSaveMDEControlLine_LTT."No of.POS Activities(not ass)";
        MDEControlLine_PTT.Modify();
    end;
}

