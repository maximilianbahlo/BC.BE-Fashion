/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
table 5138688 "BET FN Process Chain Header"
{
    // Fashion ProcessChain
    // 
    // BEDAV USC 14.10.14 Fehler in "Procedure Template Shipment"-OnValidate korrigiert
    // BEDAV bf SF 04.05.15 Anp. zum 14.10.14 "Procedure Template PDM"

    Caption = 'Process Chain Header';
    DrillDownPageID = "BET FN Process Chain List";
    LookupPageID = "BET FN Process Chain List";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                FashionSetup_GT.Get();
                FashionSetup_GT.TestField("Process Chain Nos.");
                if "No." <> xRec."No." then begin
                    NoSeriesMgt_GC.TestManual(FashionSetup_GT."Process Chain Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
        }
        field(4; "Procedure Template PDM"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Template PDM';
            TableRelation = "BET FN Model Procedure Tmplt" WHERE("Process Chain Type" = CONST(PDM));

            trigger OnValidate()
            var
                ModelProcLine_LT: Record "BET FN Model Procedure Line";
                ModelProcTemplLine_LT: Record "BET FN Model Proc Tmplt Ln";
                ModelProcTempl_LT: Record "BET FN Model Procedure Tmplt";
                ModelProcTask_LT: Record "BET FN Model Procedure Tasks";
            begin
                if "Procedure Template PDM" <> xRec."Procedure Template PDM" then begin
                    ModelProcLine_LT.Reset();
                    ModelProcLine_LT.SetRange("Process Chain No.", "No.");
                    ModelProcLine_LT.SetRange("Model Procedur Template Code", xRec."Procedure Template PDM");
                    ModelProcLine_LT.SetRange("Item No.", "Item No.");
                    ModelProcLine_LT.DeleteAll();

                    ModelProcTemplLine_LT.Reset();
                    ModelProcTemplLine_LT.SetRange(Code, "Procedure Template PDM");
                    if ModelProcTemplLine_LT.FindSet() then
                        repeat
                            ModelProcLine_LT.Init();
                            ModelProcLine_LT."Process Chain No." := "No.";
                            ModelProcLine_LT."Item No." := "Item No.";
                            ModelProcLine_LT."Line No." := ModelProcTemplLine_LT."Line No.";

                            ModelProcLine_LT."Model Procedur Template Code" := "Procedure Template PDM";
                            ModelProcLine_LT.Validate("Task Code", ModelProcTemplLine_LT."Task Code");
                            ModelProcLine_LT.Responsibility := ModelProcTemplLine_LT.Responsibility;

                            ModelProcTempl_LT.Get(ModelProcTemplLine_LT.Code);
                            ModelProcTask_LT.Get(ModelProcTemplLine_LT."Task Code");

                            ModelProcLine_LT.Validate(ModelProcLine_LT."Table ID", ModelProcTask_LT."Table ID");
                            ModelProcLine_LT.Validate(ModelProcLine_LT."Field ID", ModelProcTask_LT."Field ID");

                            ModelProcLine_LT.Duration := ModelProcTemplLine_LT.Duration;
                            ModelProcLine_LT.Dependency := ModelProcTemplLine_LT.Dependency;
                            ModelProcLine_LT."Sample Type" := ModelProcTemplLine_LT."Sample Type";
                            if "Assigned Order No." <> '' then begin
                                ModelProcLine_LT."Document Type" := ModelProcLine_LT."Document Type"::Order;
                                ModelProcLine_LT."Document No." := "Assigned Order No.";
                            end;
                            //BEDAV bf SF 04.05.15...
                            ModelProcLine_LT."Calculation Condition" := ModelProcTemplLine_LT."Calculation Condition";
                            ModelProcLine_LT."Affects Ending Date" := ModelProcTemplLine_LT."Affects Ending Date";
                            //...BEDAV bf SF 04.05.15
                            //STATT:
                            //ModelProcLine_LT."Calculation Condition" := ModelProcTask_LT."Calculation Condition";
                            //ModelProcLine_LT."Affects Ending Date" := ModelProcTask_LT."Affects Ending Date";
                            ModelProcLine_LT."Active Version" := "Active Version";

                            ModelProcLine_LT."Linked To var. Order Status" := ModelProcTemplLine_LT."Linked To var. Order Status";
                            ModelProcLine_LT."Variable Shipping Time" := ModelProcTask_LT."Variable Shipping Time";
                            ModelProcLine_LT."Inbound Update Only" := ModelProcTask_LT."Inbound Update Only";

                            ModelProcLine_LT.Insert();

                            CheckTaskToCancel(ModelProcLine_LT);
                        until ModelProcTemplLine_LT.Next() = 0;
                end;
            end;
        }
        field(5; "Procedure Template Shipment"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Procedure Template Shipment';
            TableRelation = "BET FN Model Procedure Tmplt" WHERE("Process Chain Type" = CONST(Shipment));

            trigger OnValidate()
            var
                ModelProcLine_LT: Record "BET FN Model Procedure Line";
                ModelProcTemplLine_LT: Record "BET FN Model Proc Tmplt Ln";
                ModelProcTempl_LT: Record "BET FN Model Procedure Tmplt";
                ModelProcTask_LT: Record "BET FN Model Procedure Tasks";
                LastLinePDM_L: Integer;
                UpdateSCMLinesQst: Label 'Update Supply Chain Lines for Shipment?';
                CancelledByUserErr: Label 'Canceled by User.';
            begin
                if "Procedure Template Shipment" <> xRec."Procedure Template Shipment" then begin
                    if xRec."Procedure Template Shipment" <> '' then begin
                        ModelProcLine_LT.Reset();
                        ModelProcLine_LT.SetRange("Process Chain No.", "No.");
                        ModelProcLine_LT.SetRange("Item No.", "Item No.");
                        ModelProcLine_LT.SetRange("Model Procedur Template Code", xRec."Procedure Template Shipment");
                        if not ModelProcLine_LT.IsEmpty() then
                            if CurrFieldNo = FieldNo("Procedure Template Shipment") then begin
                                if Confirm(UpdateSCMLinesQst, false) then
                                    ModelProcLine_LT.DeleteAll()
                                else
                                    Error(CancelledByUserErr);
                            end else
                                ModelProcLine_LT.DeleteAll();
                    end;

                    ModelProcLine_LT.Reset();
                    ModelProcLine_LT.SetRange(ModelProcLine_LT."Process Chain No.", "No.");
                    ModelProcLine_LT.SetRange(ModelProcLine_LT."Item No.", "Item No.");
                    if ModelProcLine_LT.FindLast() then
                        LastLinePDM_L := ModelProcLine_LT."Line No." + 10000;

                    ModelProcTemplLine_LT.Reset();
                    ModelProcTemplLine_LT.SetRange(Code, "Procedure Template Shipment");
                    if ModelProcTemplLine_LT.FindSet() then
                        repeat
                            ModelProcLine_LT.Init();
                            ModelProcLine_LT."Item No." := "Item No.";
                            ModelProcLine_LT."Process Chain No." := "No.";
                            ModelProcLine_LT."Line No." := ModelProcTemplLine_LT."Line No." + LastLinePDM_L;
                            ModelProcLine_LT.Validate("Task Code", ModelProcTemplLine_LT."Task Code");
                            ModelProcLine_LT.Responsibility := ModelProcTemplLine_LT.Responsibility;
                            ModelProcTempl_LT.Get(ModelProcTemplLine_LT.Code);
                            ModelProcTask_LT.Get(ModelProcTemplLine_LT."Task Code");
                            ModelProcLine_LT.Validate(ModelProcLine_LT."Table ID", ModelProcTask_LT."Table ID");
                            ModelProcLine_LT.Validate(ModelProcLine_LT."Field ID", ModelProcTask_LT."Field ID");
                            ModelProcLine_LT.Duration := ModelProcTemplLine_LT.Duration;
                            ModelProcLine_LT.Dependency := ModelProcTemplLine_LT.Dependency;
                            ModelProcLine_LT."Model Procedur Template Code" := ModelProcTempl_LT.Code;
                            if "Assigned Order No." <> '' then begin
                                ModelProcLine_LT."Document Type" := ModelProcLine_LT."Document Type"::Order;
                                ModelProcLine_LT."Document No." := "Assigned Order No.";
                            end;
                            ModelProcLine_LT."Calculation Condition" := ModelProcTemplLine_LT."Calculation Condition";  // BEDAV USC 14.10.14 statt: ModelProcTask_LT."Calculation Condition";
                            ModelProcLine_LT."Affects Ending Date" := ModelProcTemplLine_LT."Affects Ending Date";  // BEDAV USC 14.10.14 statt: ModelProcTask_LT."Affects Ending Date";
                            ModelProcLine_LT."Active Version" := "Active Version";
                            ModelProcLine_LT."Linked To var. Order Status" := ModelProcTemplLine_LT."Linked To var. Order Status";
                            ModelProcLine_LT."Variable Shipping Time" := ModelProcTask_LT."Variable Shipping Time";
                            ModelProcLine_LT."Inbound Update Only" := ModelProcTask_LT."Inbound Update Only";
                            ModelProcLine_LT.Insert();

                            CheckTaskToCancel(ModelProcLine_LT);
                        until ModelProcTemplLine_LT.Next() = 0;
                end;
            end;
        }
        field(6; "Assigned Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));

            trigger OnValidate()
            var
                PurchLine_LT: Record "Purchase Line";
                ProcLine_LT: Record "BET FN Model Procedure Line";
                ItemNoNotIncludedErr: Label 'Item No. %1 is not included in Purchase Order %2.', Comment = '%1, %2';
            begin
                if ("Assigned Order No." <> '') and (CurrFieldNo = FieldNo("Assigned Order No.")) then begin
                    PurchLine_LT.Reset();
                    PurchLine_LT.SetCurrentKey("Document No.");
                    PurchLine_LT.SetRange("Document No.", "Assigned Order No.");
                    PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
                    PurchLine_LT.SetRange("No.", "Item No.");
                    PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                    if PurchLine_LT.IsEmpty() then
                        Error(ItemNoNotIncludedErr, "Item No.", "Assigned Order No.");
                end;

                ProcLine_LT.Reset();
                ProcLine_LT.SetRange(ProcLine_LT."Item No.", "Item No.");
                ProcLine_LT.SetRange(ProcLine_LT."Process Chain No.", "No.");
                if ProcLine_LT.FindSet(true, false) then begin
                    ProcLine_LT.ModifyAll("Document Type", ProcLine_LT."Document Type"::Order);
                    ProcLine_LT.ModifyAll("Document No.", "Assigned Order No.");
                end;
            end;
        }
        field(7; "Active Version"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active Version';

            trigger OnValidate()
            var
                ModelProcedureLine_LT: Record "BET FN Model Procedure Line";
            begin
                ModelProcedureLine_LT.Reset();
                ModelProcedureLine_LT.SetRange("Item No.", "Item No.");
                ModelProcedureLine_LT.SetRange("Process Chain No.", "No.");
                ModelProcedureLine_LT.ModifyAll("Active Version", "Active Version");
            end;
        }
        field(8; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
        }
        field(9; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(10; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(11; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by User';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Assigned Order No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ModelProcedureLine_LT: Record "BET FN Model Procedure Line";
    begin
        ModelProcedureLine_LT.Reset();
        ModelProcedureLine_LT.SetRange("Process Chain No.", "No.");
        if not ModelProcedureLine_LT.IsEmpty() then
            ModelProcedureLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            FashionSetup_GT.TestField("Process Chain Nos.");
            NoSeriesMgt_GC.InitSeries(FashionSetup_GT."Process Chain Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Creation Date" := WorkDate();
        "Created by User" := UserId();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renamig is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;

    [Scope('OnPrem')]
    procedure AssistEdit(): Boolean
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Process Chain Nos.");
        if NoSeriesMgt_GC.SelectSeries(FashionSetup_GT."Process Chain Nos.", xRec."No. Series", "No. Series")
        then begin
            NoSeriesMgt_GC.SetSeries("No.");
            exit(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure AssignPurchOrder(OrderNo_P: Code[20])
    var
        PurchHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        ProcessChain_LT: Record "BET FN Process Chain Header";
        ItemNo_L: Code[20];
        NoSupplyChainFoundErr: Label 'No Supply Chain is found for Item %1 and Purchase Order %2.\\Do you want to create a Supply Chain?', Comment = '%1, %2';
    begin
        if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, OrderNo_P) then begin
            ProcessChain_LT.Reset();
            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
            PurchaseLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
            PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
            if not PurchaseLine_LT.FindFirst() then
                exit;
            ProcessChain_LT.SetRange("Item No.", PurchaseLine_LT."No.");
            ItemNo_L := PurchaseLine_LT."No.";
            ProcessChain_LT.SetRange("Assigned Order No.", PurchHeader_LT."No.");
            if ProcessChain_LT.IsEmpty() then
                if ItemNo_L <> '' then begin
                    ProcessChain_LT.SetRange("Assigned Order No.", '');
                    if ProcessChain_LT.FindSet(true, false) then begin
                        if (ProcessChain_LT.Next() <> 0) then begin
                            Commit();
                            if Page.RunModal(0, ProcessChain_LT) = Action::LookupOK then begin
                                ProcessChain_LT.Validate("Assigned Order No.", OrderNo_P);
                                ProcessChain_LT.Modify();
                            end;
                        end else begin
                            ProcessChain_LT.Validate("Assigned Order No.", OrderNo_P);
                            ProcessChain_LT.Modify();
                        end;
                        ProcessChain_LT.SetRange("Assigned Order No.", PurchHeader_LT."No.");
                    end else begin
                        if not Confirm(StrSubstNo(NoSupplyChainFoundErr, ItemNo_L, OrderNo_P), false) then
                            exit;

                        ProcessChain_LT.Reset();
                        ProcessChain_LT.Init();
                        ProcessChain_LT."No." := '';
                        ProcessChain_LT."Item No." := ItemNo_L;
                        ProcessChain_LT."Assigned Order No." := PurchHeader_LT."No.";
                        ProcessChain_LT.Insert(true);
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure DetachPurchOrder()
    begin
        Validate("Assigned Order No.", '');
        Modify();
    end;

    [Scope('OnPrem')]
    procedure CheckTaskToCancel(ModelProcLine_PT: Record "BET FN Model Procedure Line")
    var
        PurchHeader_LT: Record "Purchase Header";
        Vendor_LT: Record Vendor;
        RecRef_LRR: RecordRef;
    begin
        // Bei Aufgaben, die i.d.R. von außen erledigt werden
        if not ModelProcLine_PT."Inbound Update Only" then
            exit;

        if (ModelProcLine_PT."Table ID" <> 0) and
           (ModelProcLine_PT."Field ID" <> 0)
        then begin
            case ModelProcLine_PT."Table ID" of
                Database::"Purchase Header":
                    begin
                        if ModelProcLine_PT."Field ID" in [PurchHeader_LT.FieldNo("Order Date"),
                                                          PurchHeader_LT.FieldNo("Expected Receipt Date"),
                                                          PurchHeader_LT.FieldNo("BET FN Shipping Date ETD"),
                                                          PurchHeader_LT.FieldNo("BET FN Shipment Date Ex Work")]
                        then
                            exit;

                        PurchHeader_LT.Reset();
                        PurchHeader_LT.SetRange("Document Type", ModelProcLine_PT."Document Type");
                        PurchHeader_LT.SetRange("No.", ModelProcLine_PT."Document No.");
                        if not PurchHeader_LT.FindFirst() then
                            exit;

                        RecRef_LRR.GetTable(PurchHeader_LT);
                    end;
                Database::Vendor:
                    begin
                        PurchHeader_LT.Reset();
                        PurchHeader_LT.SetRange("Document Type", ModelProcLine_PT."Document Type");
                        PurchHeader_LT.SetRange("No.", ModelProcLine_PT."Document No.");
                        if not PurchHeader_LT.FindFirst() then
                            exit;

                        Vendor_LT.Get(PurchHeader_LT."Buy-from Vendor No.");
                        RecRef_LRR.GetTable(Vendor_LT);
                    end;
            end;

            if (Format(RecRef_LRR.Field(ModelProcLine_PT."Field ID")) <> '') and
               (Format(RecRef_LRR.Field(ModelProcLine_PT."Field ID")) <> 'FALSE')
            then begin
                ModelProcLine_PT.Status := ModelProcLine_PT.Status::Canceled;
                ModelProcLine_PT.Modify();
            end;
        end;
    end;
}

