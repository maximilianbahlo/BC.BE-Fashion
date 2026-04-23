table 5079270 "BET FN Loc Attr Value Mapping"
{
    Caption = 'Location Attribute Value Mapping';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Loc Attr Value" = rd,
                      tabledata "BET FN Loc Attr Value Mapping" = rm,
                      tabledata "BET FN Location Attribute" = r;

    fields
    {
        field(1; "Table ID"; Integer)
        {
            Caption = 'Table ID';
        }
        field(2; Code; Code[10])
        {
            Caption = 'No.';
        }
        field(3; "Location Attribute ID"; Integer)
        {
            Caption = 'Location Attribute ID';
            TableRelation = "BET FN Location Attribute";
        }
        field(4; "Location Attribute Value ID"; Integer)
        {
            Caption = 'Location Attribute Value ID';
            TableRelation = "BET FN Loc Attr Value".ID;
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
        BETFNLocationAttribute: Record "BET FN Location Attribute";
        BETFNLocAttrValue: Record "BET FN Loc Attr Value";
        BETFNLocAttrValueMapping: Record "BET FN Loc Attr Value Mapping";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeOnDelete(Rec, IsHandled);
        if IsHandled then
            exit;

        BETFNLocationAttribute.Get("Location Attribute ID");
        if BETFNLocationAttribute.Type = BETFNLocationAttribute.Type::Option then
            exit;

        if not BETFNLocAttrValue.Get("Location Attribute ID", "Location Attribute Value ID") then
            exit;

        BETFNLocAttrValueMapping.SetRange("Location Attribute ID", "Location Attribute ID");
        BETFNLocAttrValueMapping.SetRange("Location Attribute Value ID", "Location Attribute Value ID");
        if BETFNLocAttrValueMapping.Count() <> 1 then
            exit;

        BETFNLocAttrValueMapping := Rec;
        if not BETFNLocAttrValueMapping.IsEmpty() then
            BETFNLocAttrValue.Delete();
    end;

    trigger OnInsert()
    var
        BETFNLocAttrValue: Record "BET FN Loc Attr Value";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
    begin
        RecordRef.Open("Table ID");
        FieldRef := RecordRef.Field(1);
        FieldRef.SetRange(Code);
        RecordRef.FindFirst();

        if "Location Attribute Value ID" <> 0 then
            BETFNLocAttrValue.Get("Location Attribute ID", "Location Attribute Value ID");
    end;

    /// <summary>
    /// Rename Mapping enties for a Locaion if OnRename trigger runs from Location Table.
    /// </summary>
    /// <param name="PrevNo">xRec of Location Code</param>
    /// <param name="NewNo">Rec of Location Code</param>
    procedure RenameLocationAttributeValueMapping(PrevNo: Code[10]; NewNo: Code[10])
    var
        BETFNLocAttrValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        SetRange("Table ID", Database::Location);
        SetRange(Code, PrevNo);
        if FindSet() then
            repeat
                BETFNLocAttrValueMapping := Rec;
                BETFNLocAttrValueMapping.Rename("Table ID", NewNo, "Location Attribute ID");
            until Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnDelete(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; var IsHandled: Boolean)
    begin
    end;
}

