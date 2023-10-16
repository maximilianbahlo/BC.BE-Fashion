table 5581070 "BET FN Package Preacqu. Header"
{
    Caption = 'Package Preacquisition Header';
    LookupPageId = "BET FN Package Preacquisitions";
    DrillDownPageId = "BET FN Package Preacquisitions";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
            trigger OnValidate()
            var
                NoSeriesManagement: Codeunit NoSeriesManagement;
            begin
                if "No." <> xRec."No." then begin
                    NoSeriesManagement.TestManual(GetNoSeriesCode());
                    "No. Series" := '';
                end;
            end;
        }

        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            DataClassification = CustomerContent;
            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                TestField(Status, Status::Open);
                if "Vendor No." <> xRec."Vendor No." then
                    if Vendor.Get("Vendor No.") then
                        "Vendor Name" := Vendor.Name
                    else
                        "Vendor Name" := '';
            end;
        }

        field(3; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            DataClassification = CustomerContent;
        }

        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                TestField(Status, Status::Open);
                if "Item No." <> xRec."Item No." then
                    if Item.Get("Item No.") then begin
                        "Item No. 2" := Item."No. 2";
                        "Item Description" := Item.Description;
                        if Item."Purch. Unit of Measure" <> '' then
                            "Unit of Measure Code" := Item."Purch. Unit of Measure"
                        else
                            "Unit of Measure Code" := item."Base Unit of Measure";
                    end else begin
                        "Item No. 2" := '';
                        "Item Description" := '';
                        "Unit of Measure Code" := '';
                    end;
            end;
        }

        field(5; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;
        }

        field(6; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            DataClassification = CustomerContent;
        }

        field(7; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
        }

        field(8; "Shipping Unit"; code[10])
        {
            Caption = 'Shipping Unit';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Shipping Unit";
            trigger OnValidate()
            var
                BETFNShippingUnit: Record "BET FN Shipping Unit";
                StatusErr: Label 'The shipping unit can no longer be changed in status %1.', Comment = '%1 The new status';
            begin
                if not (Status in [Status::Open, Status::"Purchase Orders Assigned"]) then
                    Error(StatusErr, format(Status));

                if BETFNShippingUnit.Get("Shipping Unit") then begin
                    Lenght := BETFNShippingUnit."Length (inside) cm";
                    Width := BETFNShippingUnit."Width (inside) cm";
                    Height := BETFNShippingUnit."Height (inside) cm";
                end;
            end;
        }

        field(9; Lenght; Integer)
        {
            Caption = 'Length';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }

        field(10; Width; Integer)
        {
            Caption = 'Width';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }

        field(11; Height; Integer)
        {
            Caption = 'Height';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }

        field(12; "Created From"; code[50])
        {
            Caption = 'Created From';
            DataClassification = CustomerContent;
        }

        field(13; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(14; "Created Time"; Time)
        {
            Caption = 'Created Time';
            DataClassification = CustomerContent;
        }

        field(15; "Finished From"; code[50])
        {
            Caption = 'Finished From';
            DataClassification = CustomerContent;
        }

        field(16; "Finished Date"; Date)
        {
            Caption = 'Finished Date';
            DataClassification = CustomerContent;
        }

        field(17; "Finished Time"; Time)
        {
            Caption = 'Finished Time';
            DataClassification = CustomerContent;
        }

        field(18; Status; Enum "BET FN Package Preacqu. Status")
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
        }

        field(19; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                BETFNPackagePreMgt.ValidatePurchaseOrderNo(Rec, xRec);
            end;
        }

        field(20; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure" where("Item No." = field("Item No."));
            DataClassification = CustomerContent;
        }

        field(21; "Input by Scanning"; Boolean)
        {
            Caption = 'Input by Scanning';
            DataClassification = CustomerContent;
        }

        field(22; "Allow Overship"; Boolean)
        {
            Caption = 'Allow Overship';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                BETFNPackagePreMgt.CheckDisableAllowOvership(Rec, xRec);
            end;
        }

        field(23; "Quantity Type"; Enum "BET FN Package Pre. Qty. Type")
        {
            Caption = 'Quantity Type';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }

        field(24; "No. of Matrix Fields"; Integer)
        {
            Caption = 'No. of Matrix Fields';
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 20;
            InitValue = 20;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    var
        BETFNPackagePreMgt: Codeunit "BET FN Package Pre. Mgt.";

    trigger OnInsert()
    var
        UserSetup: Record "User Setup";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        IsHandled: Boolean;
    begin
        if "No." = '' then begin
            TestNoSeries();
            NoSeriesManagement.InitSeries(GetNoSeriesCode(), xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;

        "Created From" := CopyStr(UserId, 1, 50);
        "Created Date" := WorkDate();
        "Created Time" := Time();

        OnInsertPackagePreHeaderBeforeUserSetup(Rec, IsHandled);

        if not IsHandled then begin
            UserSetup.Get(CopyStr(UserId(), 1, 50));
            UserSetup.TestField("BET FN Vendor No.");
            Validate("Vendor No.", UserSetup."BET FN Vendor No.");
        end;
    end;

    trigger OnDelete()
    var
        BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line";
        BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.";
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
        BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot";
        BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
        BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
    begin
        BETFNPackagePreacquLine.Reset();
        BETFNPackagePreacquLine.SetRange("Document No.", "No.");
        if not BETFNPackagePreacquLine.IsEmpty() then
            BETFNPackagePreacquLine.DeleteAll(false);

        BETFNPackagePrePurchO.Reset();
        BETFNPackagePrePurchO.SetRange("Document No.", "No.");
        if not BETFNPackagePrePurchO.IsEmpty() then
            BETFNPackagePrePurchO.DeleteAll(false);

        BETFNPackagePreacquUnit.Reset();
        BETFNPackagePreacquUnit.SetRange("Document No.", "No.");
        if not BETFNPackagePreacquUnit.IsEmpty() then
            BETFNPackagePreacquUnit.DeleteAll(false);

        BETFNPackagePreacquLot.Reset();
        BETFNPackagePreacquLot.SetRange("Document No.", "No.");
        if not BETFNPackagePreacquLot.IsEmpty() then
            BETFNPackagePreacquLot.DeleteAll(false);

        BETFNPackagePreIntP.Reset();
        BETFNPackagePreIntP.SetRange("Document No.", "No.");
        if not BETFNPackagePreIntP.IsEmpty() then
            BETFNPackagePreIntP.DeleteAll(false);

        BETFNPackagePreVariant.Reset();
        BETFNPackagePreVariant.SetRange("Document No.", "No.");
        if not BETFNPackagePreVariant.IsEmpty() then
            BETFNPackagePreVariant.DeleteAll(false);
    end;

    local procedure TestNoSeries()
    var
        BETFNPackagePreSetup: Record "BET FN Package Pre. Setup";
    begin
        BETFNPackagePreSetup.Get();
        BETFNPackagePreSetup.TestField("Package Preacquisition Nos.");
    end;

    local procedure GetNoSeriesCode(): Code[20]
    var
        BETFNPackagePreSetup: Record "BET FN Package Pre. Setup";
    begin
        BETFNPackagePreSetup.Get();
        exit(BETFNPackagePreSetup."Package Preacquisition Nos.");
    end;

    procedure AssistEdit(var BETFNPackagePreacquHeader: record "BET FN Package Preacqu. Header"; xBETFNPackagePreacquHeader: record "BET FN Package Preacqu. Header"): Boolean
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        TestNoSeries();
        if NoSeriesManagement.SelectSeries(GetNoSeriesCode(), xBETFNPackagePreacquHeader."No. Series", BETFNPackagePreacquHeader."No. Series") then begin
            NoSeriesManagement.SetSeries(BETFNPackagePreacquHeader."No.");
            exit(true);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertPackagePreHeaderBeforeUserSetup(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var IsHandled: Boolean)
    begin
    end;
}