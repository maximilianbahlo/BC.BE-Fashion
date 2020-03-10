table 5079321 "Printjob Item"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Printjob Item';
    DataCaptionFields = "Document No.", "Item No.";
    DrillDownPageID = "Printjob Item";
    LookupPageID = "Printjob Item";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = Printjob;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            Editable = false;
        }
        field(4; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
        }
        field(5; Done; Boolean)
        {
            Caption = 'Done';
        }
        field(6; Sequence; Integer)
        {
            Caption = 'Sequence';
        }
        field(7; "No. of Labels"; Decimal)
        {
            CalcFormula = Sum ("Printjob Entry".Quantity WHERE("Document No." = FIELD("Document No."),
                                                               "Item No." = FIELD("Item No.")));
            Caption = 'No. of Labels';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Yet To Print"; Decimal)
        {
            CalcFormula = Sum ("Printjob Entry".Quantity WHERE("Document No." = FIELD("Document No."),
                                                               "Item No." = FIELD("Item No."),
                                                               Printed = CONST(0)));
            Caption = 'Yet To Print';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; Date; Date)
        {
            Caption = 'Date';
        }
        field(101; "Weighting Base"; Decimal)
        {
            Caption = 'Weighting Base';
        }
        field(102; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", Done, "Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PrintjobEntry_LT: Record "Printjob Entry";
    begin
        PrintjobEntry_LT.Reset();
        PrintjobEntry_LT.SetRange("Document No.", "Document No.");
        PrintjobEntry_LT.SetRange("Item No.", "Item No.");
        if not PrintjobEntry_LT.IsEmpty() then
            PrintjobEntry_LT.DeleteAll(true);
    end;
}

