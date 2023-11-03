/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079241 "BET FN Price Classification"
{
    Caption = 'Price Classes';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Price Classification";
    LookupPageID = "BET FN Price Classification";
    DataClassification = CustomerContent;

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

            CalcFormula = count("BET FN Price Class Rngs" where("Price Class Code" = field(Code)));
            Caption = 'No. of Price Ranges';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "No. of Low"; Integer)
        {

            CalcFormula = count("BET FN Price Class Rngs" where("Price Class Code" = field(Code),
                                                            "Price Class Sign" = const(low)));
            Caption = 'No. of Low';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(22; "No. of Normal"; Integer)
        {

            CalcFormula = count("BET FN Price Class Rngs" where("Price Class Code" = field(Code),
                                                            "Price Class Sign" = const(middle)));
            Caption = 'No. of Normal';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(23; "No. of High"; Integer)
        {

            CalcFormula = count("BET FN Price Class Rngs" where("Price Class Code" = field(Code),
                                                            "Price Class Sign" = const(high)));
            Caption = 'No. of High';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(24; "No. of Exclusiv"; Integer)
        {

            CalcFormula = count("BET FN Price Class Rngs" where("Price Class Code" = field(Code),
                                                            "Price Class Sign" = const(exclusive)));
            Caption = 'No. of Exclusiv';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(25; "No. of Low Signs"; Integer)
        {

            CalcFormula = count("BET FN Price Class Rngs" where("Price Class Code" = field(Code),
                                                            "Price Class Range Sign" = const(low)));
            Caption = 'No. of Low';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; "No. of Normal Signs"; Integer)
        {

            CalcFormula = count("BET FN Price Class Rngs" where("Price Class Code" = field(Code),
                                                            "Price Class Range Sign" = const(middle)));
            Caption = 'No. of Normal';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "No. of High Signs"; Integer)
        {

            CalcFormula = count("BET FN Price Class Rngs" where("Price Class Code" = field(Code),
                                                            "Price Class Range Sign" = const(high)));
            Caption = 'No. of High';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "No. of Exclusive Signs"; Integer)
        {

            CalcFormula = count("BET FN Price Class Rngs" where("Price Class Code" = field(Code),
                                                            "Price Class Range Sign" = const(exclusive)));
            Caption = 'No. of Exclusive';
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
        PriceClassRanges_LT: Record "BET FN Price Class Rngs";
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

