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
    DrillDownPageId = "BET FN Process Chain List";
    LookupPageId = "BET FN Process Chain List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                FashionSetup_GT.Get();
                FashionSetup_GT.TestField("Process Chain Nos.");
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(FashionSetup_GT."Process Chain Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
        }
        field(4; "Procedure Template PDM"; Code[10])
        {
            Caption = 'Procedure Template PDM';
            TableRelation = "BET FN Model Procedure Tmplt" where("Process Chain Type" = const(PDM));
            ToolTip = 'Specifies the Procedure Template PDM.';
            trigger OnValidate()
            var
                ModelProcLine_LT: Record "BET FN Model Procedure Line";
                ModelProcTask_LT: Record "BET FN Model Procedure Tasks";
                ModelProcTempl_LT: Record "BET FN Model Procedure Tmplt";
                ModelProcTemplLine_LT: Record "BET FN Model Proc Tmplt Ln";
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
            Caption = 'Procedure Template Shipment';
            TableRelation = "BET FN Model Procedure Tmplt" where("Process Chain Type" = const(Shipment));
            ToolTip = 'Specifies the Procedure Template Shipment.';
            trigger OnValidate()
            var
                ModelProcLine_LT: Record "BET FN Model Procedure Line";
                ModelProcTask_LT: Record "BET FN Model Procedure Tasks";
                ModelProcTempl_LT: Record "BET FN Model Procedure Tmplt";
                ModelProcTemplLine_LT: Record "BET FN Model Proc Tmplt Ln";
                ConfirmManagement: Codeunit "Confirm Management";
                LastLinePDM_L: Integer;
                CancelledByUserErr: Label 'Canceled by User.';
                UpdateSCMLinesQst: Label 'Update Supply Chain Lines for Shipment?';
            begin
                if "Procedure Template Shipment" <> xRec."Procedure Template Shipment" then begin
                    if xRec."Procedure Template Shipment" <> '' then begin
                        ModelProcLine_LT.Reset();
                        ModelProcLine_LT.SetRange("Process Chain No.", "No.");
                        ModelProcLine_LT.SetRange("Item No.", "Item No.");
                        ModelProcLine_LT.SetRange("Model Procedur Template Code", xRec."Procedure Template Shipment");
                        if not ModelProcLine_LT.IsEmpty() then
                            if CurrFieldNo = FieldNo("Procedure Template Shipment") then begin
                                if ConfirmManagement.GetResponse(UpdateSCMLinesQst, false) then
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
            Caption = 'Assigned Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Assigned Order No.';
            trigger OnValidate()
            var
                ProcLine_LT: Record "BET FN Model Procedure Line";
                PurchLine_LT: Record "Purchase Line";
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
                if ProcLine_LT.FindSet(true) then begin
                    ProcLine_LT.ModifyAll("Document Type", ProcLine_LT."Document Type"::Order);
                    ProcLine_LT.ModifyAll("Document No.", "Assigned Order No.");
                end;
            end;
        }
        field(7; "Active Version"; Boolean)
        {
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
            Caption = 'Vendor No.';
        }
        field(9; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(10; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(11; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating user.';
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Assigned Order No.")
        {
            MaintainSiftIndex = false;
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
            if NoSeries.AreRelated(FashionSetup_GT."Process Chain Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Process Chain Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renamig is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(): Boolean
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Process Chain Nos.");
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT."Process Chain Nos.", xRec."No. Series", "No. Series")
        then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;

    procedure AssignPurchOrder(OrderNo_P: Code[20])
    var
        ProcessChain_LT: Record "BET FN Process Chain Header";
        PurchHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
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
                    if ProcessChain_LT.FindSet(true) then begin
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
                        if not ConfirmManagement.GetResponse(StrSubstNo(NoSupplyChainFoundErr, ItemNo_L, OrderNo_P), false) then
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

    procedure DetachPurchOrder()
    begin
        Validate("Assigned Order No.", '');
        Modify();
    end;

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

