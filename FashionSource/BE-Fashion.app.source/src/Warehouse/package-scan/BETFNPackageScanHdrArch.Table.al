/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
table 5079297 "BET FN Package Scan Hdr Arch"
{
    Caption = 'Package Scan Hdr Arch';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Scan Archives";
    DrillDownPageId = "BET FN Package Scan Archive";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Package Scan Hdr Arch" = ri,
                      tabledata "BET FN Package Scan Header" = rd,
                      tabledata "BET FN Package Scan Line" = rd,
                      tabledata "BET FN Package Scan Line Arch" = rid;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
        }
        field(2; "Document Type"; Enum "BET FN Package Scan Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Document Type.';
        }
        field(3; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Created Date.';
        }
        field(4; "Created Time"; Time)
        {
            Caption = 'Created Time';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Created Time.';
        }
        field(5; "Created by user"; Code[50])
        {
            Caption = 'Created by user';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Created by user.';
        }
        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the value of the Location Code field.';
        }
        field(15; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the No. Series.';
        }
        field(100; "Archived at Date"; Date)
        {
            Caption = 'Archived at Date';
            ToolTip = 'Specifies the Archived at Date.';
        }
        field(101; "Archived at Time"; Time)
        {
            Caption = 'Archived at Time';
            ToolTip = 'Specifies the Archived at Time.';
        }
        field(102; "Archived by user"; Code[50])
        {
            Caption = 'Archived by user';
            ToolTip = 'Specifies the Archived by user.';
        }
    }
    keys
    {
        key(PK; "No.", "Document Type")
        {
            Clustered = true;
        }
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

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
        if BETFNPackageScanLine.FindSet(true) then
            repeat
                BETFNPackageScanLineArch.Init();
                BETFNPackageScanLineArch.TransferFields(BETFNPackageScanLine);
                BETFNPackageScanLineArch."Archived by user" := BETFNHelpersGeneral.ReturnUserId();
                BETFNPackageScanLineArch."Archived at Date" := WorkDate();
                BETFNPackageScanLineArch."Archived at Time" := Time();
                BETFNPackageScanLineArch.Insert();

                BETFNPackageScanLine.Delete();
            until BETFNPackageScanLine.Next() = 0;

        BETFNPackageScanHdrArch.Init();
        BETFNPackageScanHdrArch.TransferFields(BETFNPackageScanHeader);
        BETFNPackageScanHdrArch."Archived by user" := BETFNHelpersGeneral.ReturnUserId();
        BETFNPackageScanHdrArch."Archived at Date" := WorkDate();
        BETFNPackageScanHdrArch."Archived at Time" := Time();
        BETFNPackageScanHdrArch.Insert();

        BETFNPackageScanHeader.Delete();
    end;
}