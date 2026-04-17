/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
table 5407678 "BET FN Scan Check Header"
{
    Caption = 'Scan Check Header';
    DrillDownPageId = "BET FN Scan Check List";
    LookupPageId = "BET FN Scan Check List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Scan Check Line" = rd;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the value of the Document No. field.';
            NotBlank = true;
        }
        field(10; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the value of the Source Type field.';
        }
        field(11; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
            ToolTip = 'Specifies the value of the Source Subtype field.';
        }
        field(12; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the value of the Source No. field.';
        }
        field(13; "Source Batch Name"; Code[10])
        {
            Caption = 'Source Batch Name';
            ToolTip = 'Specifies the value of the Source Batch Name field.';
        }
        field(15; "Document Location Code"; Code[10])
        {
            Caption = 'Document Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the value of the Document Location Code field.';
        }
        field(16; "New Document Location Code"; Code[10])
        {
            Caption = 'New Document Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the value of the New Document Location Code field.';
        }
        field(17; "Store Location Code"; Code[10])
        {
            Caption = 'Document Location Code';
            TableRelation = Location;
        }
        field(18; "Origin Source Type"; Integer)
        {
            Caption = 'Origin Source Type';
        }
        field(19; "Origin Source Type2"; Enum "BET FN Trans Order Source Type")
        {
            Caption = 'Origin Source Type 2';
        }
        field(20; "Creation Date"; DateTime)
        {
            Caption = 'Creation Date';
            ToolTip = 'Specifies the value of the Creation Date field.';
        }
        field(21; "Creation User"; Code[50])
        {
            Caption = 'Creation User';
            ToolTip = 'Specifies the value of the Creation User field.';
        }
        field(22; "Add new Lines allowed"; Boolean)
        {
            Caption = 'Add new Lines allowed';
            ToolTip = 'Specifies the value of the Add new Lines allowed field.';
        }
        field(23; "Only Qty. Recorded avail."; Boolean)
        {
            Caption = 'Only Qty. Recorded avail.';
        }
        field(24; "Origin Source No."; Code[20])
        {
            Caption = 'Origin Source No.';
        }
        field(25; "Origin Source Subtype"; Integer)
        {
            Caption = 'Origin Source Subtype';
        }
        field(30; "Scan Finished"; Boolean)
        {
            Caption = 'Finished';
            ToolTip = 'Specifies the value of the Finished field.';
            trigger OnValidate()
            begin

                if "Scan Finished" then begin
                    "Scan Finished Date" := CurrentDateTime();
                    "Scan Finished User" := CopyStr(UserId(), 1, 50);
                end else begin
                    Clear("Scan Finished Date");
                    "Scan Finished User" := '';
                end;
            end;
        }
        field(31; "Scan Finished Date"; DateTime)
        {
            Caption = 'Finished Date';
            ToolTip = 'Specifies the value of the Finished Date field.';
        }
        field(32; "Scan Finished User"; Code[50])
        {
            Caption = 'Finished User';
            ToolTip = 'Specifies the value of the Finished User field.';
        }
        field(40; "Approval needed"; Boolean)
        {
            Caption = 'Approval needed';
            ToolTip = 'Specifies the value of the Approval needed field.';
        }
        field(41; "Document is approved"; Boolean)
        {
            Caption = 'Document is approved';
            ToolTip = 'Specifies the value of the Document is approved field.';
        }
        field(42; "Approval User"; Code[50])
        {
            Caption = 'Approval User';
        }
        field(43; "Approval Date"; DateTime)
        {
            Caption = 'Approval Date';
        }
        field(44; "Approval Reason"; Text[100])
        {
            Caption = 'Approval Reason';
            ToolTip = 'Specifies the value of the Approval Reason field.';
        }
        field(50; "Document Posted"; Boolean)
        {
            Caption = 'Beleg verarbeitet';
            ToolTip = 'Specifies the value of the Document Posted field.';
        }
        field(60; "Scan Field"; Text[50])
        {
            Caption = 'Scannen';
            ToolTip = 'Specifies the value of the Scan Field field.';
        }
        field(100; "No. of Difference Lines"; Integer)
        {
            CalcFormula = count("BET FN Scan Check Line" where("Document No." = field("Document No."),
                                                         "Has Difference" = const(true),
                                                         "Scan Line Type" = const(SKU)));
            Caption = 'No. of Difference Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the No. of Difference Lines field.';
        }
        field(101; "Qty. Expected"; Decimal)
        {
            CalcFormula = sum("BET FN Scan Check Line"."Qty. Expected" where("Document No." = field("Document No."),
                                                                       "Scan Line Type" = const(SKU)));
            Caption = 'Qty. Expected';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Qty. Expected field.';
        }
        field(102; "Qty. Recorded"; Decimal)
        {
            CalcFormula = sum("BET FN Scan Check Line"."Qty. Recorded" where("Document No." = field("Document No."),
                                                                       "Scan Line Type" = const(SKU)));
            Caption = 'Qty. Recorded';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Qty. Recorded field.';
        }
        field(103; "Qty. Difference"; Decimal)
        {
            CalcFormula = sum("BET FN Scan Check Line"."Qty. Difference" where("Document No." = field("Document No."),
                                                                         "Scan Line Type" = const(SKU)));
            Caption = 'Qty. Difference';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Qty. Difference field.';
        }
        field(110; "Document Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("Document Location Code")));
            Caption = 'Lagerortname Beleg';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "New Document Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("New Document Location Code")));
            Caption = 'Neuer Lagerortname Beleg';
            Editable = false;
            FieldClass = FlowField;
        }
        field(112; "Store Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("Store Location Code")));
            Caption = 'Filial-Lagerortname';
            Editable = false;
            FieldClass = FlowField;
        }

        field(114; "Transfer Order Post Type"; Enum "Transfer Order Post")
        {
            ObsoleteState = Removed;
            ObsoleteTag = '22.1';
            ObsoleteReason = '#26273 Removed - replaced by Scan Check Process Type';
            Caption = 'Transfer Order Post';
        }
        // fields only for some scan processes
        field(113; "Vendor Shipment No."; Code[35]) // Warehouse Receipt
        {
            Caption = 'Vendor Shipment No.';
            ToolTip = 'Specifies the Vendor Shipment No.';
        }
        field(115; "Vendor Cr. Memo No."; Code[35]) // Purchase Return Order
        {
            Caption = 'Vendor Cr. Memo No.';
            ToolTip = 'Specifies the Vendor Cr. Memo No.';
        }
        field(116; "Scan Check Process Type"; Enum "BET FN Scan Check Process Type")
        {
            Caption = 'Scan Check Process Type';
            ToolTip = 'Specifies in what scan check process type the current scan check is.';
        }
    }

    keys
    {
        key(Key1; "Document No.")
        {
            Clustered = true;
        }
        key(Key2; "Source No.", "Source Type", "Source Subtype", "Source Batch Name")
        {
        }
        key(Key3; "Creation Date", "Source No.") { }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
    begin
        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", "Document No.");
        if not ScanCheckLine_LT.IsEmpty() then
            ScanCheckLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "Document No." = '' then begin
            FashionSetup_LT.Get();
            if FashionSetup_LT."Scan Check Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Scan Check Nos."));
            "Document No." := NoSeries.GetNextNo(FashionSetup_LT."Scan Check Nos.", WorkDate(), true);
        end;

        "Creation Date" := CurrentDateTime();
        "Creation User" := CopyStr(UserId(), 1, 50);
    end;
}