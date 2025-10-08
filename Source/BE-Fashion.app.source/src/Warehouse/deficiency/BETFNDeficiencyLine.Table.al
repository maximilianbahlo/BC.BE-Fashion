/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594091 "BET FN Deficiency Line"
{
    Caption = 'Deficiency Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Deficiency Header" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Headline,Task';
            OptionMembers = Headline,Task;
        }
        field(4; "Task No."; Code[10])
        {
            Caption = 'Task No.';
            TableRelation = "BET FN Deficiency Task";
        }
        field(5; Description; Text[80])
        {
            Caption = 'Description';
            Editable = false;
            ToolTip = 'Specifies the Description.';
        }
        field(6; Fault; Boolean)
        {
            Caption = 'Fault';
            ToolTip = 'Specifies the Fault.';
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
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                UpdateAmount();
            end;
        }
        field(8; "Unit Price (LCY)"; Decimal)
        {
            Caption = 'Unit Price (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Unit Price (LCY).';
            trigger OnValidate()
            begin
                UpdateAmount();
            end;
        }
        field(9; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(11; "Amount (LCY)"; Decimal)
        {
            Caption = 'Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(12; "Description 2"; Text[80])
        {
            Caption = 'Description 2';
            Editable = false;
            ToolTip = 'Specifies the Description 2.';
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

