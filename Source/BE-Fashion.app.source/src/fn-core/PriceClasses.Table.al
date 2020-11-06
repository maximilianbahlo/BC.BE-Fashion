/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079241 "Price Classes"
{
    Caption = 'Price Classes';
    DataCaptionFields = "Code";
    DrillDownPageID = "Price Class";
    LookupPageID = "Price Class";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(5; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(20; "No. of Price Ranges"; Integer)
        {

            CalcFormula = Count ("Price Class Ranges" WHERE("Price Class Code" = FIELD(Code)));
            Caption = 'No. of Price Ranges';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "No. of Low"; Integer)
        {

            CalcFormula = Count ("Price Class Ranges" WHERE("Price Class Code" = FIELD(Code),
                                                            "Price Class Sign" = CONST(low)));
            Caption = 'No. of Low';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "No. of Normal"; Integer)
        {

            CalcFormula = Count ("Price Class Ranges" WHERE("Price Class Code" = FIELD(Code),
                                                            "Price Class Sign" = CONST(middle)));
            Caption = 'No. of Normal';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "No. of High"; Integer)
        {

            CalcFormula = Count ("Price Class Ranges" WHERE("Price Class Code" = FIELD(Code),
                                                            "Price Class Sign" = CONST(high)));
            Caption = 'No. of High';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "No. of Exclusiv"; Integer)
        {

            CalcFormula = Count ("Price Class Ranges" WHERE("Price Class Code" = FIELD(Code),
                                                            "Price Class Sign" = CONST(exclusive)));
            Caption = 'No. of Exclusiv';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PriceClassRanges_LT: Record "Price Class Ranges";
    begin
        PriceClassRanges_LT.SetRange("Price Class Code", Code);
        PriceClassRanges_LT.DeleteAll();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

