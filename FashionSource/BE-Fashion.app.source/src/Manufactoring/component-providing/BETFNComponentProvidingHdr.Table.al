/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407832 "BET FN Component Providing Hdr"
{

    Caption = 'Component Providing Header';
    DrillDownPageId = "BET FN Component Providing Lt";
    LookupPageId = "BET FN Component Providing Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "BET FN Component Providing Hdr" = r,
        tabledata "BET FN Component Providing Ln" = rmd,
        tabledata "BET FN Providing Setup" = r,
        tabledata "Purchase Header" = r,
        tabledata Vendor = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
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
        field(2; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
            begin
                TestField("Providing Registered", false);

                if "Vendor No." <> xRec."Vendor No." then
                    ErrorIfLinesExists(CopyStr(FieldCaption("Vendor No."), 1, 100));

                if "Vendor No." <> '' then begin
                    Vendor_LT.Get("Vendor No.");
                    Vendor_LT.TestField("BET FN Prodctn Comp Loc Code");
                    "Vendor Component Location Code" := Vendor_LT."BET FN Prodctn Comp Loc Code";
                end else
                    "Vendor Component Location Code" := '';
            end;
        }
        field(11; "Vendor Component Location Code"; Code[10])
        {

            Caption = 'Vendor Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Vendor Component Location Code.';
        }
        field(21; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
            trigger OnValidate()
            begin
                TestField("Providing Registered", false);

                if "Initial Shipment Date" = 0D then
                    "Initial Shipment Date" := "Shipment Date";
            end;
        }
        field(22; "Initial Shipment Date"; Date)
        {
            Caption = 'Initial Shipment Date';
            ToolTip = 'Specifies the Initial Shipment Date.';
        }
        field(50; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(100; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(200; "Providing Registered"; Boolean)
        {
            Caption = 'Providing Registered';
            ToolTip = 'Specifies if the providing is registered.';
            trigger OnValidate()
            var
                ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
            begin
                ComponentProvidingLine_LT.Reset();
                ComponentProvidingLine_LT.SetRange("Document No.", "No.");
                ComponentProvidingLine_LT.ModifyAll("Providing Registered", "Providing Registered");
            end;
        }
        field(201; "Weekly Planning"; Boolean)
        {
            Caption = 'Weekly Planning';
            ToolTip = 'Specifies if the providing is a weekly planning.';
            trigger OnValidate()
            begin
                if "Weekly Planning" <> xRec."Weekly Planning" then
                    ErrorIfLinesExists(CopyStr(FieldCaption("Weekly Planning"), 1, 100));
            end;
        }
        field(202; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            ToolTip = 'Specifies the Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));

            trigger OnValidate()
            var
                PurchaseHeader: Record "Purchase Header";
            begin
                if "Purchase Order No." <> xRec."Purchase Order No." then
                    ErrorIfLinesExists(CopyStr(FieldCaption("Purchase Order No."), 1, 100));

                if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, Rec."Purchase Order No.") then
                    Rec.Validate("Vendor No.", PurchaseHeader."Buy-from Vendor No.");
            end;
        }
        field(203; "Providing Date Filter"; Date)
        {
            Caption = 'Providing Date Filter';
            ToolTip = 'Specifies the Providing Date Filter.';
        }
        field(204; Canceled; Boolean)
        {
            Caption = 'Canceled';
            ToolTip = 'Specifies if the providing is canceled.';
        }

    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
    begin
        TestField("Providing Registered", false);

        ComponentProvidingLine_LT.Reset();
        ComponentProvidingLine_LT.SetRange("Document No.", "No.");
        if not ComponentProvidingLine_LT.IsEmpty() then
            ComponentProvidingLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
    begin
        if Rec."No." = '' then begin
            TestNoSeries();
            if NoSeries.AreRelated(GetNoSeriesCode(), xRec."No. Series") then
                Rec."No. Series" := xRec."No. Series"
            else
                Rec."No. Series" := GetNoSeriesCode();
            Rec."No." := NoSeries.GetNextNo(Rec."No. Series", WorkDate());
        end;
    end;

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(): Boolean
    var
        NoSeries: Codeunit "No. Series";
    begin
        TestNoSeries();
        if NoSeries.LookupRelatedNoSeries(GetNoSeriesCode(), xRec."No. Series", "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;

    local procedure TestNoSeries(): Boolean
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        ProvidingSetup_LT.Get();
        if ProvidingSetup_LT."Component Providing Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Component Providing Nos."));
    end;

    local procedure GetNoSeriesCode(): Code[10]
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
    begin
        ProvidingSetup_LT.Get();
        exit(CopyStr(ProvidingSetup_LT."Component Providing Nos.", 1, 10));
    end;

    local procedure ErrorIfLinesExists(ChangedFieldName_P: Text[100])
    var
        ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
        LinesAlreadyExistingErr: Label 'You must not change %1. Lines already existing.', Comment = '%1';
    begin
        ComponentProvidingLine_LT.Reset();
        ComponentProvidingLine_LT.SetRange("Document No.", "No.");
        if not ComponentProvidingLine_LT.IsEmpty() then
            Error(LinesAlreadyExistingErr, ChangedFieldName_P);
    end;
}

