table 5079221 "BET FN Location Attribute" // 5079221 "BET FN Location Attribute"
{

    Caption = 'Location Attribute';
    DataCaptionFields = Name;
    LookupPageId = "BET FN Locations Attributes";
    DrillDownPageId = "BET FN Locations Attributes";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Loc Attr Translation" = rd,
                      tabledata "BET FN Location Attribute" = r,
                      tabledata "BET FN Loc Attr Val Trans" = rd,
                      tabledata "BET FN Loc Attr Value" = rmd,
                      tabledata "BET FN Loc Attr Value Mapping" = rd;

    fields
    {
        field(1; ID; Integer)
        {
            AutoIncrement = true;
            Caption = 'ID';
            NotBlank = true;
        }
        field(2; Name; Text[250])
        {
            Caption = 'Name';
            NotBlank = true;
            ToolTip = 'Specifies the name of the location attribute.';
            trigger OnValidate()
            var
                ConfirmManagement: Codeunit "Confirm Management";
            begin
                if xRec.Name = Name then
                    exit;

                TestField(Name);
                if HasBeenUsed() then
                    if not ConfirmManagement.GetResponse(RenameUsedAttributeQst, false) then
                        Error('');

                CheckNameUniqueness(Rec, Name);
                DeleteValuesAndTranslationsConditionally(xRec, Name);
            end;
        }

        field(6; Blocked; Boolean)
        {
            Caption = 'Blocked';
            ToolTip = 'Specifies that the attribute cannot be assigned to an location. Locations to which the attribute is already assigned are not affected.';
        }
        field(7; Type; Enum "BET FN Loc Attr Field Type")
        {
            Caption = 'Type';
            InitValue = Text;
            ToolTip = 'Specifies the type of the location attribute.';
            trigger OnValidate()
            var
                LocationAttributeValue: Record "BET FN Loc Attr Value";
            begin
                if xRec.Type <> Type then begin
                    LocationAttributeValue.SetRange("Attribute ID", ID);
                    if not LocationAttributeValue.IsEmpty() then
                        Error(ChangingAttributeTypeErr, Name);
                end;
            end;
        }
    }

    keys
    {
        key(Key1; ID)
        {
            Clustered = true;
        }
        key(Key2; Name)
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; Name, Type)
        {
        }
        fieldgroup(Brick; ID, Name)
        {
        }
    }

    trigger OnDelete()
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if HasBeenUsed() then
            if not ConfirmManagement.GetResponse(DeleteUsedAttributeQst, false) then
                Error('');

        DeleteValuesAndTranslations();
    end;

    trigger OnRename()
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
    begin
        LocationAttributeValue.SetRange("Attribute ID", xRec.ID);
        if LocationAttributeValue.FindSet() then
            repeat
                LocationAttributeValue.Rename(ID, LocationAttributeValue.ID);
            until LocationAttributeValue.Next() = 0;
    end;

    var
        ItemAttributeTranslation: Record "BET FN Loc Attr Translation";
        ChangeToOptionQst: Label 'Predefined values can be defined only for location attributes of type Option.\\Do you want to change the type of this location attribute to Option?';
        ChangingAttributeTypeErr: Label 'You cannot change the type of location attribute ''%1'', because it is either in use or it has predefined values.', Comment = '%1 - arbirtrary text';
        DeleteUsedAttributeQst: Label 'This location attribute has been assigned to at least one location.\\Are you sure you want to delete it?';
        NameAlreadyExistsErr: Label 'The location attribute with name ''%1'' already exists.', Comment = '%1 - arbitrary name';
        RenameUsedAttributeQst: Label 'This location attribute has been assigned to at least one location.\\Are you sure you want to rename it?';
        ReuseValueTranslationsQst: Label 'There are values and translations for item attribute ''%1''.\\Do you want to reuse them after changing the item attribute name to ''%2''?', Comment = '%1 - arbitrary name,%2 - arbitrary name';

    #region [Attribute Translation]
    procedure GetTranslatedName(LanguageID: Integer): Text[250]
    var
        Language: Codeunit Language;
        LanguageCode: Code[10];
    begin
        LanguageCode := Language.GetLanguageCode(LanguageID);
        if LanguageCode <> '' then begin
            GetAttributeTranslation(LanguageCode);
            exit(ItemAttributeTranslation.Name);
        end;
        exit(Name);
    end;

    procedure GetNameInCurrentLanguage(): Text[250]
    begin
        exit(GetTranslatedName(GlobalLanguage()));
    end;

    local procedure GetAttributeTranslation(LanguageCode: Code[10])
    begin
        if (ItemAttributeTranslation."Attribute ID" <> ID) or (ItemAttributeTranslation."Language Code" <> LanguageCode) then
            if not ItemAttributeTranslation.Get(ID, LanguageCode) then begin
                ItemAttributeTranslation.Init();
                ItemAttributeTranslation."Attribute ID" := ID;
                ItemAttributeTranslation."Language Code" := LanguageCode;
                ItemAttributeTranslation.Name := Name;
            end;
    end;
    #endregion [Attribute Translation]

    /// <summary>
    /// Checks whether the attribute is being used in a location.
    /// </summary>
    /// <returns>True if attribute is being used</returns>
    procedure HasBeenUsed() AttributeHasBeenUsed: Boolean
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        LocationAttributeValueMapping.SetRange("Location Attribute ID", ID);
        AttributeHasBeenUsed := not LocationAttributeValueMapping.IsEmpty();
        OnAfterHasBeenUsed(Rec, AttributeHasBeenUsed);
    end;

    /// <summary>
    /// display the values in the field.
    /// </summary>
    /// <returns>All Values of the field as a string</returns>
    procedure GetValues() Values: Text
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
    begin
        if Type <> Type::Option then
            exit('');
        LocationAttributeValue.SetRange("Attribute ID", ID);
        if LocationAttributeValue.FindSet() then
            repeat
                if Values <> '' then
                    Values += ',';
                Values += LocationAttributeValue.Value;
            until LocationAttributeValue.Next() = 0;
    end;

    /// <summary>
    /// Checks whether the name of a Record is unique. If not unique --> Error('')
    /// </summary>
    /// <param name="LocationAttribute">Record of "BET FN Location Attribute"</param>
    /// <param name="NameToCheck">The name of the Record to be tested</param>
    local procedure CheckNameUniqueness(LocationAttribute: Record "BET FN Location Attribute"; NameToCheck: Text[250])
    begin
        OnBeforeCheckNameUniqueness(LocationAttribute, Rec);

        LocationAttribute.SetRange(Name, NameToCheck);
        LocationAttribute.SetFilter(ID, '<>%1', LocationAttribute.ID);
        if not LocationAttribute.IsEmpty() then
            Error(NameAlreadyExistsErr, NameToCheck);
    end;

    /// <summary>
    /// Removes unused and arbitrary Values if the type is anything else then a Option.
    /// </summary>
    procedure RemoveUnusedArbitraryValues()
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
    begin
        if Type = Type::Option then
            exit;

        LocationAttributeValue.SetRange("Attribute ID", ID);
        if LocationAttributeValue.FindSet() then
            repeat
                if not LocationAttributeValue.HasBeenUsed() then
                    LocationAttributeValue.Delete();
            until LocationAttributeValue.Next() = 0;
    end;

    /// <summary>
    /// Opens the values of the option type in drilldown.
    /// </summary>
    procedure OpenLocationAttributeValues()
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        LocationAttributeValue.SetRange("Attribute ID", ID);
        if (Type <> Type::Option) and LocationAttributeValue.IsEmpty() then
            if ConfirmManagement.GetResponse(ChangeToOptionQst, false) then begin
                Validate(Type, Type::Option);
                Modify();
            end;

        if Type = Type::Option then
            Page.Run(Page::"BET FN Loc Attr Values", LocationAttributeValue);
    end;

    /// <summary>
    /// Checks the Condition to delete Translations and Values of Attributs when the OnDelete-Trigger is called.
    /// </summary>
    /// <param name="LocationAttribute">Record of "BET FN Location Attribute"</param>
    /// <param name="NameToCheck">The name of the Attribute</param>
    local procedure DeleteValuesAndTranslationsConditionally(LocationAttribute: Record "BET FN Location Attribute"; NameToCheck: Text[250])
    var
        LocationAttributeTranslation: Record "BET FN Loc Attr Translation";
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        ConfirmManagement: Codeunit "Confirm Management";
        ValuesOrTranslationsExist: Boolean;
    begin
        if (LocationAttribute.Name <> '') and (LocationAttribute.Name <> NameToCheck) then begin
            LocationAttributeValue.SetRange("Attribute ID", ID);
            LocationAttributeTranslation.SetRange("Attribute ID", ID);
            ValuesOrTranslationsExist := not (LocationAttributeValue.IsEmpty() and LocationAttributeTranslation.IsEmpty());
            if ValuesOrTranslationsExist then
                if not ConfirmManagement.GetResponse(StrSubstNo(ReuseValueTranslationsQst, LocationAttribute.Name, NameToCheck), false) then
                    DeleteValuesAndTranslations();
        end;
    end;

    /// <summary>
    /// Will delete all dependencies (=translations and values) of a specific attribute
    /// </summary>
    local procedure DeleteValuesAndTranslations()
    var
        ItemAttrValueTranslation: Record "BET FN Loc Attr Val Trans";
        ItemAttributeValue: Record "BET FN Loc Attr Value";
        ItemAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        ItemAttributeValueMapping.SetRange("Location Attribute ID", ID);
        ItemAttributeValueMapping.DeleteAll();

        ItemAttributeValue.SetRange("Attribute ID", ID);
        ItemAttributeValue.DeleteAll();

        ItemAttributeTranslation.SetRange("Attribute ID", ID);
        ItemAttributeTranslation.DeleteAll();

        ItemAttrValueTranslation.SetRange("Attribute ID", ID);
        ItemAttrValueTranslation.DeleteAll();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterHasBeenUsed(var LocationAttribute: Record "BET FN Location Attribute"; var AttributeHasBeenUsed: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckNameUniqueness(var NewLocationAttribute: Record "BET FN Location Attribute"; LocationAttribute: Record "BET FN Location Attribute")
    begin
    end;
}