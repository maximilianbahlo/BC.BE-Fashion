/// <summary>
/// [package]
/// Modules: 
/// </summary>
table 5079423 "BET FN Package Header Archive"
{
    // BEDAV LT 30.10.14 Feld "Posted Ship. No." TableRelation auf Geb. WA statt WA
    // BEDAV USC 09.06.15 Feld "Quantity": CalcFormula korrigiert
    // BEDAV SF 29.02.16 new field
    // beterna USC 28.02.18 - #1079 Text30 => Text50 bei Shipping Agent Name und Shipping Agent Service Descr.
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 15 No. Series

    Caption = 'Package Header Archive';
    DrillDownPageID = "BET FN Package Archive List";
    LookupPageID = "BET FN Package Archive List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Date';
            Editable = false;
        }
        field(3; "Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Time';
            Editable = false;
        }
        field(4; "Created by user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by user';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
            Editable = false;
        }
        field(10; "Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whs. Shipment No.';
            TableRelation = "Warehouse Shipment Header";
        }
        field(11; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Stato';
            OptionCaption = 'Open,Released,Address Label printed,Posted';
            OptionMembers = Open,Released,"Address Label printed",Posted;
        }
        field(12; Weight; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight';
        }
        field(15; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(30; "Tracking ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Tracking ID';
        }
        field(40; "Shipping Unit"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Unit';
            Description = 'BEDAV SF 29.02.16';
            TableRelation = "BET FN Shipping Unit";
        }
        field(41; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            AccessByPermission = TableData "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(42; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
        }
        field(50; Volume; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Volume m³ ';
            DecimalPlaces = 5 : 5;
            Description = 'BEDAV SF 29.02.16';
            Editable = false;
        }
        field(100; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Description = 'FN, USC 28.02.18 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Shipping Agent Service Descr."; Text[100])
        {

            CalcFormula = lookup("Shipping Agent Services".Description where("Shipping Agent Code" = field("Shipping Agent Code"),
                                                                              Code = field("Shipping Agent Service Code")));
            Caption = 'Shipping Agent Service Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1000; "Archived from user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived from user';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(1001; "Archived at Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Archived at Date';
        }
        field(1002; "Archived at Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Archived at Time';
        }
        field(5079236; "Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
        }
        #region [receiving-address]
        field(5079280; "BET FN Receiving Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Location Code';
            TableRelation = Location;
            Editable = false;
        }
        field(5079281; "BET FN Receiving Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Name';
            Editable = false;
        }
        field(5079282; "BET FN Receiving Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Name 2';
            Editable = false;
        }
        field(5079283; "BET FN Receiving Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Address';
            Editable = false;
        }
        field(5079284; "BET FN Receiving Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Address 2';
            Editable = false;
        }
        field(5079285; "BET FN Receiving City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving City';
            Editable = false;
        }
        field(5079286; "BET FN Receiving Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Contact';
            Editable = false;
        }
        field(5079287; "BET FN Receiving Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Post Code';
            Editable = false;
        }
        field(5079288; "BET FN Receiving County"; Text[30])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5,1,' + "BET FN Rec. Country/Region";
            Caption = 'Receiving County';
            Editable = false;
        }
        field(5079289; "BET FN Rec. Country/Region"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Country/Region Code';
            TableRelation = "Country/Region";
            Editable = false;
        }
        #endregion [receiving-address]
        field(5079290; "Package Received"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Package Received';
            Editable = false;
        }
        field(5079291; "Package Received Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Package Received Date';
            Editable = false;
        }
        field(5079292; "Package Claimed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Package Claimed';
            Editable = false;
        }
        field(5079293; "Package Claimed Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Package Claimed Date';
            Editable = false;
        }
        field(5407507; "Posted Ship. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Pstd. Whs. Shipment No.';
            TableRelation = "Posted Whse. Shipment Header";
        }
        field(5407508; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
            Editable = false;
        }
        field(5407509; "Ship-to Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name';
            Editable = false;
        }
        field(5407510; "Ship-to Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name 2';
            Editable = false;
        }
        field(5407511; "Ship-to Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address';
            Editable = false;
        }
        field(5407512; "Ship-to Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address 2';
            Editable = false;
        }
        field(5407513; "Ship-to City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to City';
            Editable = false;
        }
        field(5407514; "Ship-to Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Contact';
            Editable = false;
        }
        field(5407515; "Ship-to Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Post Code';
            Editable = false;
            TableRelation = "Post Code";
            ValidateTableRelation = false;
        }
        field(5407516; "Ship-to County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to County';
            Editable = false;
        }
        field(5407517; "Ship-to Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            Editable = false;
            TableRelation = "Country/Region";
        }
        field(5407518; "Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            Editable = false;
        }
        field(5407550; Quantity; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Package Line Archive".Quantity where("Document No." = field("No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407560; "Manual Package"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Package';
        }
        field(5407561; "Package was weighted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Package was weighted';
            Description = 'FN WHS';
        }
        field(5407562; "Label Printed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Printed';
            Description = 'FN WHS';
        }
        field(5407563; "Label Printed at Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Printed at Date';
            Description = 'FN WHS';
        }
        field(5407564; "Label Printed from User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Printed from User';
            Description = 'FN WHS, beterna USC 06.04.18 Code20 => Code50';
        }
        field(5407565; "Ship. Consolidation No."; Code[10])
        {

            CalcFormula = lookup("Posted Whse. Shipment Header"."BET FN Shipment Consoldt No" where("Whse. Shipment No." = field("Shipment No.")));
            Caption = 'Ship. Consolidation No.';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407566; "1 Step Multip. Colour assigned"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = '1 Step Multip. Colour assigned';
            Description = 'FN MDE Multipicking 1 Stufig';
            TableRelation = "BET FN Multipicking Colour".Code;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407567; "1 Step Multip. Colour Picture"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = '1 Step Multip. Colour Picture';
            Description = 'FN MDE Multipicking 1 Stufig';
            SubType = Bitmap;
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        #region [pmde]
        field(5407570; "Warehouse Activity No."; Code[20])
        {
            Caption = 'Warehouse Activity No.';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 16.04.20 @PMDE';
            TableRelation = "Warehouse Activity Header";
        }
        field(5407571; "Is Picking Container"; Boolean)
        {
            Caption = 'Is Picking Container';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 25.04.20 @PMDE';
        }
        field(5407572; "Picking Container Picture"; BLOB)
        {
            Caption = 'Picking Container Picture';
            DataClassification = CustomerContent;
            Description = 'beterna SFI 25.04.20 @PMDE';
            SubType = Bitmap;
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
        key(Key3; "Posted Ship. No.")
        {
            SumIndexFields = Weight;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
    begin
        PackageLineArchive_LT.Reset();
        PackageLineArchive_LT.SetRange("Document No.", "No.");
        PackageLineArchive_LT.DeleteAll(true);
    end;

    procedure ArchivePackage(PackageHeader_PT: Record "BET FN Package Header")
    var
        PackageLine_LT: Record "BET FN Package Line";
        PackageHeaderArchiv_LT: Record "BET FN Package Header Archive";
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        if PackageLine_LT.Find('-') then
            repeat
                PackageLineArchive_LT.Init();
                PackageLineArchive_LT.TransferFields(PackageLine_LT);
                PackageLineArchive_LT."Archived from user" := UserId();
                PackageLineArchive_LT."Archived at Date" := WorkDate();
                PackageLineArchive_LT."Archived at Time" := Time();
                PackageLineArchive_LT.Insert();

                PackageLine_LT.Delete(true);
            until PackageLine_LT.Next() = 0;

        PackageHeaderArchiv_LT.Init();
        PackageHeaderArchiv_LT.TransferFields(PackageHeader_PT);
        PackageHeaderArchiv_LT."Archived from user" := UserId();
        PackageHeaderArchiv_LT."Archived at Date" := WorkDate();
        PackageHeaderArchiv_LT."Archived at Time" := Time();
        OnArchivePackageBeforePackHeaderInsert(PackageHeaderArchiv_LT, PackageHeader_PT);
        PackageHeaderArchiv_LT.Insert();

        PackageHeaderArchiv_LT.CopyLinks(PackageHeader_PT); // ... BEDAV FN SAL ...

        PackageHeader_PT.Delete(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnArchivePackageBeforePackHeaderInsert(var PackageHeaderArchive: Record "BET FN Package Header Archive"; PackageHeader: Record "BET FN Package Header")
    begin
    end;
}

