table 5079225 "BET FN Loc Attr Value"
{
    Caption = 'Location Attribute Value';
    DataCaptionFields = Value;
    LookupPageId = "BET FN Loc Attr Values";
    DrillDownPageId = "BET FN Loc Attr Values";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Loc Attr Val Trans" = rd,
                      tabledata "BET FN Loc Attr Value" = r,
                      tabledata "BET FN Loc Attr Value Mapping" = rd,
                      tabledata "BET FN Location Attr Category" = r,
                      tabledata "BET FN Location Attribute" = r,
                      tabledata "Transformation Rule" = r;

    fields
    {
        field(1; "Attribute ID"; Integer)
        {
            Caption = 'Attribute ID';
            NotBlank = true;
            TableRelation = "BET FN Location Attribute".ID where(Blocked = const(false));
        }
        field(2; ID; Integer)
        {
            AutoIncrement = true;
            Caption = 'ID';
        }
        field(3; "Attribute Name"; Text[250])
        {
            Caption = 'Attribute Name';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = lookup("BET FN Location Attribute".Name where(ID = field("Attribute ID")));
            ToolTip = 'Specifies the name of the location attribute.';
        }
        field(4; Value; Text[250])
        {
            Caption = 'Value';
            ToolTip = 'Specifies the value of the location attribute.';
            trigger OnValidate()
            var
                LocationAttribute: Record "BET FN Location Attribute";
                ConfirmManagement: Codeunit "Confirm Management";
            begin
                if xRec.Value = Value then
                    exit;

                TestField(Value);
                if HasBeenUsed() then
                    if not ConfirmManagement.GetResponse(RenameUsedAttributeValueQst, false) then
                        Error('');

                CheckValueUniqueness(Rec, Value);
                DeleteTranslationsConditionally(xRec, Value);

                LocationAttribute.Get("Attribute ID");
                if LocationAttribute.Type = LocationAttribute.Type::Decimal then
                    Evaluate("Numeric Value", Value);
                if LocationAttribute.Type = LocationAttribute.Type::Integer then
                    Evaluate("Numeric Value", Value);
                if LocationAttribute.Type = LocationAttribute.Type::Date then
                    Evaluate("Date Value", Value);


            end;
        }
        field(10; "Numeric Value"; Decimal)
        {
            BlankZero = true;
            Caption = 'Numeric Value';

            trigger OnValidate()
            begin
                if xRec."Numeric Value" = "Numeric Value" then
                    exit;

                Validate(Value, Format("Numeric Value", 0, 9));
            end;
        }
        field(11; "Date Value"; Date)
        {
            Caption = 'Date Value';
            trigger OnValidate()
            begin
                if xRec."Date Value" = "Date Value" then
                    exit;

                Validate(Value, Format("Date Value"));
            end;
        }
        field(13; "Code Value"; Code[20])
        {
            Caption = 'Code Value';

            trigger OnValidate()
            begin
                if xRec."Code Value" = "Code Value" then
                    exit;

                Validate(Value, Format("Code Value"));
            end;
        }

        field(20; Blocked; Boolean)
        {
            Caption = 'Blocked';
            ToolTip = 'Specifies that the attribute value cannot be assigned to an location. Locations to which the attribute value is already assigned are not affected.';
        }
    }

    keys
    {
        key(Key1; "Attribute ID", ID)
        {
            Clustered = true;
        }
        key(Key2; Value)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Value)
        {
        }
        fieldgroup(Brick; "Attribute Name", Value)
        {
        }
    }

    trigger OnDelete()
    var
        LocationAttrValueTranslation: Record "BET FN Loc Attr Val Trans";
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if HasBeenUsed() then
            if not ConfirmManagement.GetResponse(DeleteUsedAttributeValueQst, false) then
                Error('');
        LocationAttributeValueMapping.SetRange("Location Attribute ID", "Attribute ID");
        LocationAttributeValueMapping.SetRange("Location Attribute Value ID", ID);
        LocationAttributeValueMapping.DeleteAll();

        LocationAttrValueTranslation.SetRange("Attribute ID", "Attribute ID");
        LocationAttrValueTranslation.SetRange(ID, ID);
        LocationAttrValueTranslation.DeleteAll();
    end;

    var
        TransformationRule: Record "Transformation Rule";
        DeleteUsedAttributeValueQst: Label 'This location attribute value has been assigned to at least one location.\\Are you sure you want to delete it?';
        NameAlreadyExistsErr: Label 'The location attribute value with value ''%1'' already exists.', Comment = '%1 - arbitrary name';
        RenameUsedAttributeValueQst: Label 'This location attribute value has been assigned to at least one location.\\Are you sure you want to rename it?';
        ReuseValueTranslationsQst: Label 'There are translations for location attribute value ''%1''.\\Do you want to reuse these translations for the new value ''%2''?', Comment = '%1 - arbitrary name,%2 - arbitrary name';

    #region [Attribute Translation]
    procedure GetAttributeNameInCurrentLanguage(): Text[250]
    var
        LocationAttribute: Record "BET FN Location Attribute";
    begin
        if LocationAttribute.Get("Attribute ID") then
            exit(LocationAttribute.GetNameInCurrentLanguage());
        exit('');
    end;

    procedure GetValueInCurrentLanguage(): Text
    var
        ValueTxt: Text;
    begin
        ValueTxt := GetValueInCurrentLanguageWithoutUnitOfMeasure();
        exit(ValueTxt);
    end;

    procedure GetValueInCurrentLanguageWithoutUnitOfMeasure(): Text[250]
    var
        LocationAttribute: Record "BET FN Location Attribute";
    begin
        if LocationAttribute.Get("Attribute ID") then
            case LocationAttribute.Type of
                LocationAttribute.Type::Option:
                    exit(GetTranslatedName(GlobalLanguage()));
                LocationAttribute.Type::Text:
                    exit(Value);
                LocationAttribute.Type::Integer:
                    if Value <> '' then
                        exit(Format(Value));
                LocationAttribute.Type::Decimal:
                    if Value <> '' then
                        exit(Format("Numeric Value"));
                LocationAttribute.Type::Date:
                    exit(Format("Date Value"));
                else begin
                    OnGetValueInCurrentLanguage(LocationAttribute, Rec);
                    exit(Value);
                end;
            end;
        exit('');
    end;

    procedure GetTranslatedName(LanguageID: Integer): Text[250]
    var
        Language: Codeunit Language;
        LanguageCode: Code[10];
    begin
        LanguageCode := Language.GetLanguageCode(LanguageID);
        if LanguageCode <> '' then
            exit(GetTranslatedNameByLanguageCode(LanguageCode));
        exit(Value);
    end;

    procedure GetTranslatedNameByLanguageCode(LanguageCode: Code[10]): Text[250]
    var
        LocationAttrValueTranslation: Record "BET FN Loc Attr Val Trans";
    begin
        if not LocationAttrValueTranslation.Get("Attribute ID", ID, LanguageCode) then
            exit(Value);
        exit(LocationAttrValueTranslation.Name);
    end;

    local procedure DeleteTranslationsConditionally(LocationAttributeValue: Record "BET FN Loc Attr Value"; NameToCheck: Text[250])
    var
        LocationAttrValueTranslation: Record "BET FN Loc Attr Val Trans";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if (LocationAttributeValue.Value <> '') and (LocationAttributeValue.Value <> NameToCheck) then begin
            LocationAttrValueTranslation.SetRange("Attribute ID", "Attribute ID");
            LocationAttrValueTranslation.SetRange(ID, ID);
            if not LocationAttrValueTranslation.IsEmpty() then
                if not ConfirmManagement.GetResponse(StrSubstNo(ReuseValueTranslationsQst, LocationAttributeValue.Value, NameToCheck), false) then
                    LocationAttrValueTranslation.DeleteAll();
        end;
    end;
    #endregion [Attribute Translation]

    // not needed?
    // procedure LookupAttributeValue(AttributeID: Integer; var AttributeValueID: Integer)
    // var
    //     LocationAttributeValue: Record "BET FN Loc Attr Value";
    //     LocationAttributeValues: Page "BET FN Loc Attr Values";
    // begin
    //     LocationAttributeValue.SetRange("Attribute ID", AttributeID);
    //     LocationAttributeValues.LookupMode := true;
    //     LocationAttributeValues.SetTableView(LocationAttributeValue);
    //     if LocationAttributeValue.Get(AttributeID, AttributeValueID) then
    //         LocationAttributeValues.SetRecord(LocationAttributeValue);
    //     if LocationAttributeValues.RunModal = Action::LookupOK then begin
    //         LocationAttributeValues.GetRecord(LocationAttributeValue);
    //         AttributeValueID := LocationAttributeValue.ID;
    //     end;
    // end;

    /// <summary>
    /// Checks whether the value is unique. 
    /// </summary>
    /// <param name="LocationAttributeValue">Record of "BET FN LOC Attr Value</param>
    /// <param name="NameToCheck">The name of the Record to be tested</param>
    local procedure CheckValueUniqueness(LocationAttributeValue: Record "BET FN Loc Attr Value"; NameToCheck: Text[250])
    begin
        LocationAttributeValue.SetRange("Attribute ID", "Attribute ID");
        LocationAttributeValue.SetFilter(ID, '<>%1', LocationAttributeValue.ID);
        LocationAttributeValue.SetRange(Value, NameToCheck);
        if not LocationAttributeValue.IsEmpty() then
            Error(NameAlreadyExistsErr, NameToCheck);
    end;

    /// <summary>
    ///  Checks whether the value is being used in an attribute.
    /// </summary>
    /// <returns>True if value is being used</returns>
    procedure HasBeenUsed() AttributeHasBeenUsed: Boolean
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        LocationAttributeValueMapping.SetRange("Location Attribute ID", "Attribute ID");
        LocationAttributeValueMapping.SetRange("Location Attribute Value ID", ID);
        AttributeHasBeenUsed := not LocationAttributeValueMapping.IsEmpty();
        OnAfterHasBeenUsed(Rec, AttributeHasBeenUsed);
        exit(AttributeHasBeenUsed);
    end;

    /// <summary>
    /// Set the filter for the Values.
    /// </summary>
    /// <param name="LocationAttribute">Record of "BET FN Location Attribute"</param>
    /// <param name="FilterText"></param>
    procedure SetValueFilter(var LocationAttribute: Record "BET FN Location Attribute"; FilterText: Text)
    var
        IndexOfOrCondition: Integer;
    begin
        SetRange("Numeric Value");
        SetRange(Value);

        if (LocationAttribute.Type = LocationAttribute.Type::Decimal) or (LocationAttribute.Type = LocationAttribute.Type::Integer) then begin
            SetFilter("Numeric Value", FilterText);
            exit;
        end;

        if LocationAttribute.Type = LocationAttribute.Type::Text then
            if (StrPos(FilterText, '*') = 0) and (StrPos(FilterText, '''') = 0) then begin
                FilterText := StrSubstNo('@*%1*', LowerCase(FilterText));
                IndexOfOrCondition := StrPos(FilterText, '|');
                if IndexOfOrCondition > 0 then begin
                    TransformationRule.Init();
                    TransformationRule."Find Value" := '|';
                    TransformationRule."Replace Value" := '*|@*';
                    TransformationRule."Transformation Type" := TransformationRule."Transformation Type"::Replace;
                    FilterText := TransformationRule.TransformText(FilterText);
                end
            end;
        SetFilter(Value, FilterText);
    end;

    local procedure AttributeExists(AttributeID: Integer) AttribExist: Boolean
    begin
        SetRange("Attribute ID", AttributeID);
        AttribExist := not IsEmpty();
        Reset();
    end;

    #region [Attribute Factbox]
    /// <summary>
    /// Build the entries for the location attribute Factbox for a specific Location.
    /// </summary>
    /// <param name="KeyValue">Code of the Location</param>
    procedure LoadLocationAttributesFactBoxData(KeyValue: Code[20])
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        Reset();
        DeleteAll();
        LocationAttributeValueMapping.SetRange("Table ID", Database::Location);
        LocationAttributeValueMapping.SetRange(Code, KeyValue);
        if LocationAttributeValueMapping.FindSet() then
            repeat
                if LocationAttributeValue.Get(LocationAttributeValueMapping."Location Attribute ID", LocationAttributeValueMapping."Location Attribute Value ID") then begin
                    TransferFields(LocationAttributeValue);
                    OnLoadLocationAttributesFactBoxDataOnBeforeInsert(LocationAttributeValueMapping, Rec);
                    Insert();
                end
            until LocationAttributeValueMapping.Next() = 0;
    end;

    procedure LoadCategoryAttributesFactBoxData(CategoryCode: Code[20])
    var
        LocationCategory: Record "BET FN Location Attr Category";
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        Reset();
        DeleteAll();
        if CategoryCode = '' then
            exit;
        LocationAttributeValueMapping.SetRange("Table ID", Database::"BET FN Location Attr Category");
        repeat
            LocationAttributeValueMapping.SetRange(Code, CategoryCode);
            if LocationAttributeValueMapping.FindSet() then
                repeat
                    if LocationAttributeValue.Get(LocationAttributeValueMapping."Location Attribute ID", LocationAttributeValueMapping."Location Attribute Value ID") then
                        if not AttributeExists(LocationAttributeValue."Attribute ID") then begin
                            TransferFields(LocationAttributeValue);
                            OnLoadLocationAttributesFactBoxDataOnBeforeInsert(LocationAttributeValueMapping, Rec);
                            Insert();
                        end;
                until LocationAttributeValueMapping.Next() = 0;
            if LocationCategory.Get(CategoryCode) then
                CategoryCode := LocationCategory."Parent Category"
            else
                CategoryCode := '';
        until CategoryCode = '';
    end;
    #endregion [Attribute Factbox]



    [IntegrationEvent(false, false)]
    local procedure OnAfterHasBeenUsed(LocationAttributeValue: Record "BET FN Loc Attr Value"; var AttributeHasBeenUsed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetValueInCurrentLanguage(LocationAttribute: Record "BET FN Location Attribute"; var LocationAttributeValue: Record "BET FN Loc Attr Value")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLoadLocationAttributesFactBoxDataOnBeforeInsert(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; var LocationAttributeValue: Record "BET FN Loc Attr Value")
    begin
    end;
}

