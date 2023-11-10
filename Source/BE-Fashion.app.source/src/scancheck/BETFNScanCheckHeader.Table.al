/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
table 5407678 "BET FN Scan Check Header"
{
    Caption = 'Scan Check Header';
    DrillDownPageID = "BET FN Scan Check List";
    LookupPageID = "BET FN Scan Check List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
        }
        field(10; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            DataClassification = CustomerContent;
        }
        field(11; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
            DataClassification = CustomerContent;
        }
        field(12; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = CustomerContent;
        }
        field(13; "Source Batch Name"; Code[10])
        {
            Caption = 'Source Batch Name';
            DataClassification = CustomerContent;
        }
        field(15; "Document Location Code"; Code[10])
        {
            Caption = 'Document Location Code';
            Description = 'aus Beleg';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(16; "New Document Location Code"; Code[10])
        {
            Caption = 'New Document Location Code';
            Description = 'aus Beleg';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(17; "Store Location Code"; Code[10])
        {
            Caption = 'Document Location Code';
            Description = 'für Filterung';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(18; "Origin Source Type"; Integer)
        {
            Caption = 'Origin Source Type';
            DataClassification = CustomerContent;
        }
        field(19; "Origin Source Type2"; Enum "BET FN Trans Order Source Type")
        {
            Caption = 'Origin Source Type 2';
            DataClassification = CustomerContent;
        }
        field(20; "Creation Date"; DateTime)
        {
            Caption = 'Creation Date';
            DataClassification = CustomerContent;
        }
        field(21; "Creation User"; Code[50])
        {
            Caption = 'Creation User';
            DataClassification = CustomerContent;
        }
        field(22; "Add new Lines allowed"; Boolean)
        {
            Caption = 'Add new Lines allowed';
            DataClassification = CustomerContent;
        }
        field(23; "Only Qty. Recorded avail."; Boolean)
        {
            Caption = 'Only Qty. Recorded avail.';
            DataClassification = CustomerContent;
        }
        field(24; "Origin Source No."; Code[20])
        {
            Caption = 'Origin Source No.';
            DataClassification = CustomerContent;
        }
        field(25; "Origin Source Subtype"; Integer)
        {
            Caption = 'Origin Source Subtype';
            DataClassification = CustomerContent;
        }
        field(30; "Scan Finished"; Boolean)
        {
            Caption = 'Finished';
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;
        }
        field(32; "Scan Finished User"; Code[50])
        {
            Caption = 'Finished User';
            DataClassification = CustomerContent;
        }
        field(40; "Approval needed"; Boolean)
        {
            Caption = 'Approval needed';
            DataClassification = CustomerContent;
        }
        field(41; "Document is approved"; Boolean)
        {
            Caption = 'Document is approved';
            DataClassification = CustomerContent;
        }
        field(42; "Approval User"; Code[50])
        {
            Caption = 'Approval User';
            DataClassification = CustomerContent;
        }
        field(43; "Approval Date"; DateTime)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }
        field(44; "Approval Reason"; Text[100])
        {
            Caption = 'Approval Reason';
            DataClassification = CustomerContent;
        }
        field(50; "Document Posted"; Boolean)
        {
            Caption = 'Beleg verarbeitet';
            DataClassification = CustomerContent;
        }
        field(60; "Scan Field"; Text[50])
        {
            Caption = 'Scannen';
            DataClassification = CustomerContent;
        }
        field(100; "No. of Difference Lines"; Integer)
        {
            CalcFormula = count("BET FN Scan Check Line" where("Document No." = field("Document No."),
                                                         "Has Difference" = const(true),
                                                         "Line Type" = const(SKU)));
            Caption = 'No. of Difference Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Qty. Expected"; Decimal)
        {
            CalcFormula = sum("BET FN Scan Check Line"."Qty. Expected" where("Document No." = field("Document No."),
                                                                       "Line Type" = const(SKU)));
            Caption = 'Qty. Expected';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Qty. Recorded"; Decimal)
        {
            CalcFormula = sum("BET FN Scan Check Line"."Qty. Recorded" where("Document No." = field("Document No."),
                                                                       "Line Type" = const(SKU)));
            Caption = 'Qty. Recorded';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Qty. Difference"; Decimal)
        {
            CalcFormula = sum("BET FN Scan Check Line"."Qty. Difference" where("Document No." = field("Document No."),
                                                                         "Line Type" = const(SKU)));
            Caption = 'Qty. Difference';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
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
            ObsoleteState = Pending;
            ObsoleteTag = '22.1';
            ObsoleteReason = '#26273 Pending removal - replaced by Scan Check Process Type';
            Caption = 'Transfer Order Post';
            DataClassification = CustomerContent;
        }
        // fields only for some scan processes
        field(113; "Vendor Shipment No."; Code[35]) // Warehouse Receipt
        {
            Caption = 'Vendor Shipment No.';
            DataClassification = CustomerContent;
        }
        field(115; "Vendor Cr. Memo No."; Code[35]) // Purchase Return Order
        {
            Caption = 'Vendor Cr. Memo No.';
            DataClassification = CustomerContent;
        }
        field(116; "Scan Check Process Type"; Enum "BET FN Scan Check Process Type")
        {
            Caption = 'Scan Check Process Type';
            DataClassification = CustomerContent;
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
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        if "Document No." = '' then begin
            FashionSetup_LT.Get();
            FashionSetup_LT.TestField("Scan Check Nos.");
            "Document No." := NoSeriesManagement_LC.GetNextNo(FashionSetup_LT."Scan Check Nos.", WorkDate(), true);
        end;

        "Creation Date" := CurrentDateTime();
        "Creation User" := CopyStr(UserId(), 1, 50);
    end;
}