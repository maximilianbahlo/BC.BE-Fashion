/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079248 "BET FN Gratification Line"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Gratification Line';
    DataCaptionFields = "Document No.";
    DrillDownPageID = "BET FN Gratification Lns Subp";
    LookupPageID = "BET FN Gratification Lns Subp";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Gratification Header";
        }
        field(2; "Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            TableRelation = Contact;
        }
        field(3; "Gratification Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Gratification Amount (LCY)';

            trigger OnValidate()
            begin
                "Gratification %" := Round("Gratification Amount (LCY)" / "Sales (LCY)" * 100);
                SelectDetailLinesForModification(Rec, "Gratification %");
            end;
        }
        field(4; "Sales (LCY)"; Decimal)
        {

            AutoFormatType = 2;
            CalcFormula = Sum("BET FN Gratification Dtl Lns"."Sales (LCY)" WHERE("Document No." = FIELD("Document No."),
                                                                                "Contact No." = FIELD("Contact No.")));
            Caption = 'Sales (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Gratification %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gratification %';

            trigger OnValidate()
            begin
                "Gratification Amount (LCY)" := Round("Sales (LCY)" * "Gratification %" / 100);
                SelectDetailLinesForModification(Rec, "Gratification %");
            end;
        }
        field(6; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(10; Name; Text[100])
        {

            CalcFormula = Lookup(Contact.Name WHERE("No." = FIELD("Contact No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; City; Text[30])
        {

            CalcFormula = Lookup(Contact.City WHERE("No." = FIELD("Contact No.")));
            Caption = 'City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "No. of Detail Lines"; Integer)
        {

            CalcFormula = Count("BET FN Gratification Dtl Lns" WHERE("Document No." = FIELD("Document No."),
                                                                    "Contact No." = FIELD("Contact No.")));
            Caption = 'Nos. Entries';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Released,Posted';
            OptionMembers = Open,Released,Posted;
        }
        field(27; "Calculated Gratification %"; Decimal)
        {

            CalcFormula = Average("BET FN Gratification Dtl Lns"."Gratification %" WHERE("Document No." = FIELD("Document No."),
                                                                                        "Contact No." = FIELD("Contact No.")));
            Caption = 'Calculated Gratification %';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Calculated Grat. Amount (LCY)"; Decimal)
        {

            CalcFormula = Sum("BET FN Gratification Dtl Lns"."Gratification Amount (LCY)" WHERE("Document No." = FIELD("Document No."),
                                                                                               "Contact No." = FIELD("Contact No.")));
            Caption = 'Calculated Grat. Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(29; "Given Gratification (Expected)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Given Gratification (Expected)';
        }
        field(30; "Given Gratification (Actual)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Given Gratification (Actual)';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Contact No.")
        {
            Clustered = true;
            SumIndexFields = "Gratification Amount (LCY)";
        }
        key(Key2; "Contact No.", "Creation Date")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Document No.", "Gratification Amount (LCY)")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
    begin
        TestField(Status, Status::Open);

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetRange("Document No.", "Document No.");
        GratificationDetailLines_LT.SetRange("Contact No.", "Contact No.");
        if not GratificationDetailLines_LT.IsEmpty() then
            GratificationDetailLines_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        TestField(Status, Status::Open);
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;


    procedure SelectDetailLinesForModification(GratificationLine_PT: Record "BET FN Gratification Line"; Gratification_P: Decimal)
    var
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
        GratificationMgt_LC: Codeunit "BET FN Gratification Mgt";
    begin
        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetCurrentKey("Document No.", "Contact No.");
        GratificationDetailLines_LT.SetRange("Document No.", GratificationLine_PT."Document No.");
        GratificationDetailLines_LT.SetRange("Contact No.", GratificationLine_PT."Contact No.");
        if not GratificationDetailLines_LT.IsEmpty() then begin
            GratificationDetailLines_LT.ModifyAll("Gratification %", 0);
            GratificationDetailLines_LT.ModifyAll("Gratification Amount (LCY)", 0);
            GratificationMgt_LC.WriteGratificationInDetailLines(GratificationDetailLines_LT, Gratification_P);
        end;
    end;
}

