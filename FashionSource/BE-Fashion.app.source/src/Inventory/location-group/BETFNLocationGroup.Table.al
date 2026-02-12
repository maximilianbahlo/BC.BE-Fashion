/// <summary>
/// [location-group]
/// Modules: 
/// </summary>
table 5079408 "BET FN Location Group"
{
    // Fashion USC 08.01.2014 - Fkt. GetLocationFilter Rückgabewert von 250 auf 1024 erhöht

    Caption = 'Location Group';
    DrillDownPageId = "BET FN Location Group";
    LookupPageId = "BET FN Location Group";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Location Assigned" = rd,
                      tabledata "Location" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the location group code.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the location group.';
        }
        field(3; "No. of Locations assigned"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Location Assigned" where("Location Group Code" = field(Code)));
            Caption = 'No. of Locations assigned';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of assigned locations.';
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

    /// <summary>
    /// GetLocationFilter.
    /// </summary>
    /// <param name="LocationGroupCode_P">Code[10].</param>
    /// <param name="CompanyName_P">Text.</param>
    /// <returns>Return variable LocationFilter_P of type Text.</returns>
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

