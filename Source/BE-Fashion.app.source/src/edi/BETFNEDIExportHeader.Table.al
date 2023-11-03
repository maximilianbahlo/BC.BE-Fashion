/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407711 "BET FN EDI Export Header"
{
    // beterna TSC 21.08.2017 Neue Option "Adjustment" in Feld "OUT INVRPT Type"
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'EDI Export Header';
    DrillDownPageID = "BET FN EDI Export List";
    LookupPageID = "BET FN EDI Export List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
        }
        field(5; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(6; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(7; "Posting Date From"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date From';
        }
        field(8; "Posting Date To"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date To';
        }
        field(9; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Belegart';
            OptionCaption = ' ,OUT SLSRPT,OUT INVRPT';
            OptionMembers = " ","OUT SLSRPT","OUT INVRPT";
        }
        field(10; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            TableRelation = if ("Document Type" = filter("OUT INVRPT" | "OUT SLSRPT")) "BET FN Brands Assigned"."Brand Code" where("Vendor No." = field("Vendor No."));
        }
        field(100; "EDI Export Entry Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Export Entry Created';
        }
        field(101; "EDI Export Handler Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Export Entry No.';
            TableRelation = "BET FN EDI Export Handler";
        }
        field(400; "OUT INVRPT Document Type"; Code[3])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT INVRPT Document Type';
        }
        field(401; "Inventory Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Location Code';
            TableRelation = Location;
        }
        field(402; "OUT INVRPT Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT INVRPT Document No.';
            TableRelation = if ("OUT INVRPT Type" = const(Transfer)) "Transfer Receipt Header"
            else
            if ("OUT INVRPT Type" = CONST(Inventory)) "Pstd. Phys. Invt. Order Hdr";
        }
        field(403; "Transfer from Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer from Location Code';
            TableRelation = Location;
        }
        field(404; "Transfer To Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer To Location Code';
            TableRelation = Location;
        }
        field(406; "OUT INVRPT Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT INVRPT Type';
            OptionCaption = ' ,Transfer,Inventory,Adjustment';
            OptionMembers = " ",Transfer,Inventory,Adjustment;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Location Code", "EDI Partner Code", "Vendor No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "EDI Partner Code", "Vendor No.", "Location Code")
        {
        }
    }

    trigger OnDelete()
    var
        EDIExportLine_LT: Record "BET FN EDI Export Line";
    begin
        EDIExportLine_LT.Reset();
        EDIExportLine_LT.SetRange("Document No.", "No.");
        if not EDIExportLine_LT.IsEmpty() then
            EDIExportLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        EDISetup_LT.Get();
        if "No." = '' then begin
            Clear(NoSeriesManagement_LC);
            EDISetup_LT.TestField("EDI Export Nos.");
            NoSeriesManagement_LC.InitSeries(EDISetup_LT."EDI Export Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renam forbidden.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure AssistEdit(OldEDIExportHeader_PT: Record "BET FN EDI Export Header"): Boolean
    var
        EDIExportHeader_LT: Record "BET FN EDI Export Header";
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        EDIExportHeader_LT := Rec;
        EDISetup_LT.Get();
        EDISetup_LT.TestField("EDI Export Nos.");
        if NoSeriesManagement_LC.SelectSeries(EDISetup_LT."EDI Export Nos.", OldEDIExportHeader_PT."No. Series", EDIExportHeader_LT."No. Series") then begin
            NoSeriesManagement_LC.SetSeries(EDIExportHeader_LT."No.");
            Rec := EDIExportHeader_LT;
            exit(true);
        end;

    end;
}