namespace BeTerna.Fashion.Demo.Warehouse;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Foundation.NoSeries;
using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Warehouse.Journal;
using Microsoft.Warehouse.Setup;

codeunit 5241256 "Create Warehouse No Series"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = rim,
        tabledata "BET FN Fashion Setup" = rm,
        tabledata "BET FN Quality Check Setup" = rim,
        tabledata "No. Series Line" = rm,
        tabledata "Warehouse Journal Batch" = ri,
        tabledata "Warehouse Journal Template" = ri,
        tabledata "Warehouse Setup" = rim;

    var
        NoSeries: Record "No. Series";
        WarehouseSetup: Record "Warehouse Setup";
        BETFNWarehouseSetup: Record "BET FN BE Warehouse Setup";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        FashionSetup: Record "BET FN Fashion Setup";
        CoreNo: Codeunit "Create Core No Series";
        WarehouseLabels: Codeunit "Warehouse Labels";

    trigger OnRun()
    begin
        CreateWarehouseNoSeries();
        //CreateFashionWarehouseNoSeries();
        CreateDeficiencyNoSeries();
        CreateQualityCheckNoSeries();
    end;

    local procedure CreateQualityCheckNoSeries()
    var
        QualityCheckSetup: Record "BET FN Quality Check Setup";
        NoSeriesLine: Record "No. Series Line";
        QualityCheckNoSeriesCode: Code[20];
    begin
        QualityCheckNoSeriesCode := WarehouseLabels.GetQualityCheckNoSeriesTok();

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, QualityCheckNoSeriesCode, WarehouseLabels.GetQualityCheckDocumentsLbl(), true, false, 'QS00000001', 'QS99999999');

        NoSeriesLine.SetRange("Series Code", QualityCheckNoSeriesCode);
        NoSeriesLine.SetRange("Warning No.", '');
        if NoSeriesLine.FindFirst() then begin
            NoSeriesLine.Validate("Warning No.", 'QS99999900');
            NoSeriesLine.Modify(true);
        end;

        if not QualityCheckSetup.Get() then begin
            QualityCheckSetup.Init();
            QualityCheckSetup.Insert(false);
        end;
        QualityCheckSetup.Validate("Quality Check Document Nos.", QualityCheckNoSeriesCode);
        QualityCheckSetup.Modify(false);
    end;

    local procedure CreateDeficiencyNoSeries()
    begin
        if not FashionSetup.Get() then
            exit;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'ML', 'Deficiency List', true, false, 'ML0001', 'ML9999');
        FashionSetup.Validate("Deficiency Nos.", 'ML');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'MLV', 'Deficiency List Template', true, false, 'MLV0001', 'MLV9999');
        FashionSetup.Validate("Deficiency Tmplt Nos.", 'MLV');


        FashionSetup.Modify(false);
    end;

    procedure CreateWarehouseNoSeries()
    begin
        // Warehouse Setup
        if not WarehouseSetup.Get() then begin
            WarehouseSetup.Init();
            WarehouseSetup.Insert(false);
        end;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-EING', 'Wareneingang', true, false, 'EING000001', 'EING999999');
        WarehouseSetup.Validate("Whse. Receipt Nos.", 'LOG-EING');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-EING+', 'Gebuchter Wareneingang', true, false, 'GEWE000001', 'GEWE999999');
        WarehouseSetup.Validate("Posted Whse. Receipt Nos.", 'LOG-EING+');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-AUSG', 'Warenausgang', true, false, 'WA000001', 'WA999999');
        WarehouseSetup.Validate("Whse. Ship Nos.", 'LOG-AUSG');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-AUSG+', 'Gebuchter Warenausgang', true, false, 'GEWA000001', 'GEWA999999');
        WarehouseSetup.Validate("Posted Whse. Shipment Nos.", 'LOG-AUSG+');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-EINL', 'Einlagerung', true, false, 'EINL000001', 'EINL999999');
        WarehouseSetup.Validate("Whse. Put-away Nos.", 'LOG-EINL');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-EINL+', 'Reg Einlagerung', true, false, 'REINL00001', 'REINL99999');
        WarehouseSetup.Validate("Registered Whse. Put-away Nos.", 'LOG-EINL+');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-KOMM', 'Kommissionierung', true, false, 'KOMM000001', 'KOMM999999');
        WarehouseSetup.Validate("Whse. Pick Nos.", 'LOG-KOMM');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-KOMM+', 'Registr. Kommissionierung', true, false, 'REGK000001', 'REGK999999');
        WarehouseSetup.Validate("Registered Whse. Pick Nos.", 'LOG-KOMM+');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-LPUML', 'Lagerpl.-Umlagerung', true, false, 'LPUML00001', 'LPUML99999');
        WarehouseSetup.Validate("Whse. Movement Nos.", 'LOG-LPUML');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'LOG-LPUML+', 'Registr. Lagerpl.-Umlagerung', true, false, 'RELU000001', 'RELU999999');
        WarehouseSetup.Validate("Registered Whse. Movement Nos.", 'LOG-LPUML+');

        WarehouseSetup.Modify(false);
    end;

    procedure CreateFashionWarehouseNoSeries()
    var
        MDENoSeriesCode: Code[10];
    begin
        MDENoSeriesCode := WarehouseLabels.GetMDEWarehouseJournal();

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, MDENoSeriesCode, 'MDE Journal Template', true, false, 'MDE000001', 'MDE999999');

        EnsureMDEWarehouseJournalTemplateAndBatch(MDENoSeriesCode);

        if not BETFNWarehouseSetup.Get() then begin
            BETFNWarehouseSetup.Init();
            BETFNWarehouseSetup.Insert(false);
        end;

        BETFNWarehouseSetup.Validate("MDE Whse. J. Template", MDENoSeriesCode);
        BETFNWarehouseSetup.Validate("MDE Whse. J. Batch Name", MDENoSeriesCode);
        BETFNWarehouseSetup.Validate("Whse. Cor. J. Template", MDENoSeriesCode);
        BETFNWarehouseSetup.Validate("Whse. Cor. J. Batch Name", MDENoSeriesCode);
        BETFNWarehouseSetup.Modify(false);
    end;

    local procedure EnsureMDEWarehouseJournalTemplateAndBatch(MDEWhseJournalCode: Code[10])
    var
        InventoryGeneralLabelMgmt: Codeunit "Inventory General Label Mgmt";
    begin
        if not WarehouseJournalTemplate.Get(MDEWhseJournalCode) then begin
            WarehouseJournalTemplate.Init();
            WarehouseJournalTemplate.Name := MDEWhseJournalCode;
            WarehouseJournalTemplate.Description := 'MDE Journal Template';
            WarehouseJournalTemplate.Validate(Type, WarehouseJournalTemplate.Type::Item);
            WarehouseJournalTemplate.Insert(true);
        end;

        WarehouseJournalBatch.Reset();
        WarehouseJournalBatch.SetRange("Journal Template Name", MDEWhseJournalCode);
        WarehouseJournalBatch.SetRange(Name, MDEWhseJournalCode);
        if WarehouseJournalBatch.FindFirst() then
            exit;

        WarehouseJournalBatch.Init();
        WarehouseJournalBatch.Validate("Journal Template Name", MDEWhseJournalCode);
        WarehouseJournalBatch.Name := MDEWhseJournalCode;
        WarehouseJournalBatch.Description := 'MDE Batch Name';
        WarehouseJournalBatch.Validate("Location Code", InventoryGeneralLabelMgmt.GetLoc03Tok());
        WarehouseJournalBatch.Insert(true);
    end;
}
