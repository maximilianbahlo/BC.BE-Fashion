namespace BeTerna.PDM.ProcessChain.Upgrade;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Setup;
using BeTerna.PDM.ProcessChain.Task;
using BeTerna.PDM.ProcessChain.Template;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using System.Upgrade;

codeunit 5407531 "Process Chain Upgrade Mgt"
{
    Access = Internal;
    Subtype = Upgrade;

    Permissions =
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Model Proc Tmplt Ln" = r,
        tabledata "BET FN Model Procedure Line" = r,
        tabledata "BET FN Model Procedure Tasks" = r,
        tabledata "BET FN Model Procedure Tmplt" = r,
        tabledata "BET FN Process Chain Header" = r,
        tabledata "BET FN Process Chain Line" = r,
        tabledata "Process Chain Hdr" = i,
        tabledata "Process Chain Hdr Tp As" = i,
        tabledata "Process Chain Ln" = i,
        tabledata "Process Chain Setup" = rim,
        tabledata "Process Chain Task" = i,
        tabledata "Process Chain Templ Hdr" = i,
        tabledata "Process Chain Templ Ln" = i;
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
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if BETFNFashionSetup.Get() then begin
            if not ProcessChainSetup.Get() then begin
                ProcessChainSetup.Init();
                ProcessChainSetup.Insert();
            end;
            ProcessChainSetup."Process Chain Document Nos" := BETFNFashionSetup."Process Chain Nos.";
            ProcessChainSetup."Show PO Proc. Chain on Item" := true;
            ProcessChainSetup."Auto Apply Template" := true;
            ProcessChainSetup.Modify();
        end;
    end;

    local procedure MoveProcessChainTasks()
    var
        ProcessChainTask: Record "Process Chain Task";
        BETFNModelProcedureTasks: Record "BET FN Model Procedure Tasks";
    begin
        BETFNModelProcedureTasks.Reset();
        if BETFNModelProcedureTasks.FindSet(false) then
            repeat
                ProcessChainTask.Init();
                ProcessChainTask."Code" := BETFNModelProcedureTasks."Code";
                ProcessChainTask.Description := BETFNModelProcedureTasks.Description;
                ProcessChainTask."Description 2" := BETFNModelProcedureTasks."Description 2";
                ProcessChainTask.Duration := BETFNModelProcedureTasks.Duration;
                ProcessChainTask.Responsibility := BETFNModelProcedureTasks.Responsibility;
                ProcessChainTask."BET FN Sample Type" := BETFNModelProcedureTasks."Sample Type";
                if ProcessChainTask."BET FN Sample Type" <> '' then
                    ProcessChainTask."Receiver Type" := ProcessChainTask."Receiver Type"::"Vendor Purchase Order";
                ProcessChainTask.Insert();
            until BETFNModelProcedureTasks.Next() = 0;
    end;

    local procedure MoveProcessChainTemplates()
    var
        ProcessChainTemplateHdr: Record "Process Chain Templ Hdr";
        ProcessChainTemplLn: Record "Process Chain Templ Ln";
        BETFNModelProcedureTmplt: Record "BET FN Model Procedure Tmplt";
        BETFNModelProcedureTmpltLn: Record "BET FN Model Proc Tmplt Ln";
    begin
        // Template Header
        BETFNModelProcedureTmplt.Reset();
        if BETFNModelProcedureTmplt.FindSet(false) then
            repeat
                ProcessChainTemplateHdr.Init();
                ProcessChainTemplateHdr."Code" := BETFNModelProcedureTmplt."Code";
                ProcessChainTemplateHdr.Description := BETFNModelProcedureTmplt.Description;
                ProcessChainTemplateHdr."Process Chain Type" := BETFNModelProcedureTmplt."Process Chain Type";
                ProcessChainTemplateHdr.Insert();

                // Template Lines
                BETFNModelProcedureTmpltLn.Reset();
                BETFNModelProcedureTmpltLn.SetRange("Code", BETFNModelProcedureTmplt."Code");
                if BETFNModelProcedureTmpltLn.FindSet(false) then
                    repeat
                        ProcessChainTemplLn.Init();
                        ProcessChainTemplLn."Code" := BETFNModelProcedureTmpltLn."Code";
                        ProcessChainTemplLn."Line No." := BETFNModelProcedureTmpltLn."Line No.";
                        ProcessChainTemplLn.Duration := BETFNModelProcedureTmpltLn.Duration;
                        ProcessChainTemplLn."Next Task Code" := BETFNModelProcedureTmpltLn.Dependency;
                        case BETFNModelProcedureTmpltLn."Kind of Receiver" of
                            BETFNModelProcedureTmpltLn."Kind of Receiver"::" ":
                                ProcessChainTemplLn."Receiver Type" := ProcessChainTemplLn."Receiver Type"::" ";
                            BETFNModelProcedureTmpltLn."Kind of Receiver"::Customer:
                                ProcessChainTemplLn."Receiver Type" := ProcessChainTemplLn."Receiver Type"::"Customer Sales Order";
                            BETFNModelProcedureTmpltLn."Kind of Receiver"::Vendor:
                                ProcessChainTemplLn."Receiver Type" := ProcessChainTemplLn."Receiver Type"::"Vendor Purchase Order";
                        end;
                        ProcessChainTemplLn.Responsibility := BETFNModelProcedureTmpltLn.Responsibility;
                        ProcessChainTemplLn."Task Code" := BETFNModelProcedureTmpltLn."Task Code";
                        ProcessChainTemplLn."Task Description" := BETFNModelProcedureTmpltLn."Task Description";
                        ProcessChainTemplLn."Task Description 2" := BETFNModelProcedureTmpltLn."Task Description 2";
                        ProcessChainTemplLn.Insert();


                    until BETFNModelProcedureTmpltLn.Next() = 0;
            until BETFNModelProcedureTmplt.Next() = 0;
    end;

    local procedure MoveProcessChainDocuments()
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainLn: Record "Process Chain Ln";
        ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As";
        BETFNProcessChainHeader: Record "BET FN Process Chain Header";
        BETFNProcessChainLine: Record "BET FN Process Chain Line";
        BETFNModelProcedureLine: Record "BET FN Model Procedure Line";
        NextLineNo: Integer;
    begin
        //  Process Chain Header
        BETFNProcessChainHeader.Reset();
        if BETFNProcessChainHeader.FindSet(false) then
            repeat
                ProcessChainHdr.Init();
                ProcessChainHdr."No." := BETFNProcessChainHeader."No.";
                ProcessChainHdr.Description := BETFNProcessChainHeader.Description;
                ProcessChainHdr."No. Series" := BETFNProcessChainHeader."No. Series";
                ProcessChainHdr."Item No." := BETFNProcessChainHeader."Item No.";
                case true of
                    BETFNProcessChainHeader."Assigned Order No." <> '':
                        begin
                            ProcessChainHdr."Source Type" := Database::"Purchase Header";
                            ProcessChainHdr."Source Subtype" := ProcessChainHdr."Source Subtype"::"1";
                            ProcessChainHdr."Source No." := BETFNProcessChainHeader."Assigned Order No.";
                        end;
                    BETFNProcessChainHeader."Assigned Order No." = '':
                        begin
                            ProcessChainHdr."Source Type" := Database::Item;
                            ProcessChainHdr."Source Subtype" := ProcessChainHdr."Source Subtype"::"0";
                            ProcessChainHdr."Source No." := BETFNProcessChainHeader."Item No.";
                        end;
                end;
                ProcessChainHdr.Insert();

                NextLineNo := 0;
                if BETFNProcessChainHeader."Procedure Template PDM" <> '' then begin
                    ProcessChainHdrTpAs.Init();
                    ProcessChainHdrTpAs."Document No." := ProcessChainHdr."No.";
                    NextLineNo += 10000;
                    ProcessChainHdrTpAs."Line No." := NextLineNo;
                    ProcessChainHdrTpAs."Template Code" := BETFNProcessChainHeader."Procedure Template PDM";
                    ProcessChainHdrTpAs.Sequence := NextLineNo / 10000;
                    ProcessChainHdrTpAs.Insert();
                end;
                if BETFNProcessChainHeader."Procedure Template Shipment" <> '' then begin
                    ProcessChainHdrTpAs.Init();
                    ProcessChainHdrTpAs."Document No." := ProcessChainHdr."No.";
                    NextLineNo += 10000;
                    ProcessChainHdrTpAs."Line No." := NextLineNo;
                    ProcessChainHdrTpAs."Template Code" := BETFNProcessChainHeader."Procedure Template Shipment";
                    ProcessChainHdrTpAs.Sequence := NextLineNo / 10000;
                    ProcessChainHdrTpAs.Insert();
                end;


                NextLineNo := 0;
                //  Process Chain Lines
                BETFNProcessChainLine.Reset();
                BETFNProcessChainLine.SetRange("Process Chain No.", BETFNProcessChainHeader."No.");
                if BETFNProcessChainLine.FindSet(false) then
                    repeat
                        ProcessChainLn.Init();
                        ProcessChainLn."Document No." := BETFNProcessChainLine."Process Chain No.";
                        NextLineNo += 10000;
                        ProcessChainLn."Line No." := NextLineNo;
                        ProcessChainLn."BET FN Sample Type" := BETFNProcessChainLine."Sample Type";
                        ProcessChainLn.Quantity := BETFNProcessChainLine.Quantity;
                        ProcessChainLn."Confirmed Date" := BETFNProcessChainLine."Confirmed Date";
                        ProcessChainLn."Due Date" := BETFNProcessChainLine."Due Date";
                        ProcessChainLn.Duration := BETFNProcessChainLine.Duration;
                        ProcessChainLn."Item No." := BETFNProcessChainLine."Item No.";
                        ProcessChainLn."Manual Due Date" := BETFNProcessChainLine."Manual Due Date";
                        ProcessChainLn."Manual Start Date" := BETFNProcessChainLine."Manual Start Date";
                        ProcessChainLn."Next Task Code" := BETFNProcessChainLine."Dependency";
                        ProcessChainLn.Receiver := BETFNProcessChainLine.Receiver;
                        ProcessChainLn.Responsibility := BETFNProcessChainLine.Responsibility;
                        ProcessChainLn."Start Date" := BETFNProcessChainLine."Start Date";
                        ProcessChainLn.Status := BETFNProcessChainLine.Status;
                        ProcessChainLn."Task Code" := BETFNProcessChainLine."Task Code";
                        ProcessChainLn."Task Description" := BETFNProcessChainLine.Description;
                        ProcessChainLn."Task Description 2" := BETFNProcessChainLine."Description 2";
                        ProcessChainLn."Target Type" := Database::"Purchase Header";
                        ProcessChainLn."Target Subtype" := ProcessChainLn."Target Subtype"::"1";
                        ProcessChainLn."Target No." := BETFNProcessChainLine."Document No.";
                        ProcessChainLn."BET FN Size Run Selection" := BETFNProcessChainLine."Size Run";
                        ProcessChainLn."BET FN Size Selection" := BETFNProcessChainLine.Size;
                        if (ProcessChainLn."BET FN Sample Type" <> '') or (ProcessChainLn.Receiver <> '') then
                            ProcessChainLn."Receiver Type" := ProcessChainLn."Receiver Type"::"Vendor Purchase Order";
                        ProcessChainLn.Insert();
                    until BETFNProcessChainLine.Next() = 0;

                //  Model Procedure Lines
                BETFNModelProcedureLine.Reset();
                BETFNModelProcedureLine.SetRange("Process Chain No.", BETFNProcessChainHeader."No.");
                if BETFNModelProcedureLine.FindSet(false) then
                    repeat
                        ProcessChainLn.Init();
                        ProcessChainLn."Document No." := BETFNModelProcedureLine."Process Chain No.";
                        NextLineNo += 10000;
                        ProcessChainLn."Line No." := NextLineNo;
                        ProcessChainLn."BET FN Sample Type" := BETFNModelProcedureLine."Sample Type";
                        ProcessChainLn.Quantity := BETFNModelProcedureLine.Quantity;
                        ProcessChainLn."Confirmed Date" := BETFNModelProcedureLine."Confirmed Date";
                        ProcessChainLn."Due Date" := BETFNModelProcedureLine."Due Date";
                        ProcessChainLn.Duration := BETFNModelProcedureLine.Duration;
                        ProcessChainLn."Item No." := BETFNModelProcedureLine."Item No.";
                        ProcessChainLn."Manual Due Date" := BETFNModelProcedureLine."Manual Due Date";
                        ProcessChainLn."Manual Start Date" := BETFNModelProcedureLine."Manual Start Date";
                        ProcessChainLn."Next Task Code" := BETFNModelProcedureLine."Dependency";
                        ProcessChainLn.Receiver := BETFNModelProcedureLine.Receiver;
                        ProcessChainLn.Responsibility := BETFNModelProcedureLine.Responsibility;
                        ProcessChainLn."Start Date" := BETFNModelProcedureLine."Start Date";
                        ProcessChainLn.Status := BETFNModelProcedureLine.Status;
                        ProcessChainLn."Task Code" := BETFNModelProcedureLine."Task Code";
                        ProcessChainLn."Task Description" := BETFNModelProcedureLine.Description;
                        ProcessChainLn."Task Description 2" := BETFNModelProcedureLine."Description 2";
                        ProcessChainLn."Target Type" := Database::"Purchase Header";
                        ProcessChainLn."Target Subtype" := ProcessChainLn."Target Subtype"::"1";
                        ProcessChainLn."Target No." := BETFNModelProcedureLine."Document No.";
                        ProcessChainLn."BET FN Size Run Selection" := BETFNModelProcedureLine."Size Run";
                        ProcessChainLn."BET FN Size Selection" := BETFNModelProcedureLine.Size;
                        if (ProcessChainLn."BET FN Sample Type" <> '') or (ProcessChainLn.Receiver <> '') then
                            ProcessChainLn."Receiver Type" := ProcessChainLn."Receiver Type"::"Vendor Purchase Order";
                        ProcessChainLn.Insert();
                    until BETFNModelProcedureLine.Next() = 0;
            until BETFNProcessChainHeader.Next() = 0;
    end;

    // Register the new upgrade tag for new companies when they are created.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure UpgradeTag_OnGetPerCompanyUpgradeTags(var PerCompanyUpgradeTags: List of [Code[250]])
    begin
        PerCompanyUpgradeTags.Add(GetMoveProcessChainSetupUpgradeTag());
        PerCompanyUpgradeTags.Add(GetMoveProcessChainTasksUpgradeTag());
        PerCompanyUpgradeTags.Add(GetMoveProcessChainTemplatesUpgradeTag());
        PerCompanyUpgradeTags.Add(GetMoveProcessChainDocumentsUpgradeTag());
    end;
}