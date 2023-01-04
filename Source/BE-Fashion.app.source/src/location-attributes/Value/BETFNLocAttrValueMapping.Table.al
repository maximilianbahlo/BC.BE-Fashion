table 5079270 "BET FN Loc Attr Value Mapping"
{
    Caption = 'Location Attribute Value Mapping';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            DataClassification = CustomerContent;
        }
        field(2; Code; Code[10])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
        }
        field(3; "Location Attribute ID"; Integer)
        {
            Caption = 'Location Attribute ID';
            TableRelation = "BET FN Location Attribute";
            DataClassification = CustomerContent;
        }
        field(4; "Location Attribute Value ID"; Integer)
        {
            Caption = 'Location Attribute Value ID';
            TableRelation = "BET FN Loc Attr Value".ID;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Table ID", Code, "Location Attribute ID")
        {
            Clustered = true;
        }
        key(Key2; "Location Attribute ID", "Location Attribute Value ID")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        LocationAttribute: Record "BET FN Location Attribute";
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeOnDelete(Rec, IsHandled);
        if IsHandled then
            exit;

        LocationAttribute.Get("Location Attribute ID");
        if LocationAttribute.Type = LocationAttribute.Type::Option then
            exit;

        if not LocationAttributeValue.Get("Location Attribute ID", "Location Attribute Value ID") then
            exit;

        LocationAttributeValueMapping.SetRange("Location Attribute ID", "Location Attribute ID");
        LocationAttributeValueMapping.SetRange("Location Attribute Value ID", "Location Attribute Value ID");
        if LocationAttributeValueMapping.Count <> 1 then
            exit;

        LocationAttributeValueMapping := Rec;
        if LocationAttributeValueMapping.Find() then
            LocationAttributeValue.Delete();
    end;

    trigger OnInsert()
    var
        LocationAttributeValue: Record "BET FN Location Attribute";
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        RecRef.Open("Table ID");
        FieldRef := RecRef.Field(1);
        FieldRef.SetRange(Code);
        RecRef.FindFirst();

        if "Location Attribute Value ID" <> 0 then
            LocationAttributeValue.Get("Location Attribute ID", "Location Attribute Value ID");
    end;

    /// <summary>
    /// Rename Mapping enties for a Locaion if OnRename trigger runs from Location Table.
    /// </summary>
    /// <param name="PrevNo">xRec of Location Code</param>
    /// <param name="NewNo">Rec of Location Code</param>
    procedure RenameLocationAttributeValueMapping(PrevNo: Code[10]; NewNo: Code[10])
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        SetRange("Table ID", Database::Location);
        SetRange(Code, PrevNo);
        if FindSet() then
            repeat
                LocationAttributeValueMapping := Rec;
                LocationAttributeValueMapping.Rename("Table ID", NewNo, "Location Attribute ID");
            until Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnDelete(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; var IsHandled: Boolean)
    begin
    end;
}

