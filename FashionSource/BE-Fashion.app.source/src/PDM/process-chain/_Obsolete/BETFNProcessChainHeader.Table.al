/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
table 5138688 "BET FN Process Chain Header"
{
    Caption = 'Process Chain Header';
    DrillDownPageId = "BET FN Process Chain List";
    LookupPageId = "BET FN Process Chain List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Model Proc Tmplt Ln" = r,
                      tabledata "BET FN Model Procedure Line" = rmid,
                      tabledata "BET FN Model Procedure Tasks" = r,
                      tabledata "BET FN Process Chain Header" = rmi,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Vendor" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#37157 Removed to  Process Chain';
    ObsoleteTag = '26.0';

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                FashionSetup.Get();
                FashionSetup.TestField("Process Chain Nos.");
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(FashionSetup."Process Chain Nos.");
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
                BETFNModelProcedureLine: Record "BET FN Model Procedure Line";
                BETFNModelProcTmpltLn: Record "BET FN Model Proc Tmplt Ln";
                NextLineNo: Integer;
            begin
                if "Procedure Template PDM" <> xRec."Procedure Template PDM" then begin
                    BETFNModelProcedureLine.Reset();
                    BETFNModelProcedureLine.SetRange("Process Chain No.", "No.");
                    BETFNModelProcedureLine.SetRange("Model Procedur Template Code", xRec."Procedure Template PDM");
                    BETFNModelProcedureLine.SetRange("Item No.", "Item No.");
                    BETFNModelProcedureLine.DeleteAll();

                    BETFNModelProcTmpltLn.Reset();
                    BETFNModelProcTmpltLn.SetRange(Code, "Procedure Template PDM");
                    if BETFNModelProcTmpltLn.FindSet() then begin
                        this.GetNextLineNo("No.", "Item No.", NextLineNo);
                        repeat
                            this.InsertModelProcedureLineFromTemplate(Rec, BETFNModelProcTmpltLn, NextLineNo);
                            NextLineNo += 10000;
                        until BETFNModelProcTmpltLn.Next() = 0;
                    end;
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
                BETFNModelProcedureLine: Record "BET FN Model Procedure Line";
                BETFNModelProcTmpltLn: Record "BET FN Model Proc Tmplt Ln";
                ConfirmManagement: Codeunit "Confirm Management";
                NextLineNo: Integer;
                CancelledByUserErr: Label 'Canceled by User.';
                UpdateSCMLinesQst: Label 'Update Supply Chain Lines for Shipment?';
            begin
                if "Procedure Template Shipment" <> xRec."Procedure Template Shipment" then begin
                    if xRec."Procedure Template Shipment" <> '' then begin
                        BETFNModelProcedureLine.Reset();
                        BETFNModelProcedureLine.SetRange("Process Chain No.", "No.");
                        BETFNModelProcedureLine.SetRange("Item No.", "Item No.");
                        BETFNModelProcedureLine.SetRange("Model Procedur Template Code", xRec."Procedure Template Shipment");
                        if not BETFNModelProcedureLine.IsEmpty() then
                            if CurrFieldNo = FieldNo("Procedure Template Shipment") then begin
                                if ConfirmManagement.GetResponse(UpdateSCMLinesQst, false) then
                                    BETFNModelProcedureLine.DeleteAll()
                                else
                                    Error(CancelledByUserErr);
                            end else
                                BETFNModelProcedureLine.DeleteAll();
                    end;

                    BETFNModelProcTmpltLn.Reset();
                    BETFNModelProcTmpltLn.SetRange(Code, "Procedure Template Shipment");
                    if BETFNModelProcTmpltLn.FindSet() then begin
                        this.GetNextLineNo("No.", "Item No.", NextLineNo);
                        repeat
                            this.InsertModelProcedureLineFromTemplate(Rec, BETFNModelProcTmpltLn, NextLineNo);
                            NextLineNo += 10000;
                        until BETFNModelProcTmpltLn.Next() = 0;
                    end;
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
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(11; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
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
        FashionSetup.Get();
        if "No." = '' then begin
            FashionSetup.TestField("Process Chain Nos.");
            if NoSeries.AreRelated(FashionSetup."Process Chain Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup."Process Chain Nos.";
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
        FashionSetup: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(): Boolean
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Process Chain Nos.");
        if NoSeries.LookupRelatedNoSeries(FashionSetup."Process Chain Nos.", xRec."No. Series", "No. Series")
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
                            Commit(); // persist the current changes before opening the page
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

    procedure CheckTaskToCancel(BETFNModelProcedureLine: Record "BET FN Model Procedure Line")
    var
        PurchaseHeader: Record "Purchase Header";
        Vendor: Record Vendor;
        RecRef: RecordRef;
    begin
        // Bei Aufgaben, die i.d.R. von außen erledigt werden
        if not BETFNModelProcedureLine."Inbound Update Only" then
            exit;

        if (BETFNModelProcedureLine."Table ID" <> 0) and
           (BETFNModelProcedureLine."Field ID" <> 0)
        then begin
            case BETFNModelProcedureLine."Table ID" of
                Database::"Purchase Header":
                    begin
                        if BETFNModelProcedureLine."Field ID" in [PurchaseHeader.FieldNo("Order Date"),
                                                          PurchaseHeader.FieldNo("Expected Receipt Date"),
                                                          PurchaseHeader.FieldNo("BET FN Shipping Date ETD"),
                                                          PurchaseHeader.FieldNo("BET FN Shipment Date Ex Work")]
                        then
                            exit;

                        PurchaseHeader.Reset();
                        PurchaseHeader.SetRange("Document Type", BETFNModelProcedureLine."Document Type");
                        PurchaseHeader.SetRange("No.", BETFNModelProcedureLine."Document No.");
                        if not PurchaseHeader.FindFirst() then
                            exit;

                        RecRef.GetTable(PurchaseHeader);
                    end;
                Database::Vendor:
                    begin
                        PurchaseHeader.Reset();
                        PurchaseHeader.SetRange("Document Type", BETFNModelProcedureLine."Document Type");
                        PurchaseHeader.SetRange("No.", BETFNModelProcedureLine."Document No.");
                        if not PurchaseHeader.FindFirst() then
                            exit;

                        Vendor.Get(PurchaseHeader."Buy-from Vendor No.");
                        RecRef.GetTable(Vendor);
                    end;
            end;

            if (Format(RecRef.Field(BETFNModelProcedureLine."Field ID")) <> '') and
               (Format(RecRef.Field(BETFNModelProcedureLine."Field ID")) <> 'false')
            then begin
                BETFNModelProcedureLine.Status := BETFNModelProcedureLine.Status::Canceled;
                BETFNModelProcedureLine.Modify();
            end;
        end;
    end;

    local procedure InsertModelProcedureLineFromTemplate(ProcessChainHeader: Record "BET FN Process Chain Header"; BETModelProcTmpltLn: Record "BET FN Model Proc Tmplt Ln"; NextLineNo: Integer)
    var
        BETModelProcedureTask: Record "BET FN Model Procedure Tasks";
        BETFNModelProcedureLine: Record "BET FN Model Procedure Line";
        IsHandled: Boolean;
    begin
        this.OnBeforeCreateModelProcedureLineFromTemplate(ProcessChainHeader, BETFNModelProcedureLine, BETModelProcTmpltLn, IsHandled);
        if not IsHandled then begin
            BETModelProcedureTask.Get(BETModelProcTmpltLn."Task Code");

            BETFNModelProcedureLine.Init();
            BETFNModelProcedureLine."Process Chain No." := ProcessChainHeader."No.";
            BETFNModelProcedureLine."Item No." := ProcessChainHeader."Item No.";
            BETFNModelProcedureLine."Line No." := NextLineNo;

            BETFNModelProcedureLine."Model Procedur Template Code" := BETModelProcTmpltLn.Code;
            BETFNModelProcedureLine.Validate("Task Code", BETModelProcTmpltLn."Task Code");
            BETFNModelProcedureLine.Responsibility := BETModelProcTmpltLn.Responsibility;

            BETFNModelProcedureLine.Validate(BETFNModelProcedureLine."Table ID", BETModelProcedureTask."Table ID");
            BETFNModelProcedureLine.Validate(BETFNModelProcedureLine."Field ID", BETModelProcedureTask."Field ID");

            BETFNModelProcedureLine.Duration := BETModelProcTmpltLn.Duration;
            BETFNModelProcedureLine.Dependency := BETModelProcTmpltLn.Dependency;
            BETFNModelProcedureLine.Validate("Sample Type", BETModelProcTmpltLn."Sample Type");
            if ProcessChainHeader."Assigned Order No." <> '' then begin
                BETFNModelProcedureLine."Document Type" := BETFNModelProcedureLine."Document Type"::Order;
                BETFNModelProcedureLine."Document No." := ProcessChainHeader."Assigned Order No.";
            end;
            BETFNModelProcedureLine."Calculation Condition" := BETModelProcTmpltLn."Calculation Condition";
            BETFNModelProcedureLine."Affects Ending Date" := BETModelProcTmpltLn."Affects Ending Date";
            BETFNModelProcedureLine."Active Version" := ProcessChainHeader."Active Version";

            BETFNModelProcedureLine."Linked To var. Order Status" := BETModelProcTmpltLn."Linked To var. Order Status";
            BETFNModelProcedureLine."Variable Shipping Time" := BETModelProcedureTask."Variable Shipping Time";
            BETFNModelProcedureLine."Inbound Update Only" := BETModelProcedureTask."Inbound Update Only";
            this.OnBeforeInsertModelProcedureLineFromTemplate(ProcessChainHeader, BETFNModelProcedureLine, BETModelProcTmpltLn);
            BETFNModelProcedureLine.Insert();
        end;
        this.CheckTaskToCancel(BETFNModelProcedureLine);
    end;

    local procedure GetNextLineNo(ProcessChainNo: Code[20]; ItemNo: Code[20]; var NextLineNo: Integer)
    var
        BETFNModelProcedureLine: Record "BET FN Model Procedure Line";
    begin
        BETFNModelProcedureLine.Reset();
        BETFNModelProcedureLine.SetRange("Process Chain No.", ProcessChainNo);
        BETFNModelProcedureLine.SetRange("Item No.", ItemNo);
        if BETFNModelProcedureLine.FindLast() then
            NextLineNo := BETFNModelProcedureLine."Line No." + 10000;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateModelProcedureLineFromTemplate(ProcessChainHeader: Record "BET FN Process Chain Header"; var BETFNModelProcedureLine: Record "BET FN Model Procedure Line"; BETFNModelProcTmpltLn: Record "BET FN Model Proc Tmplt Ln"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertModelProcedureLineFromTemplate(ProcessChainHeader: Record "BET FN Process Chain Header"; var BETFNModelProcedureLine: Record "BET FN Model Procedure Line"; BETFNModelProcTmpltLn: Record "BET FN Model Proc Tmplt Ln")
    begin
    end;
}

