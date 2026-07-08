namespace BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Setup;
using Microsoft.Foundation.Calendar;
using Microsoft.Foundation.Company;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;

/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
table 5079447 "Process Chain Hdr"
{
    Caption = 'Process Chain Header ';
    DrillDownPageId = "Process Chain Hdr List";
    LookupPageId = "Process Chain Hdr List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "Company Information" = r,
        tabledata "Process Chain Ln" = rd,
        tabledata "Process Chain Setup" = r;

    fields
    {
#pragma warning disable AC0002
        field(1; "No."; Code[20])
#pragma warning restore AC0002
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            var
                ProcessChainSetup: Record "Process Chain Setup";
                NoSeries: Codeunit "No. Series";

            begin
                ProcessChainSetup.Get();
                ProcessChainSetup.TestField("Process Chain Document Nos");
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(ProcessChainSetup."Process Chain Document Nos");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(10; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            ToolTip = 'Specifies the No. Series.';
        }
        field(30; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(31; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the Source Subtype.';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";

        }
        field(32; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        field(33; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
            ToolTip = 'Specifies the Source Line No.';
        }
        field(34; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
            ToolTip = 'Specifies the Item No.';
            TableRelation = Item;
        }
        field(50; "Date Calculation Direction"; Option)
        {
            OptionMembers = "Forward","Backward";
            OptionCaption = 'Forward,Backward';
            Caption = 'Date Calculation Direction';
            ToolTip = 'Specifies the Date Calculation Direction.';
            trigger OnValidate()
            var
                ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
            begin
                ProcessChainDateMgt.ResetAllDatesForProcessChain(Rec, true);
            end;

        }
        field(51; "Task Sequence"; Option)
        {
            OptionMembers = "Serial","Parallel";
            OptionCaption = 'Serial,Parallel';
            InitValue = "Parallel";
            Caption = 'Task Sequence';
            ToolTip = 'Specifies the Task Sequence.';
            trigger OnValidate()
            var
                ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
            begin
                ProcessChainDateMgt.ResetAllDatesForProcessChain(Rec, true);
            end;

        }
        field(52; "Start/End Date for Calculation"; Date)
        {
            Caption = 'Start / End Date Calculation';
            ToolTip = 'Specifies the Start / End Date for the Date Calculation of lines.';
            trigger OnValidate()
            var
                ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
            begin
                ProcessChainDateMgt.ResetAllDatesForProcessChain(Rec, true);
            end;

        }
        field(53; "Base Calendar Code"; Code[10])
        {
            Caption = 'Base Calendar Code';
            ToolTip = 'Specifies the used Base Calender for the Date Calculation of lines.';
            TableRelation = "Base Calendar";
            trigger OnValidate()
            var
                ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
            begin
                ProcessChainDateMgt.ResetAllDatesForProcessChain(Rec, true);
            end;
        }
        field(100; "Item Season"; Code[10])
        {
            Caption = 'Item Season';
            ToolTip = 'Specifies the Item Season.';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."BET FN Season" where("No." = field("Source No.")));
            Editable = false;
        }
        field(101; "Item Collection"; Code[20])
        {
            Caption = 'Item Collection';
            ToolTip = 'Specifies the Item Collection.';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."BET FN Collection" where("No." = field("Source No.")));
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Source No.", "Source Subtype", "Source Line No.", "Source Type")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ProcessChainLn: Record "Process Chain Ln";
    begin
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", "No.");
        if not ProcessChainLn.IsEmpty() then
            ProcessChainLn.DeleteAll();
    end;

    trigger OnInsert()
    var
        ProcessChainSetup: Record "Process Chain Setup";
        CompanyInformation: Record "Company Information";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin

            ProcessChainSetup.Get();
            ProcessChainSetup.TestField("Process Chain Document Nos");
            if NoSeries.AreRelated(ProcessChainSetup."Process Chain Document Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := ProcessChainSetup."Process Chain Document Nos";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
            if CompanyInformation.Get() then
                "Base Calendar Code" := CompanyInformation."Base Calendar Code";
        end;
    end;

    procedure AssistEdit(): Boolean
    var
        ProcessChainSetup: Record "Process Chain Setup";
        NoSeries: Codeunit "No. Series";

    begin
        ProcessChainSetup.Get();
        ProcessChainSetup.TestField("Process Chain Document Nos");
        if NoSeries.LookupRelatedNoSeries(ProcessChainSetup."Process Chain Document Nos", xRec."No. Series", "No. Series")
        then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;

}

