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
    DrillDownPageId = "BET FN Package Archive List";
    LookupPageId = "BET FN Package Archive List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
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
        }
        field(11; Status; Option)
        {
            Caption = 'Stato';
            OptionCaption = 'Open,Released,Address Label printed,Posted';
            OptionMembers = Open,Released,"Address Label printed",Posted;
            ToolTip = 'Specifies the Status.';
        }
        field(12; Weight; Decimal)
        {
            Caption = 'Weight';
            ToolTip = 'Specifies the Weight.';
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
            ToolTip = 'Specifies the Tracking ID No.';
        }
        field(31; "Tracking ID No."; Text[50])
        {
            Caption = 'Tracking ID No.';
            ToolTip = 'Specifies the Tracking ID No.';
        }
        field(40; "Shipping Unit"; Code[10])
        {
            Caption = 'Shipping Unit';
            Description = 'BEDAV SF 29.02.16';
            TableRelation = "BET FN Shipping Unit";
            ToolTip = 'Specifies the Shipping Unit.';
        }
        field(41; "Shipping Agent Code"; Code[10])
        {
            AccessByPermission = tabledata "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code.';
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
        }
        field(100; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Description = 'FN, USC 28.02.18 Text30 => Text50';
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
        field(1000; "Archived from user"; Code[50])
        {
            Caption = 'Archived from user';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
            ObsoleteState = Pending;
            ObsoleteReason = '#28618 Pending removal - field will be removed in the future.';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the archiving user.';
        }
        field(1001; "Archived at Date"; Date)
        {
            Caption = 'Archived at Date';
            ObsoleteState = Pending;
            ObsoleteReason = '#28618 Pending removal - field will be removed in the future.';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Archive Date.';
        }
        field(1002; "Archived at Time"; Time)
        {
            Caption = 'Archived at Time';
            ObsoleteState = Pending;
            ObsoleteReason = '#28618 Pending removal - field will be removed in the future.';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Archive Time.';
        }
        field(5079236; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
        }
        #region [receiving-address]
        field(5079280; "BET FN Receiving Location Code"; Code[10])
        {
            Caption = 'Receiving Location Code';
            TableRelation = Location;
            Editable = false;
            ToolTip = 'Specifies the Receiving Location Code.';
        }
        field(5079281; "BET FN Receiving Name"; Text[100])
        {
            Caption = 'Receiving Name';
            Editable = false;
            ToolTip = 'Specifies the Receiving Name.';
        }
        field(5079282; "BET FN Receiving Name 2"; Text[50])
        {
            Caption = 'Receiving Name 2';
            Editable = false;
            ToolTip = 'Specifies the Receiving Name 2.';
        }
        field(5079283; "BET FN Receiving Address"; Text[100])
        {
            Caption = 'Receiving Address';
            Editable = false;
            ToolTip = 'Specifies the Receiving Address.';
        }
        field(5079284; "BET FN Receiving Address 2"; Text[50])
        {
            Caption = 'Receiving Address 2';
            Editable = false;
            ToolTip = 'Specifies the Receiving Address 2.';
        }
        field(5079285; "BET FN Receiving City"; Text[30])
        {
            Caption = 'Receiving City';
            Editable = false;
            ToolTip = 'Specifies the Receiving City.';
        }
        field(5079286; "BET FN Receiving Contact"; Text[100])
        {
            Caption = 'Receiving Contact';
            Editable = false;
            ToolTip = 'Specifies the Receiving Contact.';
        }
        field(5079287; "BET FN Receiving Post Code"; Code[20])
        {
            Caption = 'Receiving Post Code';
            Editable = false;
            ToolTip = 'Specifies the Receiving Post Code.';
        }
        field(5079288; "BET FN Receiving County"; Text[30])
        {
            CaptionClass = '5,1,' + "BET FN Rec. Country/Region";
            Caption = 'Receiving County';
            Editable = false;
            ToolTip = 'Specifies the Receiving County.';
        }
        field(5079289; "BET FN Rec. Country/Region"; Code[10])
        {
            Caption = 'Receiving Country/Region Code';
            TableRelation = "Country/Region";
            Editable = false;
            ToolTip = 'Specifies the Receiving Country/Region.';
        }
        #endregion [receiving-address]
        field(5079290; "Package Received"; Boolean)
        {
            Caption = 'Package Received';
            Editable = false;
            ToolTip = 'Specifies if the package was received.';
        }
        field(5079291; "Package Received Date"; Date)
        {
            Caption = 'Package Received Date';
            Editable = false;
            ToolTip = 'Specifies the date the package was received.';
        }
        field(5079292; "Package Claimed"; Boolean)
        {
            Caption = 'Package Claimed';
            Editable = false;
            ToolTip = 'Specifies if the package was claimed.';
        }
        field(5079293; "Package Claimed Date"; Date)
        {
            Caption = 'Package Claimed Date';
            Editable = false;
            ToolTip = 'Specifies the date the package was claimed.';
        }
        field(5407507; "Posted Ship. No."; Code[20])
        {
            Caption = 'Pstd. Whs. Shipment No.';
            TableRelation = "Posted Whse. Shipment Header";
            ToolTip = 'Specifies the Posted Shipment No.';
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
            CalcFormula = sum("BET FN Package Line Archive".Quantity where("Document No." = field("No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407560; "Manual Package"; Boolean)
        {
            Caption = 'Manual Package';
            ToolTip = 'Specifies if the package was manually created.';
        }
        field(5407561; "Package was weighted"; Boolean)
        {
            Caption = 'Package was weighted';
            Description = 'FN WHS';
            ToolTip = 'Specifies if the Package was weighed.';
        }
        field(5407562; "Label Printed"; Boolean)
        {
            Caption = 'Label Printed';
            Description = 'FN WHS';
            ToolTip = 'Specifies if the shipping label was printed.';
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

            CalcFormula = lookup("Posted Whse. Shipment Header"."BET FN Shipment Consoldt No" where("Whse. Shipment No." = field("Shipment No.")));
            Caption = 'Ship. Consolidation No.';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Shipping Consolidation No.';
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
        }
        field(5407571; "Is Picking Container"; Boolean)
        {
            Caption = 'Is Picking Container';
            Description = 'beterna SFI 25.04.20 @PMDE';
        }
        field(5407572; "Picking Container Picture"; Blob)
        {
            Caption = 'Picking Container Picture';
            Description = 'beterna SFI 25.04.20 @PMDE';
            Subtype = Bitmap;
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

    procedure ArchivePackage(BETFNPackageHeader: Record "BET FN Package Header")
    var
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        BETFNPackageLine: Record "BET FN Package Line";
        BETFNPackageLineArchive: Record "BET FN Package Line Archive";
    begin
        BETFNPackageLine.Reset();
        BETFNPackageLine.SetRange("Document No.", BETFNPackageHeader."No.");
        if BETFNPackageLine.FindSet() then
            repeat
                BETFNPackageLineArchive.Init();
                BETFNPackageLineArchive.TransferFields(BETFNPackageLine);
                BETFNPackageLineArchive.Insert();

                BETFNPackageLine.Delete(true);
            until BETFNPackageLine.Next() = 0;

        BETFNPackageHeaderArchive.Init();
        BETFNPackageHeaderArchive.TransferFields(BETFNPackageHeader);
        OnArchivePackageBeforePackHeaderInsert(BETFNPackageHeaderArchive, BETFNPackageHeader);
        BETFNPackageHeaderArchive.Insert();

        BETFNPackageHeaderArchive.CopyLinks(BETFNPackageHeader); // ... BEDAV FN SAL ...

        BETFNPackageHeader.Delete(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnArchivePackageBeforePackHeaderInsert(var PackageHeaderArchive: Record "BET FN Package Header Archive"; PackageHeader: Record "BET FN Package Header")
    begin
    end;
}

