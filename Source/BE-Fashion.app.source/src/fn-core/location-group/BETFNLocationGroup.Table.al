/// <summary>
/// [location-group]
/// Modules: 
/// </summary>
table 5079408 "BET FN Location Group"
{
    // Fashion USC 08.01.2014 - Fkt. GetLocationFilter Rückgabewert von 250 auf 1024 erhöht

    Caption = 'Location Group';
    DrillDownPageID = "BET FN Location Group";
    LookupPageID = "BET FN Location Group";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. of Locations assigned"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN Location Assigned" WHERE("Location Group Code" = FIELD(Code)));
            Caption = 'No. of Locations assigned';
            Description = 'BEDAV USC 14.07.14';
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
        LocationAssigned_LT: Record "BET FN Location Assigned";
    begin
        LocationAssigned_LT.Reset();
        LocationAssigned_LT.SetRange("Location Group Code", Code);
        LocationAssigned_LT.DeleteAll(true);
    end;

    procedure GetLocationFilter(LocationGroupCode_P: Code[10]; CompanyName_P: Text) LocationFilter_P: Text
    var
        LocationAssigned_LT: Record "BET FN Location Assigned";
        Location_LT: Record Location;
    begin
        // Fashion USC 08.01.2014 - Länge Rückgabewert von 250 auf 1024 erhöht
        LocationAssigned_LT.Reset();

        if CompanyName_P <> '' then
            LocationAssigned_LT.ChangeCompany(CompanyName_P);

        LocationAssigned_LT.SetRange("Location Group Code", LocationGroupCode_P);
        if LocationAssigned_LT.Find('-') then
            // Fashion USC 08.01.2014... Typüberlauf bei zu großem Filter provozieren, sonst ist Filterausdruck falsch
            repeat
                if Location_LT.Get(LocationAssigned_LT."Location Code") then
                    if LocationFilter_P = '' then
                        LocationFilter_P := LocationAssigned_LT."Location Code"
                    else
                        LocationFilter_P := LocationFilter_P + '|' + LocationAssigned_LT."Location Code";  // STRSUBSTNO fkt. nicht bei >250 Zeichen
            until (LocationAssigned_LT.Next() = 0);
    end;
}

