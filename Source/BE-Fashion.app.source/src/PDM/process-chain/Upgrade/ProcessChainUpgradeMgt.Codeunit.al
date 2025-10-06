namespace BeTerna.PDM.ProcessChain.Upgrade;
using BeTerna.PDM.ProcessChain.Task;
using BeTerna.PDM.ProcessChain.Template;
using BeTerna.PDM.ProcessChain.Document;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Item;
using BeTerna.PDM.ProcessChain.Setup;
using System.Upgrade;

codeunit 5407531 "Process Chain Upgrade Mgt"
{
    Access = Internal;
    Subtype = Upgrade;

    Permissions =
                tabledata "Process Chain Task" = RIM,
                tabledata "Process Chain Templ Hdr" = RIM,
                tabledata "Process Chain Templ Ln" = RIM,
                tabledata "Process Chain Hdr" = RIM,
                tabledata "Process Chain Ln" = RIM,
                tabledata "Process Chain Hdr Tp As" = RIM,
                tabledata "Process Chain Setup" = RIM,
                tabledata "BET FN PDM Setup" = r;

    trigger OnUpgradePerCompany()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        // Process Chain Setup
        // Check whether the tag has been used before, and if so, don't run upgrade code
        if not UpgradeTagMgt.HasUpgradeTag(GetMoveProcessChainSetupUpgradeTag()) then begin
            MoveProcessChainSetup();
            UpgradeTagMgt.SetUpgradeTag(GetMoveProcessChainSetupUpgradeTag());
        end;

        // Process Chain Tasks
        // Check whether the tag has been used before, and if so, don't run upgrade code
        if not UpgradeTagMgt.HasUpgradeTag(GetMoveProcessChainTasksUpgradeTag()) then begin
            MoveProcessChainTasks();
            UpgradeTagMgt.SetUpgradeTag(GetMoveProcessChainTasksUpgradeTag());
        end;

        // Process Chain Templates
        // Check whether the tag has been used before, and if so, don't run upgrade code
        if not UpgradeTagMgt.HasUpgradeTag(GetMoveProcessChainTemplatesUpgradeTag()) then begin
            MoveProcessChainTemplates();
            UpgradeTagMgt.SetUpgradeTag(GetMoveProcessChainTemplatesUpgradeTag());
        end;

        // Process Chain Documents
        // Check whether the tag has been used before, and if so, don't run upgrade code
        if not UpgradeTagMgt.HasUpgradeTag(GetMoveProcessChainDocumentsUpgradeTag()) then begin
            MoveProcessChainDocuments();
            UpgradeTagMgt.SetUpgradeTag(GetMoveProcessChainDocumentsUpgradeTag());
        end;
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetMoveProcessChainSetupUpgradeTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-1-MoveProcessChainSetup-250901');
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetMoveProcessChainTasksUpgradeTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-1-MoveProcessChainTasks-250901');
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetMoveProcessChainTemplatesUpgradeTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-1-MoveProcessChainTemplate-250901');
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    local procedure GetMoveProcessChainDocumentsUpgradeTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-1-MoveProcessChainDocuments-250901');
    end;

    local procedure MoveProcessChainSetup()
    var
        ProcessChainSetup: Record "Process Chain Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
    begin
        if BETFNPDMSetup.Get() and (BETFNPDMSetup."Default Item Procedure" <> '') then begin
            if not ProcessChainSetup.Get() then begin
                ProcessChainSetup.Init();
                ProcessChainSetup.Insert();
            end;
            ProcessChainSetup."Process Chain Document Nos" := BETFNPDMSetup."Default Item Procedure";
            ProcessChainSetup.Modify();
        end;
    end;

    local procedure MoveProcessChainTasks()
    var
        ProcessChainTask: Record "Process Chain Task";
        TempBETFNModelProcedureTasks: Record "BET FN Model Procedure Tasks" temporary;
        DataTransferCopyFields: DataTransfer;
    begin
        DataTransferCopyFields.SetTables(Database::"BET FN Model Procedure Tasks", Database::"Process Chain Task");
        DataTransferCopyFields.AddFieldValue(TempBETFNModelProcedureTasks.FieldNo(Code), ProcessChainTask.FieldNo(Code));
        DataTransferCopyFields.AddFieldValue(TempBETFNModelProcedureTasks.FieldNo(Description), ProcessChainTask.FieldNo(Description));
        DataTransferCopyFields.AddFieldValue(TempBETFNModelProcedureTasks.FieldNo("Description 2"), ProcessChainTask.FieldNo("Description 2"));
        DataTransferCopyFields.AddFieldValue(TempBETFNModelProcedureTasks.FieldNo(Duration), ProcessChainTask.FieldNo(Duration));
        DataTransferCopyFields.AddFieldValue(TempBETFNModelProcedureTasks.FieldNo(Responsibility), ProcessChainTask.FieldNo(Responsibility));
        DataTransferCopyFields.CopyRows();
    end;

    local procedure MoveProcessChainTemplates()
    var
        ProcessChainTemplateHdr: Record "Process Chain Templ Hdr";
        ProcessChainTemplLn: Record "Process Chain Templ Ln";
        BETFNModelProcedureTmplt: Record "BET FN Model Procedure Tmplt";
        BETFNModelProcedureTmpltLn: Record "BET FN Model Proc Tmplt Ln";
        DataTransferCopyFields: DataTransfer;
    begin
        // Template Header
        DataTransferCopyFields.SetTables(Database::"BET FN Model Procedure Tmplt", Database::"Process Chain Templ Hdr");
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmplt.FieldNo(Code), ProcessChainTemplateHdr.FieldNo(Code));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmplt.FieldNo(Description), ProcessChainTemplateHdr.FieldNo(Description));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmplt.FieldNo("Process Chain Type"), ProcessChainTemplateHdr.FieldNo("Process Chain Type"));
        DataTransferCopyFields.CopyRows();

        // Template Lines
        Clear(DataTransferCopyFields);
        DataTransferCopyFields.SetTables(Database::"BET FN Model Proc Tmplt Ln", Database::"Process Chain Templ Ln");
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmpltLn.FieldNo("Code"), ProcessChainTemplLn.FieldNo(Code));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmpltLn.FieldNo("Line No."), ProcessChainTemplLn.FieldNo("Line No."));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmpltLn.FieldNo(Duration), ProcessChainTemplLn.FieldNo(Duration));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmpltLn.FieldNo(Dependency), ProcessChainTemplLn.FieldNo("Next Task Code"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmpltLn.FieldNo("Kind of Receiver"), ProcessChainTemplLn.FieldNo("Receiver Type"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmpltLn.FieldNo(Responsibility), ProcessChainTemplLn.FieldNo(Responsibility));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmpltLn.FieldNo("Task Code"), ProcessChainTemplLn.FieldNo("Task Code"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmpltLn.FieldNo("Task Description"), ProcessChainTemplLn.FieldNo("Task Description"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureTmpltLn.FieldNo("Task Description 2"), ProcessChainTemplLn.FieldNo("Task Description 2"));
        DataTransferCopyFields.CopyRows();
    end;

    local procedure MoveProcessChainDocuments()
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainLn: Record "Process Chain Ln";
        BETFNProcessChainHeader: Record "BET FN Process Chain Header";
        BETFNProcessChainLine: Record "BET FN Process Chain Line";
        BETFNModelProcedureLine: Record "BET FN Model Procedure Line";
        DataTransferCopyFields: DataTransfer;
    begin
        // 1a. Process Chain Header for Assigned Purch. Order
        DataTransferCopyFields.SetTables(Database::"BET FN Process Chain Header", Database::"Process Chain Hdr");
        DataTransferCopyFields.AddSourceFilter(BETFNProcessChainHeader.FieldNo("Assigned Order No."), '<>%1', '');
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainHeader.FieldNo("No."), ProcessChainHdr.FieldNo("No."));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainHeader.FieldNo(Description), ProcessChainHdr.FieldNo(Description));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainHeader.FieldNo("No. Series"), ProcessChainHdr.FieldNo("No. Series"));
        DataTransferCopyFields.AddConstantValue(Database::"Purchase Header", ProcessChainHdr.FieldNo("Source Type"));
        DataTransferCopyFields.AddConstantValue(ProcessChainHdr."Source Subtype"::"1", ProcessChainHdr.FieldNo("Source Subtype"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainHeader.FieldNo("Assigned Order No."), ProcessChainHdr.FieldNo("Source No."));
        DataTransferCopyFields.CopyRows();

        // 1a. Process Chain Lines for Assigned Purch. Order
        Clear(DataTransferCopyFields);
        DataTransferCopyFields.SetTables(Database::"BET FN Process Chain Line", Database::"Process Chain Ln");
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Document No."), ProcessChainLn.FieldNo("Document No."));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Line No."), ProcessChainLn.FieldNo("Line No."));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Sample Type"), ProcessChainLn.FieldNo("BET FN Sample Type"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Quantity"), ProcessChainLn.FieldNo("Quantity"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Confirmed Date"), ProcessChainLn.FieldNo("Confirmed Date"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Due Date"), ProcessChainLn.FieldNo("Due Date"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Duration"), ProcessChainLn.FieldNo("Duration"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Item No."), ProcessChainLn.FieldNo("Item No."));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Manual Due Date"), ProcessChainLn.FieldNo("Manual Due Date"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Manual Start Date"), ProcessChainLn.FieldNo("Manual Start Date"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo(Dependency), ProcessChainLn.FieldNo("Next Task Code"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Receiver"), ProcessChainLn.FieldNo("Receiver"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Responsibility"), ProcessChainLn.FieldNo("Responsibility"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Start Date"), ProcessChainLn.FieldNo("Start Date"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Status"), ProcessChainLn.FieldNo("Status"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Task Code"), ProcessChainLn.FieldNo("Task Code"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo(Description), ProcessChainLn.FieldNo("Task Description"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainLine.FieldNo("Description 2"), ProcessChainLn.FieldNo("Task Description 2"));
        DataTransferCopyFields.CopyRows();

        // 1b. Process Chain Header for not Assigned Purch. Order --> Item
        Clear(DataTransferCopyFields);
        DataTransferCopyFields.SetTables(Database::"BET FN Process Chain Header", Database::"Process Chain Hdr");
        DataTransferCopyFields.AddSourceFilter(BETFNProcessChainHeader.FieldNo("Assigned Order No."), '=%1', '');
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainHeader.FieldNo("No."), ProcessChainHdr.FieldNo("No."));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainHeader.FieldNo(Description), ProcessChainHdr.FieldNo(Description));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainHeader.FieldNo("No. Series"), ProcessChainHdr.FieldNo("No. Series"));
        DataTransferCopyFields.AddConstantValue(Database::Item, ProcessChainHdr.FieldNo("Source Type"));
        DataTransferCopyFields.AddConstantValue(ProcessChainHdr."Source Subtype"::"0", ProcessChainHdr.FieldNo("Source Subtype"));
        DataTransferCopyFields.AddFieldValue(BETFNProcessChainHeader.FieldNo("Item No."), ProcessChainHdr.FieldNo("Source No."));
        DataTransferCopyFields.CopyRows();

        // 1b. Process Chain Lines for not Assigned Purch. Order --> Item
        Clear(DataTransferCopyFields);
        DataTransferCopyFields.SetTables(Database::"BET FN Model Procedure Line", Database::"Process Chain Ln");
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Document No."), ProcessChainLn.FieldNo("Document No."));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Line No."), ProcessChainLn.FieldNo("Line No."));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Sample Type"), ProcessChainLn.FieldNo("BET FN Sample Type"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Quantity"), ProcessChainLn.FieldNo("Quantity"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Confirmed Date"), ProcessChainLn.FieldNo("Confirmed Date"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Due Date"), ProcessChainLn.FieldNo("Due Date"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Duration"), ProcessChainLn.FieldNo("Duration"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Item No."), ProcessChainLn.FieldNo("Item No."));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Manual Due Date"), ProcessChainLn.FieldNo("Manual Due Date"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Manual Start Date"), ProcessChainLn.FieldNo("Manual Start Date"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Dependency"), ProcessChainLn.FieldNo("Next Task Code"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Receiver"), ProcessChainLn.FieldNo("Receiver"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Responsibility"), ProcessChainLn.FieldNo("Responsibility"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Start Date"), ProcessChainLn.FieldNo("Start Date"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Status"), ProcessChainLn.FieldNo("Status"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Task Code"), ProcessChainLn.FieldNo("Task Code"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo(Description), ProcessChainLn.FieldNo("Task Description"));
        DataTransferCopyFields.AddFieldValue(BETFNModelProcedureLine.FieldNo("Description 2"), ProcessChainLn.FieldNo("Task Description 2"));
        DataTransferCopyFields.CopyRows();
    end;


    // Register the new upgrade tag for new companies when they are created.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure OnGetPerCompanyTags(var PerCompanyUpgradeTags: List of [Code[250]])
    begin
        PerCompanyUpgradeTags.Add(GetMoveProcessChainSetupUpgradeTag());
        PerCompanyUpgradeTags.Add(GetMoveProcessChainTasksUpgradeTag());
        PerCompanyUpgradeTags.Add(GetMoveProcessChainTemplatesUpgradeTag());
        PerCompanyUpgradeTags.Add(GetMoveProcessChainDocumentsUpgradeTag());
    end;
}