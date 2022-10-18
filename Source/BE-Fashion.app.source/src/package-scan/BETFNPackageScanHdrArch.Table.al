/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
table 5079297 "BET FN Package Scan Hdr Arch"
{
    Caption = 'Package Scan Hdr Arch';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
        }
        field(2; "Document Type"; Enum "BET FN Package Scan Type")
        {
            Caption = 'Document Type';
            DataClassification = CustomerContent;
        }
        field(3; "Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Date';
            Editable = false;
        }
        field(4; "Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Time';
            Editable = false;
        }
        field(5; "Created by user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by user';
            Editable = false;
        }
        field(6; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(15; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(100; "Archived at Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Archived at Date';
        }
        field(101; "Archived at Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Archived at Time';
        }
        field(102; "Archived by user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived by user';
        }
    }
    keys
    {
        key(PK; "No.", "Document Type")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        BETFNPackageScanLineArch: Record "BET FN Package Scan Line Arch";
    begin
        BETFNPackageScanLineArch.Reset();
        BETFNPackageScanLineArch.SetRange("Document No.", "No.");
        BETFNPackageScanLineArch.SetRange("Document Type", "Document Type");
        BETFNPackageScanLineArch.DeleteAll(true);
    end;

    procedure ArchivePackageScan(BETFNPackageScanHeader: Record "BET FN Package Scan Header")
    var
        BETFNPackageScanHdrArch: Record "BET FN Package Scan Hdr Arch";
    begin
        ArchivePackageScan(BETFNPackageScanHeader, BETFNPackageScanHdrArch);
    end;

    procedure ArchivePackageScan(BETFNPackageScanHeader: Record "BET FN Package Scan Header"; var BETFNPackageScanHdrArch: Record "BET FN Package Scan Hdr Arch")
    var
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
        BETFNPackageScanLineArch: Record "BET FN Package Scan Line Arch";
    begin
        BETFNPackageScanLine.Reset();
        BETFNPackageScanLine.SetRange("Document No.", BETFNPackageScanHeader."No.");
        BETFNPackageScanLine.SetRange("Document Type", BETFNPackageScanHeader."Document Type");
        if BETFNPackageScanLine.FindSet(true, false) then
            repeat
                BETFNPackageScanLineArch.Init();
                BETFNPackageScanLineArch.TransferFields(BETFNPackageScanLine);
                BETFNPackageScanLineArch."Archived by user" := UserId();
                BETFNPackageScanLineArch."Archived at Date" := WorkDate();
                BETFNPackageScanLineArch."Archived at Time" := Time();
                BETFNPackageScanLineArch.Insert();

                BETFNPackageScanLine.Delete();
            until BETFNPackageScanLine.Next() = 0;

        BETFNPackageScanHdrArch.Init();
        BETFNPackageScanHdrArch.TransferFields(BETFNPackageScanHeader);
        BETFNPackageScanHdrArch."Archived by user" := UserId();
        BETFNPackageScanHdrArch."Archived at Date" := WorkDate();
        BETFNPackageScanHdrArch."Archived at Time" := Time();
        BETFNPackageScanHdrArch.Insert();

        BETFNPackageScanHeader.Delete();
    end;
}
