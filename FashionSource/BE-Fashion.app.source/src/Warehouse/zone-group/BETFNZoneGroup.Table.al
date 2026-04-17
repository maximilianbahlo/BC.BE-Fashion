/// <summary>
/// [zone-group]
/// Modules: 
/// </summary>
table 5232654 "BET FN Zone Group"
{
    Caption = 'Zone Group';
    DrillDownPageId = "BET FN Zone Group";
    LookupPageId = "BET FN Zone Group";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Zone Assigned" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "No. of Zones assigned"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Zone Assigned" where("Zone Group" = field(Code)));
            Caption = 'No. of Zones assigned';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. of Zones assigned.';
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

    /// <summary>
    /// GetZoneFilter.
    /// </summary>
    /// <param name="ZoneGroupCode_P">Code[10].</param>
    /// <param name="CompanyName_P">Text[30].</param>
    /// <returns>Return variable ZoneFilter_P of type Text[250].</returns>
    procedure GetZoneFilter(ZoneGroupCode_P: Code[10]; CompanyName_P: Text[30]) ZoneFilter_P: Text[250]
    var
        ZoneAssigned_LT: Record "BET FN Zone Assigned";
        TextTxt: Label '%1|%2', Comment = '%1 %2';
    begin
        ZoneAssigned_LT.Reset();

        if CompanyName_P <> '' then
            ZoneAssigned_LT.ChangeCompany(CompanyName_P);

        ZoneAssigned_LT.SetRange("Zone Group", ZoneGroupCode_P);
        if ZoneAssigned_LT.Find('-') then
            repeat
                if ZoneFilter_P = '' then
                    ZoneFilter_P := ZoneAssigned_LT."Zone Code"
                else
                    ZoneFilter_P := StrSubstNo(TextTxt, ZoneFilter_P, ZoneAssigned_LT."Zone Code");
            until (ZoneAssigned_LT.Next() = 0) or
              (StrLen(StrSubstNo(TextTxt, ZoneFilter_P, ZoneAssigned_LT."Zone Code")) > MaxStrLen(ZoneFilter_P));
    end;
}

