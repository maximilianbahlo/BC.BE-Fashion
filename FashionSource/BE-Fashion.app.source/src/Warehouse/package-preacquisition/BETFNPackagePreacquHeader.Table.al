table 5581070 "BET FN Package Preacqu. Header"
{
    Caption = 'Package Preacquisition Header';
    LookupPageId = "BET FN Package Preacquisitions";
    DrillDownPageId = "BET FN Package Preacquisitions";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Package Pre. Int. P." = rd,
                      tabledata "BET FN Package Pre. Purch. O." = rd,
                      tabledata "BET FN Package Pre. Setup" = r,
                      tabledata "BET FN Package Pre. Variant" = rd,
                      tabledata "BET FN Package Preacqu. Line" = rd,
                      tabledata "BET FN Package Preacqu. Lot" = rd,
                      tabledata "BET FN Package Preacqu. Unit" = rd,
                      tabledata "BET FN Shipping Unit" = r,
                      tabledata "Item" = r,
                      tabledata "User Setup" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the number of the document.';
            trigger OnValidate()
            var
                NoSeries: Codeunit "No. Series";
            begin
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(GetNoSeriesCode());
                    "No. Series" := '';
                end;
            end;
        }

        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the number of the vendor that creates the packages.';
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
            ToolTip = 'Specifies the name of the vendor that creates the packages.';
        }

        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the number of the item to pack.';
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
                            "Unit of Measure Code" := Item."Base Unit of Measure";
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
            ToolTip = 'Specifies the number 2 of the item to pack.';
        }

        field(6; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the description of the item to pack.';
        }

        field(7; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }

        field(8; "Shipping Unit"; Code[10])
        {
            Caption = 'Shipping Unit';
            TableRelation = "BET FN Shipping Unit";
            ToolTip = 'Specifies the format of the shipping unit or package.';
            trigger OnValidate()
            var
                BETFNShippingUnit: Record "BET FN Shipping Unit";
                StatusErr: Label 'The shipping unit can no longer be changed in status %1.', Comment = '%1 The new status';
            begin
                if not (Status in [Status::Open, Status::"Purchase Orders Assigned"]) then
                    Error(StatusErr, Format(Status));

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
            ToolTip = 'Specifies which default length the packages should have in cm.';
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }

        field(10; Width; Integer)
        {
            Caption = 'Width';
            ToolTip = 'Specifies which default width the packages should have in cm.';
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }

        field(11; Height; Integer)
        {
            Caption = 'Height';
            ToolTip = 'Specifies which default height the packages should have in cm.';
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }

        field(12; "Created From"; Code[50])
        {
            Caption = 'Created From';
            ToolTip = 'Specifies which user created the document.';
        }

        field(13; "Created Date"; Date)
        {
            Caption = 'Created Date';
            ToolTip = 'Specifies the date the document was created.';
        }

        field(14; "Created Time"; Time)
        {
            Caption = 'Created Time';
            ToolTip = 'Specifies the time the document was created.';
        }

        field(15; "Finished From"; Code[50])
        {
            Caption = 'Finished From';
            ToolTip = 'Specifies which user finished the document.';
        }

        field(16; "Finished Date"; Date)
        {
            Caption = 'Finished Date';
            ToolTip = 'Specifies the date the document was finished.';
        }

        field(17; "Finished Time"; Time)
        {
            Caption = 'Finished Time';
            ToolTip = 'Specifies the time the document was finished.';
        }

        field(18; Status; Enum "BET FN Package Preacqu. Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the status of the document.';
        }

        field(19; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies from which order items should be packaged.';
            trigger OnValidate()
            begin
                BETFNPackagePreMgt.ValidatePurchaseOrderNo(Rec, xRec);
            end;
        }

        field(20; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Unit of Measure Code of the items.';
        }

        field(21; "Input by Scanning"; Boolean)
        {
            Caption = 'Input by Scanning';
        }

        field(22; "Allow Overship"; Boolean)
        {
            Caption = 'Allow Overship';
            ToolTip = 'Specifies wheather overship of the package shipment is allowed or not.';
            trigger OnValidate()
            begin
                BETFNPackagePreMgt.CheckDisableAllowOvership(Rec, xRec);
            end;
        }

        field(23; "Quantity Type"; Enum "BET FN Package Pre. Qty. Type")
        {
            Caption = 'Quantity Type';
            ToolTip = 'Specifies the type of quantity that should be packaged.';
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }

        field(24; "No. of Matrix Fields"; Integer)
        {
            Caption = 'No. of Matrix Fields';
            MinValue = 1;
            MaxValue = 20;
            InitValue = 20;
            ToolTip = 'Specifies how many size columns to represent in the matrix.';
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
        NoSeries: Codeunit "No. Series";
        IsHandled: Boolean;
    begin
        if "No." = '' then begin
            TestNoSeries();
            if NoSeries.AreRelated(GetNoSeriesCode(), xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := GetNoSeriesCode();
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Created From" := CopyStr(UserId(), 1, 50);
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
        BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
        BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.";
        BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
        BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line";
        BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot";
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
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

    procedure AssistEdit(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; xBETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"): Boolean
    var
        NoSeries: Codeunit "No. Series";
    begin
        TestNoSeries();
        if NoSeries.LookupRelatedNoSeries(GetNoSeriesCode(), xBETFNPackagePreacquHeader."No. Series", BETFNPackagePreacquHeader."No. Series") then begin
            Rec."No." := NoSeries.GetNextNo(BETFNPackagePreacquHeader."No. Series");
            exit(true);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertPackagePreHeaderBeforeUserSetup(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var IsHandled: Boolean)
    begin
    end;
}