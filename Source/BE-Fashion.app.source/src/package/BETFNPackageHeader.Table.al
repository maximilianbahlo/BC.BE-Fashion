/// <summary>
/// [package]
/// Modules: 
/// </summary>
table 5079415 "BET FN Package Header"
{
    // BEDAV SF 29.02.16 new field 40
    // BEDAV FL 29.03.16 Fkt. UpdateGeneralValues, PrintPackageContentList, PrintDefaultLabel, PrintShippingAgentLabel, PackageWeightCheck, GetCalculatedWeight
    // beterna USC 28.02.18 - #1079 Text30 => Text50 bei Shipping Agent Name und Shipping Agent Service Descr.
    // beterna KWE 25.04.19 - Code-Isolierung: .NET Codeunit ersetzt
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 15 No. Series

    Caption = 'Package Header';
    DrillDownPageId = "BET FN Package List";
    LookupPageId = "BET FN Package List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeries: Codeunit "No. Series";
            begin
                TestField(Status, Status::Open);
                FashionSetup_LT.Get();
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(FashionSetup_LT.Packages);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creation date.';
        }
        field(3; "Created Time"; Time)
        {
            Caption = 'Created Time';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Time.';
        }
        field(4; "Created by user"; Code[50])
        {
            Caption = 'Created by user';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating user.';
        }
        field(10; "Shipment No."; Code[20])
        {
            Caption = 'Whs. Shipment No.';
            TableRelation = "Warehouse Shipment Header";
            ToolTip = 'Specifies the Shipment No.';
            trigger OnValidate()
            var
                WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
            begin
                if WarehouseShipmentHeader_LT.Get("Shipment No.") then begin
                    Validate("Shipping Agent Code", WarehouseShipmentHeader_LT."Shipping Agent Code");
                    Validate("Shipping Agent Service Code", WarehouseShipmentHeader_LT."Shipping Agent Service Code");
                end else begin
                    Validate("Shipping Agent Code", '');
                    Validate("Shipping Agent Service Code", '');
                end;
            end;
        }
        field(11; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released,Address Label printed,Posted';
            OptionMembers = Open,Released,"Address Label printed",Posted;
            ToolTip = 'Specifies the Status.';
        }
        field(12; Weight; Decimal)
        {
            Caption = 'Weight';
            MinValue = 0;
            ToolTip = 'Specifies the Weight.';
            trigger OnValidate()
            begin
                Validate("Package was weighted", Weight > 0);
            end;
        }
        field(15; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(30; "Tracking ID"; Code[20])
        {
            ObsoleteTag = '23.3';
            ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
            ObsoleteState = Pending;
            Caption = 'Tracking ID';
            ToolTip = 'Specifies the Tracking ID number.';
        }
        field(31; "Tracking ID No."; Text[50])
        {
            Caption = 'Tracking ID No.';
            ToolTip = 'Specifies the Tracking ID number.';
        }
        field(40; "Shipping Unit"; Code[10])
        {
            Caption = 'Shipping Unit';
            Description = 'BEDAV SF 29.02.16';
            TableRelation = "BET FN Shipping Unit";
            ToolTip = 'Specifies the Shipping Unit.';
            trigger OnValidate()
            var
                ShippingUnit_LT: Record "BET FN Shipping Unit";
            begin
                if ShippingUnit_LT.Get("Shipping Unit") then begin
                    if (ShippingUnit_LT.Volume > 0) and (Volume = 0) then
                        Volume := ShippingUnit_LT.Volume;
                    if (ShippingUnit_LT."Weight kg" > 0) and (Weight = 0) then
                        Weight := ShippingUnit_LT."Weight kg";
                end else begin
                    Volume := 0;
                    Weight := 0;
                end;
            end;
        }
        field(41; "Shipping Agent Code"; Code[10])
        {
            AccessByPermission = tabledata "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code.';
            trigger OnValidate()
            begin
                if xRec."Shipping Agent Code" = "Shipping Agent Code" then
                    exit;

                "Shipping Agent Service Code" := '';
            end;
        }
        field(42; "Shipping Agent Service Code"; Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
            ToolTip = 'Specifies the Shipping Agent Service Code.';
        }
        field(50; Volume; Decimal)
        {
            BlankZero = true;
            Caption = 'Volume m³ ';
            DecimalPlaces = 5 : 5;
            Description = 'BEDAV SF 29.02.16';
            Editable = false;
            ToolTip = 'Specifies the Volume.';
        }
        field(51; "Shipping Unit Description"; Text[30])
        {

            CalcFormula = lookup("BET FN Shipping Unit".Description where(Code = field("Shipping Unit")));
            Caption = 'Shipping Unit Description';
            Description = 'BEDAV SF 29.02.16';
            Editable = false;
            FieldClass = FlowField;

            trigger OnValidate()
            var
                ShippingUnit_LT: Record "BET FN Shipping Unit";
            begin
                if ShippingUnit_LT.Get("Shipping Unit") then begin
                    if (ShippingUnit_LT.Volume > 0) and (Volume = 0) then
                        Volume := ShippingUnit_LT.Volume;
                    if (ShippingUnit_LT."Weight kg" > 0) and (Weight = 0) then
                        Weight := ShippingUnit_LT."Weight kg";
                end else begin
                    Volume := 0;
                    Weight := 0;
                end;
            end;
        }
        field(100; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Description = 'FN, beterna USC 28.02.18 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Shipping Agent Name.';
        }
        field(101; "Shipping Agent Service Descr."; Text[100])
        {

            CalcFormula = lookup("Shipping Agent Services".Description where("Shipping Agent Code" = field("Shipping Agent Code"),
                                                                              Code = field("Shipping Agent Service Code")));
            Caption = 'Shipping Agent Service Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Shipping Agent Service Description';
        }
        field(5079236; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Destination No."));
        }
        #region [receiving-address]
        field(5079280; "BET FN Receiving Location Code"; Code[10])
        {
            Caption = 'Receiving Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Receiving Location Code.';
        }
        field(5079281; "BET FN Receiving Name"; Text[100])
        {
            Caption = 'Receiving Name';
            ToolTip = 'Specifies the Receiving Name.';
        }
        field(5079282; "BET FN Receiving Name 2"; Text[50])
        {
            Caption = 'Receiving Name 2';
            ToolTip = 'Specifies the Receiving Name 2.';
        }
        field(5079283; "BET FN Receiving Address"; Text[100])
        {
            Caption = 'Receiving Address';
            ToolTip = 'Specifies the Receiving Address.';
        }
        field(5079284; "BET FN Receiving Address 2"; Text[50])
        {
            Caption = 'Receiving Address 2';
            ToolTip = 'Specifies the Receiving Address 2.';
        }
        field(5079285; "BET FN Receiving City"; Text[30])
        {
            Caption = 'Receiving City';
            ToolTip = 'Specifies the Receiving City.';
        }
        field(5079286; "BET FN Receiving Contact"; Text[100])
        {
            Caption = 'Receiving Contact';
            ToolTip = 'Specifies the Receiving Contact.';
        }
        field(5079287; "BET FN Receiving Post Code"; Code[20])
        {
            Caption = 'Receiving Post Code';
            ToolTip = 'Specifies the Receiving Post Code.';
        }
        field(5079288; "BET FN Receiving County"; Text[30])
        {
            CaptionClass = '5,1,' + "BET FN Rec. Country/Region";
            Caption = 'Receiving County';
            ToolTip = 'Specifies the Receiving County.';
        }
        field(5079289; "BET FN Rec. Country/Region"; Code[10])
        {
            Caption = 'Receiving Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Receiving Country/Region.';
        }
        #endregion [receiving-address]
        field(5079290; "Package Received"; Boolean)
        {
            Caption = 'Package Received';
            ToolTip = 'Specifies if the package was received.';
            trigger OnValidate()
            begin
                if "Package Received" then
                    "Package Received Date" := Today()
                else
                    "Package Received Date" := 0D;
            end;
        }
        field(5079291; "Package Received Date"; Date)
        {
            Caption = 'Package Received Date';
            ToolTip = 'Specifies the date the package was received.';
        }
        field(5079292; "Package Claimed"; Boolean)
        {
            Caption = 'Package Claimed';
            ToolTip = 'Specifies if the package was claimed.';
            trigger OnValidate()
            begin
                if "Package Claimed" then
                    "Package Claimed Date" := Today()
                else
                    "Package Claimed Date" := 0D;
            end;
        }
        field(5079293; "Package Claimed Date"; Date)
        {
            Caption = 'Package Claimed Date';
            ToolTip = 'Specifies the date the package was claimed.';
        }
        field(5407507; "Posted Ship. No."; Code[20])
        {
            Caption = 'Pstd. Whs. Shipment No.';
            TableRelation = "Warehouse Shipment Header";
        }
        field(5407508; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            Editable = false;
        }
        field(5407509; "Ship-to Name"; Text[100])
        {
            Caption = 'Ship-to Name';
            Editable = false;
            ToolTip = 'Specifies the Ship-to Name.';
        }
        field(5407510; "Ship-to Name 2"; Text[50])
        {
            Caption = 'Ship-to Name 2';
            Editable = false;
            ToolTip = 'Specifies the Ship-to Name 2.';
        }
        field(5407511; "Ship-to Address"; Text[100])
        {
            Caption = 'Ship-to Address';
            Editable = false;
            ToolTip = 'Specifies the Ship-to Address.';
        }
        field(5407512; "Ship-to Address 2"; Text[50])
        {
            Caption = 'Ship-to Address 2';
            Editable = false;
            ToolTip = 'Specifies the Ship-to Address 2.';
        }
        field(5407513; "Ship-to City"; Text[30])
        {
            Caption = 'Ship-to City';
            Editable = false;
            ToolTip = 'Specifies the Ship-to City.';
        }
        field(5407514; "Ship-to Contact"; Text[100])
        {
            Caption = 'Ship-to Contact';
            Editable = false;
            ToolTip = 'Specifies the Ship-to Contact.';
        }
        field(5407515; "Ship-to Post Code"; Code[20])
        {
            Caption = 'Ship-to Post Code';
            Editable = false;
            TableRelation = "Post Code";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Ship-to Post Code.';
        }
        field(5407516; "Ship-to County"; Text[30])
        {
            Caption = 'Ship-to County';
            Editable = false;
            ToolTip = 'Specifies the Ship-to County.';
        }
        field(5407517; "Ship-to Country/Region Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            Editable = false;
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Ship-to Country/Region Code.';
        }
        field(5407518; "Destination No."; Code[20])
        {
            Caption = 'Destination No.';
            Editable = false;
        }
        field(5407550; Quantity; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Package Line".Quantity where("Document No." = field("No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Package Quantity field.';
        }
        field(5407560; "Manual Package"; Boolean)
        {
            Caption = 'Manual Package';
            ToolTip = 'Specifies if the package was created manually.';
        }
        field(5407561; "Package was weighted"; Boolean)
        {
            Caption = 'Package was weighed';
            Description = 'FN WHS';
            ToolTip = 'Specifies if the package was weighed.';
        }
        field(5407562; "Label Printed"; Boolean)
        {
            Caption = 'Label Printed';
            Description = 'FN WHS';
            ToolTip = 'Specifies if the shipping label was printed.';
            trigger OnValidate()
            begin
                if "Label Printed" then begin
                    "Label Printed at Date" := Today();
                    "Label Printed from User" := BETFNHelpersGeneral.ReturnUserId();
                end else begin
                    "Label Printed at Date" := 0D;
                    "Label Printed from User" := '';
                end;
            end;
        }
        field(5407563; "Label Printed at Date"; Date)
        {
            Caption = 'Label Printed at Date';
            Description = 'FN WHS';
            ToolTip = 'Specifies the printing date of the shipping label.';
        }
        field(5407564; "Label Printed from User"; Code[50])
        {
            Caption = 'Label Printed from User';
            Description = 'FN WHS, beterna USC 06.04.18 Code20 => Code50';
            ToolTip = 'Specifies the user that has printed the shipping label.';
        }
        field(5407565; "Ship. Consolidation No."; Code[10])
        {

            CalcFormula = lookup("Warehouse Shipment Header"."BET FN Shipment Consoldt No" where("No." = field("Shipment No.")));
            Caption = 'Ship. Consolidation No.';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407566; "1 Step Multip. Colour assigned"; Code[10])
        {
            Caption = '1 Step Multip. Colour assigned';
            Description = 'FN MDE Multipicking 1 Stufig';
            TableRelation = "BET FN Multipicking Colour".Code;
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407567; "1 Step Multip. Colour Picture"; Blob)
        {
            Caption = '1 Step Multip. Colour Picture';
            Description = 'FN MDE Multipicking 1 Stufig';
            Subtype = Bitmap;
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        #region [pmde]
        field(5407570; "Warehouse Activity No."; Code[20])
        {
            Caption = 'Warehouse Activity No.';
            Description = 'beterna SFI 16.04.20 @PMDE';
            TableRelation = "Warehouse Activity Header";
            ToolTip = 'Specifies the Warehouse Activity No.';
        }
        field(5407571; "Is Picking Container"; Boolean)
        {
            Caption = 'Is Picking Container';
            Description = 'beterna SFI 25.04.20 @PMDE';
            ToolTip = 'Specifies if the package is a picking container.';
        }
        field(5407572; "Picking Container Picture"; Blob)
        {
            Caption = 'Picking Container Picture';
            Description = 'beterna SFI 25.04.20 @PMDE';
            Subtype = Bitmap;
            ToolTip = 'Specifies the Picture for the Container.';
        }
        #endregion [pmde]
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Shipment No.")
        {
            SumIndexFields = Weight;
        }
    }

    fieldgroups
    {
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnDelete()
    var
        PackageLine_LT: Record "BET FN Package Line";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", "No.");
        PackageLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            if FashionSetup_LT."Packages" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Packages"));
            if NoSeries.AreRelated(FashionSetup_LT.Packages, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_LT.Packages;
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    trigger OnModify()
    var
        PackageAlreadyPostedErr: Label 'Package is posted.';
    begin
        if Status = Status::Posted then
            Error(PackageAlreadyPostedErr);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure AssistEdit(OldPackageHeader_PT: Record "BET FN Package Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PackageHeader_LT: Record "BET FN Package Header";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        PackageHeader_LT := Rec;
        FashionSetup_LT.Get();
        if FashionSetup_LT."Packages" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Packages"));
        if NoSeries.LookupRelatedNoSeries(FashionSetup_LT.Packages, OldPackageHeader_PT."No. Series", PackageHeader_LT."No. Series")
        then begin
            Rec := PackageHeader_LT;
            Rec."No." := NoSeries.GetNextNo(PackageHeader_LT."No. Series");
            exit(true);
        end;

    end;

    procedure DeleteEmptyPackage(PackageHeader_PT: Record "BET FN Package Header"; AskConfirm_P: Boolean)
    var
        PackageLine_LT: Record "BET FN Package Line";
        ConfirmManagement: Codeunit "Confirm Management";
        DeletePackageQst: Label 'Would you like to delete the package?';
        LinesAlreadyExistErr: Label 'Packagelines exists for package %1.', Comment = '%1';
    begin
        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(DeletePackageQst, false) then
                exit;

        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        if not PackageLine_LT.IsEmpty() then
            Error(LinesAlreadyExistErr, PackageHeader_PT."No.");

        PackageHeader_PT.Delete(true);
    end;

    procedure DeleteManualPackage(PackageHeader_PT: Record "BET FN Package Header"; AskConfirm_P: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        DeletePackageQst: Label 'Would you like to delete the package?';
    begin
        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(DeletePackageQst, false) then
                exit;

        PackageHeader_PT.TestField("Manual Package", true);
        PackageHeader_PT.Delete(true);
    end;

    procedure UpdateGeneralValues(var PackageHeader_PT: Record "BET FN Package Header"; FieldNo_P: Integer; ResetValues_P: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ChangesForSelectionQst: Label 'Changes for selection?';
        CheckMDEModuleErr: Label 'Module MDE must be checked';
    begin
        // Fashion FL 29.03.16
        if not ConfirmManagement.GetResponse(ChangesForSelectionQst, false) then
            exit;

        case true of
            (FieldNo_P = PackageHeader_PT.FieldNo(PackageHeader_PT.Weight)) and (not ResetValues_P):
                // PackageHeader_PT.FilterGroup(2);
                // Page.RunModal(Page::Page5407719, PackageHeader_PT);
                Error(CheckMDEModuleErr);
            else
                if PackageHeader_PT.FindSet(true) then
                    repeat
                        case FieldNo_P of
                            PackageHeader_PT.FieldNo(PackageHeader_PT."Package was weighted"):
                                PackageHeader_PT.Validate(PackageHeader_PT."Package was weighted", not ResetValues_P);
                            PackageHeader_PT.FieldNo(PackageHeader_PT."Label Printed"):
                                PackageHeader_PT.Validate(PackageHeader_PT."Label Printed", not ResetValues_P);
                            PackageHeader_PT.FieldNo(PackageHeader_PT.Weight):
                                if ResetValues_P then
                                    PackageHeader_PT.Validate(PackageHeader_PT.Weight, 0);
                        end;
                        PackageHeader_PT.Modify();
                    until PackageHeader_PT.Next() = 0;
        end;

    end;

    procedure PrintPackageContentList(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; PackageHeader_PT: Record "BET FN Package Header"; CheckCustomerToPrintPackageList_P: Boolean)
    var
        PackageHeader_LT: Record "BET FN Package Header";
        Customer_LT: Record Customer;
        IsHandled: Boolean;
        PrintPackageList_L: Boolean;
    begin
        // Fashion FL 29.03.16...
        if PackageHeader_PT."No." = '' then
            exit;

        PrintPackageList_L := true;

        if CheckCustomerToPrintPackageList_P then
            if WarehouseShipmentHeader_PT."BET FN Destination Type" = WarehouseShipmentHeader_PT."BET FN Destination Type"::Customer then begin
                Customer_LT.Get(WarehouseShipmentHeader_PT."BET FN Destination No");
                PrintPackageList_L := Customer_LT."BET FN Package List" in [Customer_LT."BET FN Package List"::Document, Customer_LT."BET FN Package List"::"Label and Document"];
            end;

        if PrintPackageList_L then begin
            PackageHeader_LT.Reset();
            PackageHeader_LT.SetRange("No.", PackageHeader_PT."No.");

            IsHandled := false;
            OnBeforePrintPackageContentList(PackageHeader_LT, IsHandled);
            if not IsHandled then
                Report.Run(Report::"BET FN Package Content List", false, false, PackageHeader_LT);
        end;
        // ...Fashion FL 29.03.16
    end;

    procedure PrintDefaultLabel(PackageHeader_PT: Record "BET FN Package Header"; CheckPackageHeader_P: Boolean)
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageLabel_LR: Report "BET FN Package Label";
        IsHandled: Boolean;
    begin
        OnBeforePrintDefaultLabel(PackageHeader_PT, CheckPackageHeader_P, IsHandled);
        if IsHandled then
            exit;

        // Fashion FL 29.03.16...
        if PackageHeader_PT."No." = '' then
            exit;

        // Prüfungen...
        if CheckPackageHeader_P then
            PackageHeader_PT.TestField("Package was weighted");

        PackageHeader_LT.Reset();
        PackageHeader_LT.SetRange("No.", PackageHeader_PT."No.");

        Clear(PackageLabel_LR);
        PackageLabel_LR.SetTableView(PackageHeader_LT);
        PackageLabel_LR.UseRequestPage(false);
        PackageLabel_LR.RunModal();
        // ...Fashion FL 29.03.16
    end;

    procedure PrintShippingAgentLabel(PackageHeader: Record "BET FN Package Header"; CheckPackageHeader: Boolean)
    var
        BETSALShipAgServSetup: Record "BET SAL Ship. Ag. Serv. Setup";
        BETFNPackageHeader: Record "BET FN Package Header";
        BETSALShipLabelPrintMgt: Codeunit "BET SAL Ship. Label Print Mgt.";
        IsHandled: Boolean;
        RecordVariant: Variant;
    begin
        OnBeforePrintShippingAgentLabel(PackageHeader, CheckPackageHeader, IsHandled);
        if IsHandled then
            exit;

        if PackageHeader."No." = '' then
            exit;

        Clear(BETSALShipAgServSetup);

        BETSALShipAgServSetup.Reset();
        BETSALShipAgServSetup.SetRange("Shipping Agent Code", PackageHeader."Shipping Agent Code");
        BETSALShipAgServSetup.SetRange("Shipping Agent Service Code", PackageHeader."Shipping Agent Service Code");

        if not BETSALShipAgServSetup.FindFirst() or (BETSALShipAgServSetup."Shipping Label Type" = BETSALShipAgServSetup."Shipping Label Type"::Default) then
            PrintDefaultLabel(PackageHeader, CheckPackageHeader)
        else begin
            RecordVariant := PackageHeader;
            BETSALShipLabelPrintMgt.PrintShippingLabelFromSourceTable(RecordVariant, true);
        end;
        BETFNPackageHeader.Get(PackageHeader."No.");
        BETFNPackageHeader.Validate("Label Printed", true);
        BETFNPackageHeader.Modify();
        OnAfterPrintShippingAgentLabel(PackageHeader, CheckPackageHeader, RecordVariant, BETSALShipAgServSetup);
    end;

    procedure PackageWeightCheck(PackageHeader_PT: Record "BET FN Package Header")
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        CalcWeight_L: Decimal;
        PackageWeight_L: Decimal;
        WeightDifference_L: Decimal;
        WeightDifferenceErr: Label 'The package weight (%2) differs from the calculated weight (%3) by %1 per cent. The maximum permitted deviation is %4.', Comment = '%1, %2, %3, %4';
    begin
        // Fashion FL 29.03.16...
        BEWarehouseSetup_LT.Get();
        if BEWarehouseSetup_LT."Weight Shipment No Weight Che." then
            exit;

        CalcWeight_L := GetCalculatedWeight(PackageHeader_PT);
        PackageWeight_L := PackageHeader_PT.Weight;


        WeightDifference_L := CalcWeightDifference(CalcWeight_L, PackageWeight_L);

        if WeightDifference_L > BEWarehouseSetup_LT."Max.Permitted Weight Deviation" then
            Error(WeightDifferenceErr, WeightDifference_L, PackageWeight_L, CalcWeight_L, BEWarehouseSetup_LT."Max.Permitted Weight Deviation");
        // ...Fashion FL 29.03.16
    end;

    procedure GetCalculatedWeight(PackageHeader_PT: Record "BET FN Package Header"): Decimal
    var
        PackageLine_LT: Record "BET FN Package Line";
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        Item_LT: Record Item;
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        Weight_L: Decimal;
    begin
        // Fashion FL 29.03.16...
        Clear(Weight_L);

        if not WarehouseShipmentHeader_LT.Get(PackageHeader_PT."Shipment No.") then
            Clear(WarehouseShipmentHeader_LT);

        if not ShippingUnit_LT.Get(PackageHeader_PT."Shipping Unit") then
            Clear(ShippingUnit_LT);

        Weight_L := ShippingUnit_LT."Weight kg";

        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        if PackageLine_LT.FindSet(false) then
            repeat
                if Item_LT."No." <> PackageLine_LT."Item No." then
                    Item_LT.Get(PackageLine_LT."Item No.");
                Weight_L := Weight_L + PackageLine_LT.Quantity * Item_LT."Gross Weight";
            until PackageLine_LT.Next() = 0;

        exit(Weight_L);
        // ...Fashion FL 29.03.16
    end;

    procedure CalcWeightDifference(CalcWeight_P: Decimal; PackageWeight_P: Decimal): Decimal
    var
        WeightDifference_L: Decimal;
    begin
        if CalcWeight_P = 0 then
            WeightDifference_L := 100
        else
            WeightDifference_L := Abs(Round((PackageWeight_P - CalcWeight_P) * 100 / CalcWeight_P, 0.01));

        exit(WeightDifference_L);
    end;

    procedure UpdatePackageFieldsFromWhseShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; FieldNo_P: Integer)
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        if FieldNo_P = 0 then
            exit;
        if WarehouseShipmentHeader_PT."No." = '' then
            exit;

        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        if PackageHeader_LT.FindSet(true) then
            repeat
                case FieldNo_P of
                    WarehouseShipmentHeader_PT.FieldNo("Shipping Agent Code"):
                        PackageHeader_LT.Validate("Shipping Agent Code", WarehouseShipmentHeader_PT."Shipping Agent Code");
                    WarehouseShipmentHeader_PT.FieldNo("Shipping Agent Service Code"):
                        PackageHeader_LT.Validate("Shipping Agent Service Code", WarehouseShipmentHeader_PT."Shipping Agent Service Code");
                end;
                PackageHeader_LT.Modify();
            until PackageHeader_LT.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintPackageContentList(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintDefaultLabel(PackageHeader_PT: Record "BET FN Package Header"; CheckPackageHeader_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintShippingAgentLabel(PackageHeader: Record "BET FN Package Header"; CheckPackageHeader: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPrintShippingAgentLabel(var PackageHeader: Record "BET FN Package Header"; CheckPackageHeader: Boolean; var RecordVariant: Variant; BETSALShipAgServSetup: Record "BET SAL Ship. Ag. Serv. Setup")
    begin
    end;
}

