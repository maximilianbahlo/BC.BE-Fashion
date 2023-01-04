table 5079271 "BET FN Loc Attr Value Select"
{
    Caption = 'Location Attribute Value Selection';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Attribute Name"; Text[250])
        {
            Caption = 'Attribute Name';
            NotBlank = true;
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                LocationAttribute: Record "BET FN Location Attribute";
            begin
                FindLocationAttributeCaseInsensitive(LocationAttribute);
                CheckForDuplicate();
                CheckIfBlocked(LocationAttribute);
                AdjustAttributeName(LocationAttribute);
                ValidateChangedAttribute(LocationAttribute);
            end;
        }
        field(2; Value; Text[250])
        {
            Caption = 'Value';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                LocationAttributeValue: Record "BET FN Loc Attr Value";
                LocationAttribute: Record "BET FN Location Attribute";
                DecimalValue: Decimal;
                IntegerValue: Integer;
                DateValue: Date;
                CodeValue: Code[20];
            begin
                if Value = '' then
                    exit;

                LocationAttribute.Get("Attribute ID");
                if FindLocationAttributeValueCaseSensitive(LocationAttributeValue) then
                    CheckIfValueBlocked(LocationAttributeValue);

                case "Attribute Type" of
                    "Attribute Type"::Option:
                        begin
                            if LocationAttributeValue.Value = '' then begin
                                if not FindLocationAttributeValueCaseInsensitive(LocationAttributeValue) then
                                    Error(AttributeValueDoesntExistErr, Value);
                                CheckIfValueBlocked(LocationAttributeValue);
                            end;
                            AdjustAttributeValue(LocationAttributeValue);
                        end;
                // "Attribute Type"::Decimal:
                //     ValidateType(DecimalValue, Value, LocationAttribute);
                // "Attribute Type"::Integer:
                //     ValidateType(IntegerValue, Value, LocationAttribute);
                // "Attribute Type"::Date:
                //     ValidateType(DateValue, Value, LocationAttribute);
                end;
            end;
        }
        field(3; "Attribute ID"; Integer)
        {
            Caption = 'Attribute ID';
            DataClassification = CustomerContent;
        }
        field(6; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }
        field(7; "Attribute Type"; Enum "BET FN Loc Attr Field Type")
        {
            Caption = 'Attribute Type';
            DataClassification = CustomerContent;
        }
        field(8; "Inherited-From Table ID"; Integer)
        {
            Caption = 'Inherited-From Table ID';
            DataClassification = CustomerContent;
        }
        field(9; "Inherited-From Key Value"; Code[20])
        {
            Caption = 'Inherited-From Key Value';
            DataClassification = CustomerContent;
        }
        field(10; "Inheritance Level"; Integer)
        {
            Caption = 'Inheritance Level';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Attribute Name")
        {
            Clustered = true;
        }
        key(Key2; "Inheritance Level", "Attribute Name")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Attribute ID")
        {
        }
        fieldgroup(Brick; "Attribute Name", Value)
        {
        }
    }

    var
        AttributeDoesntExistErr: Label 'The location attribute ''%1'' doesn''t exist.', Comment = '%1 - arbitrary name';
        AttributeBlockedErr: Label 'The location attribute ''%1'' is blocked.', Comment = '%1 - arbitrary name';
        AttributeValueBlockedErr: Label 'The location attribute value ''%1'' is blocked.', Comment = '%1 - arbitrary name';
        AttributeValueDoesntExistErr: Label 'The location attribute value ''%1'' doesn''t exist.', Comment = '%1 - arbitrary name';
        AttributeValueAlreadySpecifiedErr: Label 'You have already specified a value for location attribute ''%1''.', Comment = '%1 - attribute name';
        AttributeValueTypeMismatchErr: Label 'The value ''%1'' does not match the location attribute of type %2.', Comment = ' %1 is arbitrary string, %2 is type name';

    procedure PopulateLocationAttributeValueSelection(var TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary)
    begin
        PopulateLocationAttributeValueSelection(TempLocationAttributeValue, 0, '')
    end;

    procedure PopulateLocationAttributeValueSelection(var TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary; DefinedOnTableID: Integer; DefinedOnKeyValue: Code[20])
    begin
        if TempLocationAttributeValue.FindSet() then
            repeat
                InsertRecord(TempLocationAttributeValue, DefinedOnTableID, DefinedOnKeyValue);
            until TempLocationAttributeValue.Next() = 0;
    end;

    procedure PopulateLocationAttributeValue(var TempNewLocationAttributeValue: Record "BET FN Loc Attr Value" temporary)
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        ValDecimal: Decimal;
        ValDate: Date;
    begin
        if FindSet() then
            repeat
                Clear(TempNewLocationAttributeValue);
                TempNewLocationAttributeValue.Init();
                TempNewLocationAttributeValue."Attribute ID" := "Attribute ID";
                TempNewLocationAttributeValue.Blocked := Blocked;
                LocationAttributeValue.Reset();
                LocationAttributeValue.SetRange("Attribute ID", "Attribute ID");
                case "Attribute Type" of
                    "Attribute Type"::Option,
                    "Attribute Type"::Text,
                    "Attribute Type"::Integer:
                        begin
                            TempNewLocationAttributeValue.Value := Value;
                            LocationAttributeValue.SetRange(Value, Value);
                        end;
                    "Attribute Type"::Decimal:
                        begin
                            if Value <> '' then begin
                                Evaluate(ValDecimal, Value);
                                LocationAttributeValue.SetRange(Value, Format(ValDecimal, 0, 9));
                                if LocationAttributeValue.IsEmpty() then begin
                                    LocationAttributeValue.SetRange(Value, Format(ValDecimal));
                                    if LocationAttributeValue.IsEmpty() then
                                        LocationAttributeValue.SetRange(Value, Value);
                                end;
                            end else
                                LocationAttributeValue.SetRange(Value, Value);
                            TempNewLocationAttributeValue.Value := Format(ValDecimal);
                        end;
                    "Attribute Type"::Date:
                        begin
                            if Value <> '' then begin
                                Evaluate(ValDate, Value);
                                LocationAttributeValue.SetRange(Value, Format(ValDate));
                                if LocationAttributeValue.IsEmpty() then
                                    LocationAttributeValue.SetRange(Value, Value);
                            end;
                            TempNewLocationAttributeValue.Value := Format(ValDate);
                        end;
                end;
                if not FindLocationAttributeValueByValueFilterIncludingTranslated(LocationAttributeValue) then
                    InsertLocationAttributeValue(LocationAttributeValue, Rec);
                TempNewLocationAttributeValue.ID := LocationAttributeValue.ID;

                OnPopulateLocationAttributeValueOnBeforeInsert(Rec, TempNewLocationAttributeValue);
                TempNewLocationAttributeValue.Insert();
            until Next() = 0;
    end;

    local procedure FindLocationAttributeValueByValueFilterIncludingTranslated(var LocationAttributeValue: Record "BET FN Loc Attr Value"): Boolean
    var
        LocationAttrValueTranslation: Record "BET FN Loc Attr Val Trans";
    begin
        if LocationAttributeValue.FindFirst() then
            exit(true);

        LocationAttributeValue.CopyFilter("Attribute ID", LocationAttrValueTranslation."Attribute ID");
        LocationAttributeValue.CopyFilter(Value, LocationAttrValueTranslation.Name);
        LocationAttrValueTranslation.SetRange("Language Code", GetGlobalLanguageCode());

        if LocationAttrValueTranslation.FindFirst() then begin
            LocationAttributeValue.ID := LocationAttrValueTranslation.ID;
            exit(true);
        end;

        exit(false);
    end;

    local procedure GetGlobalLanguageCode(): Text
    var
        WindowsLanguage: Record "Windows Language";
    begin
        WindowsLanguage.Get(GlobalLanguage());
        exit(WindowsLanguage."Abbreviated Name");
    end;

    procedure InsertLocationAttributeValue(var LocationAttributeValue: Record "BET FN Loc Attr Value"; TempLocationAttributeValueSelection: Record "BET FN Loc Attr Value Select")
    var
        ValDecimal: Decimal;
        ValDate: Date;
    begin
        Clear(LocationAttributeValue);
        LocationAttributeValue."Attribute ID" := TempLocationAttributeValueSelection."Attribute ID";
        LocationAttributeValue.Blocked := TempLocationAttributeValueSelection.Blocked;
        case TempLocationAttributeValueSelection."Attribute Type" of

            TempLocationAttributeValueSelection."Attribute Type"::Option,
          TempLocationAttributeValueSelection."Attribute Type"::Text:
                LocationAttributeValue.Value := TempLocationAttributeValueSelection.Value;

            TempLocationAttributeValueSelection."Attribute Type"::Integer:
                LocationAttributeValue.Validate(Value, TempLocationAttributeValueSelection.Value);

            TempLocationAttributeValueSelection."Attribute Type"::Decimal:
                if TempLocationAttributeValueSelection.Value <> '' then begin
                    Evaluate(ValDecimal, TempLocationAttributeValueSelection.Value);
                    LocationAttributeValue.Validate(Value, Format(ValDecimal));
                end;

            TempLocationAttributeValueSelection."Attribute Type"::Date:
                if TempLocationAttributeValueSelection.Value <> '' then begin
                    Evaluate(ValDate, TempLocationAttributeValueSelection.Value);
                    LocationAttributeValue.Validate("Date Value", ValDate);
                end;

        end;
        LocationAttributeValue.Insert();
    end;

    procedure InsertRecord(var TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary; DefinedOnTableID: Integer; DefinedOnKeyValue: Code[20])
    var
        LocationAttribute: Record "BET FN Location Attribute";
    begin
        "Attribute ID" := TempLocationAttributeValue."Attribute ID";
        LocationAttribute.Get(TempLocationAttributeValue."Attribute ID");
        "Attribute Name" := LocationAttribute.Name;
        "Attribute Type" := LocationAttribute.Type;
        Value := TempLocationAttributeValue.GetValueInCurrentLanguageWithoutUnitOfMeasure();
        Blocked := TempLocationAttributeValue.Blocked;
        "Inherited-From Table ID" := DefinedOnTableID;
        "Inherited-From Key Value" := DefinedOnKeyValue;
        OnInsertRecordOnBeforeLocationAttrValueSelectionInsert(Rec, TempLocationAttributeValue);
        Insert();
    end;

    // local procedure ValidateType(Variant: Variant; ValueToValidate: Text; LocationAttribute: Record "BET FN Location Attribute")
    // var
    //     TypeHelper: Codeunit "Type Helper";
    // //CultureInfo: DotNet CultureInfo;
    // begin
    //     if (ValueToValidate <> '') and not TypeHelper.Evaluate(Variant, ValueToValidate, '', 'de') then
    //         Error(AttributeValueTypeMismatchErr, ValueToValidate, LocationAttribute.Type);
    // end;

    procedure FindLocationAttributeByName(var LocationAttribute: Record "BET FN Location Attribute")
    begin
        FindLocationAttributeCaseInsensitive(LocationAttribute);
    end;

    local procedure FindLocationAttributeCaseInsensitive(var LocationAttribute: Record "BET FN Location Attribute")
    var
        AttributeName: Text[250];
    begin
        OnBeforeFindLocationAttributeCaseInsensitive(LocationAttribute, Rec);

        LocationAttribute.SetRange(Name, "Attribute Name");
        if LocationAttribute.FindFirst() then
            exit;

        AttributeName := LowerCase("Attribute Name");
        LocationAttribute.SetRange(Name);
        if LocationAttribute.FindSet() then
            repeat
                if LowerCase(LocationAttribute.Name) = AttributeName then
                    exit;
            until LocationAttribute.Next() = 0;

        Error(AttributeDoesntExistErr, "Attribute Name");
    end;

    local procedure FindLocationAttributeValueCaseSensitive(var LocationAttributeValue: Record "BET FN Loc Attr Value"): Boolean
    begin
        LocationAttributeValue.SetRange("Attribute ID", "Attribute ID");
        LocationAttributeValue.SetRange(Value, Value);
        exit(LocationAttributeValue.FindFirst());
    end;

    local procedure FindLocationAttributeValueCaseInsensitive(var LocationAttributeValue: Record "BET FN Loc Attr Value"): Boolean
    var
        AttributeValue: Text[250];
    begin
        LocationAttributeValue.SetRange("Attribute ID", "Attribute ID");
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
        TempLocationAttributeValueSelection: Record "BET FN Loc Attr Value Select" temporary;
        AttributeName: Text[250];
    begin
        if IsEmpty() then
            exit;
        AttributeName := LowerCase("Attribute Name");
        TempLocationAttributeValueSelection.Copy(Rec, true);
        if TempLocationAttributeValueSelection.FindSet() then
            repeat
                if TempLocationAttributeValueSelection."Attribute ID" <> "Attribute ID" then
                    if LowerCase(TempLocationAttributeValueSelection."Attribute Name") = AttributeName then
                        Error(AttributeValueAlreadySpecifiedErr, "Attribute Name");
            until TempLocationAttributeValueSelection.Next() = 0;
    end;

    local procedure CheckIfBlocked(var LocationAttribute: Record "BET FN Location Attribute")
    begin
        if LocationAttribute.Blocked then
            Error(AttributeBlockedErr, LocationAttribute.Name);
    end;

    local procedure CheckIfValueBlocked(LocationAttributeValue: Record "BET FN Loc Attr Value")
    begin
        if LocationAttributeValue.Blocked then
            Error(AttributeValueBlockedErr, LocationAttributeValue.Value);
    end;

    local procedure AdjustAttributeName(var LocationAttribute: Record "BET FN Location Attribute")
    begin
        if "Attribute Name" <> LocationAttribute.Name then
            "Attribute Name" := LocationAttribute.Name;
    end;

    local procedure AdjustAttributeValue(var LocationAttributeValue: Record "BET FN Loc Attr Value")
    begin
        if Value <> LocationAttributeValue.Value then
            Value := LocationAttributeValue.Value;
    end;

    local procedure ValidateChangedAttribute(var LocationAttribute: Record "BET FN Location Attribute")
    begin
        if "Attribute ID" <> LocationAttribute.ID then begin
            Validate("Attribute ID", LocationAttribute.ID);
            Validate("Attribute Type", LocationAttribute.Type);
            OnValidateChangedAttributeOnBeforeValidateValue(LocationAttribute, Rec);
            Validate(Value, '');
        end;
    end;

    procedure FindAttributeValue(var LocationAttributeValue: Record "BET FN Loc Attr Value"): Boolean
    begin
        exit(FindAttributeValueFromRecord(LocationAttributeValue, Rec));
    end;

    procedure FindAttributeValueFromRecord(var LocationAttributeValue: Record "BET FN Loc Attr Value"; LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select"): Boolean
    var
        ValDecimal: Decimal;
        ValDate: Date;
    begin
        LocationAttributeValue.Reset();
        LocationAttributeValue.SetRange("Attribute ID", LocationAttributeValueSelection."Attribute ID");
        if IsNotBlankDecimal(LocationAttributeValueSelection.Value) then begin
            Evaluate(ValDecimal, LocationAttributeValueSelection.Value);
            LocationAttributeValue.SetRange("Numeric Value", ValDecimal);
        end else
            LocationAttributeValue.SetRange(Value, LocationAttributeValueSelection.Value);
        exit(LocationAttributeValue.FindFirst());
    end;

    procedure GetAttributeValueID(var TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary): Integer
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        LocationAttribute: Record "BET FN Location Attribute";
        ValDecimal: Decimal;
        ValDate: Date;
    begin
        if not FindAttributeValue(LocationAttributeValue) then begin
            LocationAttributeValue."Attribute ID" := "Attribute ID";
            LocationAttribute.Get("Attribute ID");
            if Value <> '' then
                case LocationAttribute.Type of
                    LocationAttribute.Type::Decimal:
                        begin
                            Evaluate(ValDecimal, Value);
                            LocationAttributeValue.Validate(Value, Format(ValDecimal));
                        end;
                    LocationAttribute.Type::Date:
                        begin
                            Evaluate(ValDate, Value);
                            LocationAttributeValue.Validate(Value, Format(ValDate));
                        end;
                end;
            LocationAttributeValue.Insert();
        end;
        TempLocationAttributeValueToInsert.TransferFields(LocationAttributeValue);
        TempLocationAttributeValueToInsert.Insert();
        exit(LocationAttributeValue.ID);
    end;

    procedure IsNotBlankDecimal(TextValue: Text[250]): Boolean
    var
        LocationAttribute: Record "BET FN Location Attribute";
    begin
        if TextValue = '' then
            exit(false);
        LocationAttribute.Get("Attribute ID");
        exit(LocationAttribute.Type = LocationAttribute.Type::Decimal);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindLocationAttributeCaseInsensitive(var LocationAttribute: Record "BET FN Location Attribute"; var LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertRecordOnBeforeLocationAttrValueSelectionInsert(var LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select"; TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPopulateLocationAttributeValueOnBeforeInsert(LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select"; var TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidateChangedAttributeOnBeforeValidateValue(LocationAttribute: Record "BET FN Location Attribute"; var LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select")
    begin
    end;
}

