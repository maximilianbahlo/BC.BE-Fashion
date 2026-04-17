table 5079275 "BET FN Loc Attr Filter Buffer"
{
    Caption = 'Location Attributes Filter Buffer';
    ReplicateData = false;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Loc Attr Filter Buffer" = r,
                      tabledata "BET FN Loc Attr Value" = r,
                      tabledata "BET FN Location Attribute" = r;

    fields
    {
        field(1; Attribute; Text[250])
        {
            Caption = 'Attribute';
            DataClassification = SystemMetadata;
            ToolTip = 'Specifies the name of the attribute to filter on.';
            NotBlank = true;
            trigger OnValidate()
            var
                LocationAttribute: Record "BET FN Location Attribute";
            begin
                if not FindLocationAttributeCaseInsensitive(LocationAttribute) then
                    Error(AttributeDoesntExistErr, Attribute);
                CheckForDuplicate();
                AdjustAttributeName(LocationAttribute);
            end;
        }
        field(2; Value; Text[250])
        {
            Caption = 'Value';
            DataClassification = SystemMetadata;
            ToolTip = 'Specifies the value of the filter. You can use single values or filter expressions, such as >,<,>=,<=,|,, and 1..100.';
            trigger OnValidate()
            var
                LocationAttribute: Record "BET FN Location Attribute";
                LocationAttributeValue: Record "BET FN Loc Attr Value";
            begin
                if Value <> '' then
                    if FindLocationAttributeCaseSensitive(LocationAttribute) then
                        if LocationAttribute.Type = LocationAttribute.Type::Option then
                            if FindLocationAttributeValueCaseInsensitive(LocationAttribute, LocationAttributeValue) then
                                AdjustAttributeValue(LocationAttributeValue);
            end;
        }
        field(3; ID; Guid)
        {
            Caption = 'ID';
            DataClassification = SystemMetadata;
        }
    }

    keys
    {
        key(Key1; Attribute)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if IsNullGuid(ID) then
            ID := CreateGuid();
    end;

    var
        AttributeDoesntExistErr: Label 'The location attribute ''%1'' doesn''t exist.', Comment = '%1 - arbitrary name';
        AttributeValueAlreadySpecifiedErr: Label 'You have already specified a value for location attribute ''%1''.', Comment = '%1 - attribute name';

    procedure ValueAssistEdit()
    var
        LocationAttribute: Record "BET FN Location Attribute";
        FilterLocationsAssistEdit: Page "BET FN Filter Loc AssistEdit";
    begin
        if FindLocationAttributeCaseSensitive(LocationAttribute) then
            if LocationAttribute.Type = LocationAttribute.Type::Option then begin
                FilterLocationsAssistEdit.SetRecord(LocationAttribute);
                Value := CopyStr(FilterLocationsAssistEdit.LookupOptionValue(Value), 1, MaxStrLen(Value));
                exit;
            end;

        FilterLocationsAssistEdit.SetTableView(LocationAttribute);
        FilterLocationsAssistEdit.LookupMode(true);
        if FilterLocationsAssistEdit.RunModal() = Action::LookupOK then
            Value := CopyStr(FilterLocationsAssistEdit.GenerateFilter(), 1, MaxStrLen(Value));
    end;

    local procedure FindLocationAttributeCaseSensitive(var LocationAttribute: Record "BET FN Location Attribute"): Boolean
    begin
        LocationAttribute.SetRange(Name, Attribute);
        exit(LocationAttribute.FindFirst());
    end;

    local procedure FindLocationAttributeCaseInsensitive(var LocationAttribute: Record "BET FN Location Attribute"): Boolean
    var
        AttributeName: Text[250];
    begin
        if FindLocationAttributeCaseSensitive(LocationAttribute) then
            exit(true);

        AttributeName := LowerCase(Attribute);
        LocationAttribute.SetRange(Name);
        if LocationAttribute.FindSet() then
            repeat
                if LowerCase(LocationAttribute.Name) = AttributeName then
                    exit(true);
            until LocationAttribute.Next() = 0;

        exit(false);
    end;

    local procedure FindLocationAttributeValueCaseInsensitive(var LocationAttribute: Record "BET FN Location Attribute"; var LocationAttributeValue: Record "BET FN Loc Attr Value"): Boolean
    var
        AttributeValue: Text[250];
    begin
        LocationAttributeValue.SetRange("Attribute ID", LocationAttribute.ID);
        LocationAttributeValue.SetRange(Value, Value);
        if LocationAttributeValue.FindFirst() then
            exit(true);

        LocationAttributeValue.SetRange(Value);
        if LocationAttributeValue.FindSet() then begin
            AttributeValue := LowerCase(Value);
            repeat
                if LowerCase(LocationAttributeValue.Value) = AttributeValue then
                    exit(true);
            until LocationAttributeValue.Next() = 0;
        end;
        exit(false);
    end;

    local procedure CheckForDuplicate()
    var
        TempFilterLocationAttributesBuffer: Record "BET FN Loc Attr Filter Buffer" temporary;
        AttributeName: Text[250];
    begin
        if IsEmpty() then
            exit;
        AttributeName := LowerCase(Attribute);
        TempFilterLocationAttributesBuffer.Copy(Rec, true);
        if TempFilterLocationAttributesBuffer.FindSet() then
            repeat
                if TempFilterLocationAttributesBuffer.ID <> ID then
                    if LowerCase(TempFilterLocationAttributesBuffer.Attribute) = AttributeName then
                        Error(AttributeValueAlreadySpecifiedErr, Attribute);
            until TempFilterLocationAttributesBuffer.Next() = 0;
    end;

    local procedure AdjustAttributeName(var LocationAttribute: Record "BET FN Location Attribute")
    begin
        if Attribute <> LocationAttribute.Name then
            Attribute := LocationAttribute.Name;
    end;

    local procedure AdjustAttributeValue(var LocationAttributeValue: Record "BET FN Loc Attr Value")
    begin
        if Value <> LocationAttributeValue.Value then
            Value := LocationAttributeValue.Value;
    end;
}

