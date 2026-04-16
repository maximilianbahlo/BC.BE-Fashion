
namespace BeTerna.PDM.ProcessChain.Document;

using BeTerna.PDM.ProcessChain.TargetDocument;
using BeTerna.PDM.ProcessChain.Task;
using BeTerna.PDM.ProcessChain.Template;
using Microsoft.CRM.Team;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Customer;

/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
table 5079448 "Process Chain Ln"
{
    Caption = 'Process Chain Line';
    DrillDownPageId = "Process Chain Ln List";
    LookupPageId = "Process Chain Ln List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata Customer = r,
        tabledata Vendor = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Process Chain Hdr";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(3; "Process Chain Tmpl Code"; Code[10])
        {
            Caption = 'Process Chain Template Code';
            TableRelation = "Process Chain Templ Hdr";
            ToolTip = 'Specifies the Process Chain Tmpl Code.';
            trigger OnValidate()
            begin
                "Task Code" := '';
            end;
        }

        field(4; "Task Code"; Code[10])
        {
            Caption = 'Task Code';
            TableRelation = "Process Chain Task";
            ToolTip = 'Specifies the Task Code.';
            trigger OnValidate()
            var
            begin
                TestField("Process Chain Tmpl Code");
            end;
        }
        field(5; "Task Description"; Text[80])
        {
            Caption = 'Task Description';
            ToolTip = 'Specifies the Task Description.';
        }
        field(6; "Task Description 2"; Text[80])
        {
            Caption = 'Task Description 2';
            ToolTip = 'Specifies the Task Description 2.';
        }
        field(9; Sequence; Decimal)
        {
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
        field(10; Responsibility; Code[20])
        {
            Caption = 'Responsibility';
            TableRelation = "Salesperson/Purchaser" where("BET FN Process Chain Person" = const(true));
            ToolTip = 'Specifies the Responsibility.';
            trigger OnValidate()
            var
                ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
            begin
                ProcessChainLnMgt.ProcessChainLnkOnValidateResponsibility(Rec);
            end;
        }
        field(11; Team; Code[10])
        {
            Caption = 'Responsibility Team';
            TableRelation = if ("Responsibility" = filter(= '')) Team.Code where("BET FN Process Chain Team" = const(true))
            else
            if ("Responsibility" = filter(<> '')) "Team Salesperson"."Team Code" where("Salesperson Code" = field(Responsibility), "BET FN Process Chain Team" = const(true));
            ToolTip = 'Specifies the Responsibility Team.';
            Editable = false;
        }
        field(12; "Duration"; DateFormula)
        {
            Caption = 'Duration';
            ToolTip = 'Specifies the Duration.';
        }
        field(13; "Update Due Date Direction"; Enum "Update Due Date Direct")
        {
            Caption = 'Update Due Date Direction';
            ToolTip = 'Specifies how to update the Due Date by Confirmed Date.';
        }
        field(49; "Receiver Type"; Enum "Proc Chain Handle Trg Doc")
        {
            Caption = 'Receiver Type';
            ToolTip = 'Specifies the typ of Receiver.';
            trigger OnValidate()
            begin
                Receiver := '';
            end;
        }

        field(30; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(50; "Next Task Code"; Code[30])
        {
            Caption = 'Next Task Code';
            TableRelation = "Process Chain Task";
            ToolTip = 'Specifies the next Task Code.';
            ValidateTableRelation = false;
            Editable = false;
        }
        field(51; "Previous Task Code"; Code[30])
        {
            Caption = 'Previous Task Code';
            TableRelation = "Process Chain Task";
            ToolTip = 'Specifies the Previous Task Code.';
            ValidateTableRelation = false;
            Editable = false;
        }
        field(52; "Sequence No. (Forward)"; Integer)
        {
            Caption = 'Sequence No. (Forward)';
            ToolTip = 'Specifies the Sequence No. (Forward).';
            Editable = false;
        }
        field(53; "Sequence No. (Backward)"; Integer)
        {
            Caption = 'Sequence No. (Backward)';
            ToolTip = 'Specifies the Sequence No. (Backward).';
            Editable = false;
        }
        field(54; "Sequence No. (Actual)"; Integer)
        {
            Caption = 'Sequence No. (Actual)';
            ToolTip = 'Specifies the Sequence No. (Actual).';
            Editable = false;
        }

        field(55; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Finished,Canceled';
            OptionMembers = Open,Finished,Canceled;
            ToolTip = 'Specifies the Status.';
            trigger OnValidate()
            var
                ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
            begin
                ProcessChainLnMgt.ProcessChainStatusChanged(Rec, CurrFieldNo, CurrFieldNo = FieldNo("Status"));
            end;
        }
        field(100; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date.';
            trigger OnValidate()
            var
                ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
            begin
                ProcessChainLnMgt.CalcDatesForProcessChainLine(Rec, CurrFieldNo, FieldNo("Start Date"), CurrFieldNo = FieldNo("Start Date"));
            end;
        }
        field(101; "Due Date"; Date)
        {
            Caption = 'Due Date';
            ToolTip = 'Specifies the Due Date.';
            trigger OnValidate()
            var
                ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
            begin
                ProcessChainLnMgt.CalcDatesForProcessChainLine(Rec, CurrFieldNo, FieldNo("Due Date"), CurrFieldNo = FieldNo("Due Date"));
            end;
        }
        field(102; "Confirmed Date"; Date)
        {
            Caption = 'Confirmed Date';
            ToolTip = 'Specifies the Confirmed Date.';
            trigger OnValidate()
            var
                ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
            begin
                ProcessChainLnMgt.CalcDatesForProcessChainLine(Rec, CurrFieldNo, FieldNo("Confirmed Date"), CurrFieldNo = FieldNo("Confirmed Date"));
            end;
        }

        field(111; "Manual Start Date"; Boolean)
        {
            Caption = 'Manual Start Date';
            ToolTip = 'Specifies if Start Date was set manually.';
            Editable = false;

        }
        field(112; "Manual Due Date"; Boolean)
        {
            Caption = 'Manual Due Date';
            ToolTip = 'Specifies if Due Date was set manually.';
            Editable = false;

        }
        field(200; "Target Type"; Integer)
        {
            Caption = 'Target Type';
            Editable = false;
            ToolTip = 'Specifies the Target Type.';
        }
        field(201; "Target Subtype"; Option)
        {
            Caption = 'Target Subtype';
            Editable = false;
            ToolTip = 'Specifies the Target Subtype.';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(202; "Target No."; Code[20])
        {
            Caption = 'Target No.';
            Editable = false;
            ToolTip = 'Specifies the Target No.';
        }
        field(210; Receiver; Code[20])
        {
            Caption = 'Receiver';
            TableRelation = if ("Receiver Type" = const("Vendor Purchase Order")) Vendor
            else if ("Receiver Type" = const("Customer Sales Order")) Customer;
            ToolTip = 'Specifies the Receiver.';
            trigger OnValidate()
            var
                Customer: Record Customer;
                Vendor: Record Vendor;
            begin
                case "Receiver Type" of
                    "Receiver Type"::" ":
                        "Receiver Name" := '';
                    "Receiver Type"::"Vendor Purchase Order":
                        if Vendor.Get(Receiver) then
                            "Receiver Name" := Vendor.Name;
                    "Receiver Type"::"Customer Sales Order":
                        if Customer.Get(Receiver) then
                            "Receiver Name" := Customer.Name;
                end;
            end;
        }
        field(211; "Receiver Name"; Text[100])
        {
            Caption = 'Receiver Name';
            Editable = false;
            ToolTip = 'Specifies the Receiver Name.';
        }
        field(220; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No for Creation Target Document.';
            trigger OnValidate()
            begin
                "Variant Code" := '';
            end;
        }
        field(221; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code for Creation Target Document.';
        }

        field(225; "Quantity Type"; Enum "Process Chain Qty Type")
        {
            Caption = 'Quantity Type';
            ToolTip = 'Specifies the Quantity Type for Creation Target Document.';
            trigger OnValidate()
            var
                ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";

            begin
                ProcessChainLnMgt.OnValidateQuantityType(Rec);
            end;
        }
        field(226; Quantity; Decimal)
        {
            Caption = 'Quantity per SKU';
            ToolTip = 'Specifies the Quantity per SKU for Creation Target Document.';
            BlankZero = true;
            DecimalPlaces = 0 : 5;
        }
        field(300; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Process Chain Hdr"."Description" where("No." = field("Document No.")));

        }

        field(301; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the Source Subtype.';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
            FieldClass = FlowField;
            CalcFormula = lookup("Process Chain Hdr"."Source Subtype" where("No." = field("Document No.")));
        }
        field(302; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Process Chain Hdr"."Source No." where("No." = field("Document No.")));

        }
        field(303; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
            ToolTip = 'Specifies the Source Line No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Process Chain Hdr"."Source Line No." where("No." = field("Document No.")));
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Process Chain Tmpl Code", "Line No.")
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "Document No.", "Sequence No. (Actual)")
        {
            MaintainSiftIndex = false;
        }
        key(Key4; Responsibility, Status, "Due Date")
        {
            MaintainSiftIndex = false;
        }
        key(Key5; "Due Date", Status, Responsibility)
        {
            MaintainSiftIndex = false;
        }
        key(Key6; "Document No.", "Sequence")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    var

    trigger OnInsert()
    var
        ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
    begin
        ProcessChainLnMgt.OnInsertRecord(Rec);
    end;
}

