/// <summary>
/// [zone-group]
/// Modules: 
/// </summary>
table 5232654 "BET FN Zone Group"
{
    Caption = 'Zone Group';
    DrillDownPageID = "BET FN Zone Group";
    LookupPageID = "BET FN Zone Group";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. of Zones assigned"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN Zone Assigned" WHERE("Zone Group" = FIELD(Code)));
            Caption = 'No. of Zones assigned';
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

    procedure GetZoneFilter(ZoneGroupCode_P: Code[10]; CompanyName_P: Text[30]) ZoneFilter_P: Text[250]
    var
        ZoneAssigned_LT: Record "BET FN Zone Assigned";
        TextTxt: Label '%1|%2', Comment = '%1 %2';
    begin
        ZoneAssigned_LT.Reset();

        if CompanyName_P <> '' then
            ZoneAssigned_LT.ChangeCompany(CompanyName_P);

        ZoneAssigned_LT.SetRange("Zone Group", ZoneGroupCode_P);
        if ZoneAssigned_LT.Find('-') then begin
            repeat
                if ZoneFilter_P = '' then
                    ZoneFilter_P := ZoneAssigned_LT."Zone Code"
                else
                    ZoneFilter_P := StrSubstNo(TextTxt, ZoneFilter_P, ZoneAssigned_LT."Zone Code");
            until (ZoneAssigned_LT.Next() = 0) or
              (StrLen(StrSubstNo(TextTxt, ZoneFilter_P, ZoneAssigned_LT."Zone Code")) > MaxStrLen(ZoneFilter_P));
        end;
    end;
}

