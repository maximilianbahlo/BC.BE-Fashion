/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594091 "BET FN Deficiency Line"
{
    Caption = 'Deficiency Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Headline,Task';
            OptionMembers = Headline,Task;
        }
        field(4; "Task No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Task No.';
            TableRelation = "BET FN Deficiency Task";
        }
        field(5; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Editable = false;
        }
        field(6; Fault; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Fault';

            trigger OnValidate()
            begin
                TestStatusOpen();
                if Type = Type::Headline then
                    Fault := false;

                UpdateAmount();
            end;
        }
        field(7; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                TestStatusOpen();
                UpdateAmount();
            end;
        }
        field(8; "Unit Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price (LCY)';
            Editable = false;

            trigger OnValidate()
            begin
                UpdateAmount();
            end;
        }
        field(9; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
        }
        field(11; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY)';
            Editable = false;
        }
        field(12; "Description 2"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestStatusOpen();
    end;

    trigger OnInsert()
    begin
        TestStatusOpen();
    end;

    trigger OnModify()
    begin
        TestStatusOpen();
    end;

    var
        BETFNDeficiencyHeader: Record "BET FN Deficiency Header";

    local procedure GetDeficiencyHeader()
    begin
        TestField("Document No.");
        if "Document No." <> BETFNDeficiencyHeader."No." then
            BETFNDeficiencyHeader.Get("Document No.");
    end;

    procedure UpdateAmount()
    begin
        if Type <> Type::Task then
            exit;

        if Fault then
            "Amount (LCY)" := "Unit Price (LCY)" * Quantity
        else
            "Amount (LCY)" := 0;
    end;

    procedure TestStatusOpen()
    begin
        TestField("Document No.");
        GetDeficiencyHeader();
        BETFNDeficiencyHeader.TestField(Status, BETFNDeficiencyHeader.Status::Open);
    end;
}

