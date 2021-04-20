/// <summary>
/// [scancheck]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [scancheck]
/// </summary>
table 5407678 "BET FN Scan Check Header"
{
    Caption = 'Scan Check Header';
    DrillDownPageID = "BET FN Scan Check List";
    LookupPageID = "BET FN Scan Check List";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(10; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(11; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(12; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(13; "Source Batch Name"; Code[10])
        {
            Caption = 'Source Batch Name';
        }
        field(15; "Document Location Code"; Code[10])
        {
            Caption = 'Document Location Code';
            Description = 'aus Beleg';
            TableRelation = Location;
        }
        field(16; "New Document Location Code"; Code[10])
        {
            Caption = 'New Document Location Code';
            Description = 'aus Beleg';
            TableRelation = Location;
        }
        field(17; "Store Location Code"; Code[10])
        {
            Caption = 'Document Location Code';
            Description = 'für Filterung';
            TableRelation = Location;
        }
        field(20; "Creation Date"; DateTime)
        {
            Caption = 'Creation Date';
        }
        field(21; "Creation User"; Code[50])
        {
            Caption = 'Creation User';
        }
        field(22; "Add new Lines allowed"; Boolean)
        {
            Caption = 'Add new Lines allowed';
        }
        field(23; "Only Qty. Recorded avail."; Boolean)
        {
            Caption = 'Only Qty. Recorded avail.';
        }
        field(30; "Scan Finished"; Boolean)
        {
            Caption = 'Finished';

            trigger OnValidate()
            begin

                if "Scan Finished" then begin
                    "Scan Finished Date" := CurrentDateTime;
                    "Scan Finished User" := UserId;
                end else begin
                    Clear("Scan Finished Date");
                    "Scan Finished User" := '';
                end;
            end;
        }
        field(31; "Scan Finished Date"; DateTime)
        {
            Caption = 'Finished Date';
        }
        field(32; "Scan Finished User"; Code[50])
        {
            Caption = 'Finished User';
        }
        field(40; "Approval needed"; Boolean)
        {
            Caption = 'Approval needed';
        }
        field(41; "Document is approved"; Boolean)
        {
            Caption = 'Document is approved';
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
        }
        field(50; "Document Posted"; Boolean)
        {
            Caption = 'Beleg verarbeitet';
        }
        field(60; "Scan Field"; Text[50])
        {
            Caption = 'Scannen';
        }
        field(100; "No. of Difference Lines"; Integer)
        {
            CalcFormula = Count("BET FN Scan Check Line" WHERE("Document No." = FIELD("Document No."),
                                                         "Has Difference" = CONST(true),
                                                         "Line Type" = CONST(SKU)));
            Caption = 'No. of Difference Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Qty. Expected"; Decimal)
        {
            CalcFormula = Sum("BET FN Scan Check Line"."Qty. Expected" WHERE("Document No." = FIELD("Document No."),
                                                                       "Line Type" = CONST(SKU)));
            Caption = 'Qty. Expected';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Qty. Recorded"; Decimal)
        {
            CalcFormula = Sum("BET FN Scan Check Line"."Qty. Recorded" WHERE("Document No." = FIELD("Document No."),
                                                                       "Line Type" = CONST(SKU)));
            Caption = 'Qty. Recorded';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Qty. Difference"; Decimal)
        {
            CalcFormula = Sum("BET FN Scan Check Line"."Qty. Difference" WHERE("Document No." = FIELD("Document No."),
                                                                         "Line Type" = CONST(SKU)));
            Caption = 'Qty. Difference';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Document Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Document Location Code")));
            Caption = 'Lagerortname Beleg';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "New Document Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("New Document Location Code")));
            Caption = 'Neuer Lagerortname Beleg';
            Editable = false;
            FieldClass = FlowField;
        }
        field(112; "Store Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Store Location Code")));
            Caption = 'Filial-Lagerortname';
            Editable = false;
            FieldClass = FlowField;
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
        if not ScanCheckLine_LT.IsEmpty then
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

        "Creation Date" := CurrentDateTime;
        "Creation User" := UserId;
    end;
}

