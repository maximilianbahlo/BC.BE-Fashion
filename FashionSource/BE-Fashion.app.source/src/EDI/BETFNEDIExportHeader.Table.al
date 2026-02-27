/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407711 "BET FN EDI Export Header"
{

    Caption = 'EDI Export Header';
    DrillDownPageId = "BET FN EDI Export List";
    LookupPageId = "BET FN EDI Export List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN EDI Export Header" = r,
                      tabledata "BET FN EDI Export Line" = rd,
                      tabledata "BET FN EDI Setup" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
        }
        field(2; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(5; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(7; "Posting Date From"; Date)
        {
            Caption = 'Posting Date From';
            ToolTip = 'Specifies the Starting Date for the Posting Date.';
        }
        field(8; "Posting Date To"; Date)
        {
            Caption = 'Posting Date To';
            ToolTip = 'Specifies the Starting Date for Posting Date.';
        }
        field(9; "Document Type"; Enum "BET FN EDI Export Entry Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Document Type.';
        }
        field(10; Brand; Code[10])
        {
            Caption = 'Brand Code';
            TableRelation = if ("Document Type" = filter("OUT INVRPT" | "OUT SLSRPT")) "BET FN Brands Assigned"."Brand Code" where("Vendor No." = field("Vendor No."));
            ToolTip = 'Specifies the Brand.';
        }
        field(11; "OUT INVRPT without Entries"; Boolean)
        {
            Caption = 'Full OUT INVRPT without Entries';
            ToolTip = 'Specifies, that this is a full OUT INVRPT message that will be created without creating OUT INVRPT Entries and EDI Export Documents in the process.';
            Editable = false;
        }
        field(100; "EDI Export Entry Created"; Boolean)
        {
            Caption = 'EDI Export Entry Created';
            ToolTip = 'Specifies if the EDI Export Entry is created.';
        }
        field(101; "EDI Export Handler Entry No."; Integer)
        {
            Caption = 'EDI Export Entry No.';
            TableRelation = "BET FN EDI Export Handler";
        }
        field(400; "OUT INVRPT Document Type"; Code[3])
        {
            Caption = 'OUT INVRPT Document Type';
            ToolTip = 'Specifies the OUT INVRPT Document Type.';
        }
        field(401; "Inventory Location Code"; Code[10])
        {
            Caption = 'Inventory Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Inventory Location Code.';
        }
        field(402; "OUT INVRPT Document No."; Code[20])
        {
            Caption = 'OUT INVRPT Document No.';
            TableRelation = if ("OUT INVRPT Type" = const(Transfer)) "Transfer Receipt Header"
            else
            if ("OUT INVRPT Type" = const(Inventory)) "Pstd. Phys. Invt. Order Hdr";
            ToolTip = 'Specifies the OUT INVRPT Document No.';
        }
        field(403; "Transfer from Location Code"; Code[10])
        {
            Caption = 'Transfer from Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Transfer from Location Code.';
        }
        field(404; "Transfer To Location Code"; Code[10])
        {
            Caption = 'Transfer To Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Transfer To Location Code.';
        }
        field(406; "OUT INVRPT Type"; Enum "BET FN EDI OUT INVRPT Type")
        {
            Caption = 'OUT INVRPT Type';
            ToolTip = 'Specifies the OUT INVRPT Type.';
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
            MaintainSiftIndex = false;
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
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        EDISetup_LT.Get();
        if "No." = '' then begin
            Clear(NoSeries);
            if EDISetup_LT."EDI Export Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("EDI Export Nos."));
            if NoSeries.AreRelated(EDISetup_LT."EDI Export Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."EDI Export Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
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
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        EDIExportHeader_LT := Rec;
        EDISetup_LT.Get();
        if EDISetup_LT."EDI Export Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("EDI Export Nos."));
        if NoSeries.LookupRelatedNoSeries(EDISetup_LT."EDI Export Nos.", OldEDIExportHeader_PT."No. Series", EDIExportHeader_LT."No. Series") then begin
            Rec := EDIExportHeader_LT;
            Rec."No." := NoSeries.GetNextNo(EDIExportHeader_LT."No. Series");
            exit(true);
        end;

    end;
}