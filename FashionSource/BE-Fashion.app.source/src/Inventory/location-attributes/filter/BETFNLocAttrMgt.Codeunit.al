codeunit 5079294 "BET FN Loc Attr Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Loc Attr Value" = rd,
                      tabledata "BET FN Loc Attr Value Mapping" = rid,
                      tabledata "BET FN Location Attr Category" = r,
                      tabledata "BET FN Location Attribute" = r,
                      tabledata "BET FN Loc Attr Filter Buffer" = r,
                      tabledata "Location" = r;

    var
        DeleteAttributesInheritedFromOldCategoryQst: Label 'Do you want to delete the attributes that are inherited from location category ''%1''?', Comment = '%1 - location category code';
        DeleteLocationInheritedParentCategoryAttributesQst: Label 'One or more locations belong to location category ''''%1'''', which is a child of location category ''''%2''''.\\Do you want to delete the inherited location attributes for the locations in question?', Comment = '%1 - location category code,%2 - location category code';

    procedure FindLocationsByAttribute(var FilterLocationAttributesBuffer: Record "BET FN Loc Attr Filter Buffer") LocationFilter: Text
    var
        LocationAttribute: Record "BET FN Location Attribute";
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        AttributeValueIDFilter: Text;
        CurrentLocationFilter: Text;
    begin
        if not FilterLocationAttributesBuffer.FindSet() then
            exit;

        LocationFilter := '<>*';

        LocationAttributeValueMapping.SetRange("Table ID", Database::Location);
        CurrentLocationFilter := '*';

        repeat
            LocationAttribute.SetRange(Name, FilterLocationAttributesBuffer.Attribute);
            if LocationAttribute.FindFirst() then begin
                LocationAttributeValueMapping.SetRange("Location Attribute ID", LocationAttribute.ID);
                AttributeValueIDFilter := GetLocationAttributeValueFilter(FilterLocationAttributesBuffer, LocationAttribute);
                if AttributeValueIDFilter = '' then
                    exit;

                CurrentLocationFilter := GetLocationNoFilter(LocationAttributeValueMapping, CurrentLocationFilter, AttributeValueIDFilter);
                if CurrentLocationFilter = '' then
                    exit;
            end;
        until FilterLocationAttributesBuffer.Next() = 0;

        LocationFilter := CurrentLocationFilter;
    end;

    procedure FindLocationsByAttributes(var FilterLocationAttributesBuffer: Record "BET FN Loc Attr Filter Buffer"; var TempFilteredLocation: Record Location temporary)
    var
        LocationAttribute: Record "BET FN Location Attribute";
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        AttributeValueIDFilter: Text;
    begin
        if not FilterLocationAttributesBuffer.FindSet() then
            exit;

        LocationAttributeValueMapping.SetRange("Table ID", Database::Location);

        repeat
            LocationAttribute.SetRange(Name, FilterLocationAttributesBuffer.Attribute);
            if LocationAttribute.FindFirst() then begin
                LocationAttributeValueMapping.SetRange("Location Attribute ID", LocationAttribute.ID);
                AttributeValueIDFilter := GetLocationAttributeValueFilter(FilterLocationAttributesBuffer, LocationAttribute);
                if AttributeValueIDFilter = '' then begin
                    TempFilteredLocation.DeleteAll();
                    exit;
                end;

                GetFilteredLocations(LocationAttributeValueMapping, TempFilteredLocation, AttributeValueIDFilter);
                if TempFilteredLocation.IsEmpty() then
                    exit;
            end;
        until FilterLocationAttributesBuffer.Next() = 0;
    end;

    local procedure GetLocationAttributeValueFilter(var FilterLocationAttributesBuffer: Record "BET FN Loc Attr Filter Buffer"; var LocationAttribute: Record "BET FN Location Attribute") AttributeFilter: Text
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
    begin
        LocationAttributeValue.SetRange("Attribute ID", LocationAttribute.ID);
        LocationAttributeValue.SetValueFilter(LocationAttribute, FilterLocationAttributesBuffer.Value);

        if not LocationAttributeValue.FindSet() then
            exit;

        repeat
            AttributeFilter += StrSubstNo('%1|', LocationAttributeValue.ID);
        until LocationAttributeValue.Next() = 0;

        exit(CopyStr(AttributeFilter, 1, StrLen(AttributeFilter) - 1));
    end;

    local procedure GetLocationNoFilter(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; PreviousLocationNoFilter: Text; AttributeValueIDFilter: Text) LocationNoFilter: Text
    begin
        LocationAttributeValueMapping.SetFilter(Code, PreviousLocationNoFilter);
        LocationAttributeValueMapping.SetFilter("Location Attribute Value ID", AttributeValueIDFilter);

        if not LocationAttributeValueMapping.FindSet() then
            exit;

        repeat
            LocationNoFilter += StrSubstNo('%1|', LocationAttributeValueMapping.Code);
        until LocationAttributeValueMapping.Next() = 0;

        exit(CopyStr(LocationNoFilter, 1, StrLen(LocationNoFilter) - 1));
    end;

    local procedure GetFilteredLocations(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; var TempFilteredLocation: Record Location temporary; AttributeValueIDFilter: Text)
    var
        Location: Record Location;
    begin
        LocationAttributeValueMapping.SetFilter("Location Attribute Value ID", AttributeValueIDFilter);

        if LocationAttributeValueMapping.IsEmpty() then begin
            TempFilteredLocation.Reset();
            TempFilteredLocation.DeleteAll();
            exit;
        end;

        if not TempFilteredLocation.FindSet() then begin
            if LocationAttributeValueMapping.FindSet() then
                repeat
                    Location.Get(LocationAttributeValueMapping.Code);
                    TempFilteredLocation.TransferFields(Location);
                    TempFilteredLocation.Insert();
                until LocationAttributeValueMapping.Next() = 0;
            exit;
        end;

        repeat
            LocationAttributeValueMapping.SetRange(Code, TempFilteredLocation.Code);
            if LocationAttributeValueMapping.IsEmpty() then
                TempFilteredLocation.Delete();
        until TempFilteredLocation.Next() = 0;
        LocationAttributeValueMapping.SetRange(Code);
    end;

    procedure GetLocationNoFilterText(var TempFilteredLocation: Record Location temporary; var ParameterCount: Integer) FilterText: Text
    var
        NextLocation: Record Location;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        FilterRangeStarted: Boolean;
        LocationNo: Text;
        PreviousNo: Text;
    begin
        if not TempFilteredLocation.FindSet() then begin
            FilterText := '<>*';
            exit;
        end;

        repeat
            LocationNo := SelectionFilterManagement.AddQuotes(TempFilteredLocation.Code);

            if FilterText = '' then begin
                FilterText := LocationNo;
                NextLocation.Code := TempFilteredLocation.Code;
                ParameterCount += 1;
            end else begin
#pragma warning disable AA0181
                if NextLocation.Next() = 0 then
                    NextLocation.Code := '';
#pragma warning restore AA0181
                if TempFilteredLocation.Code = NextLocation.Code then begin
                    if not FilterRangeStarted then
                        FilterText += '..';
                    FilterRangeStarted := true;
                end else begin
                    if not FilterRangeStarted then begin
                        FilterText += StrSubstNo('|%1', LocationNo);
                        ParameterCount += 1;
                    end else begin
                        FilterText += StrSubstNo('%1|%2', PreviousNo, LocationNo);
                        FilterRangeStarted := false;
                        ParameterCount += 2;
                    end;
                    NextLocation := TempFilteredLocation;
                end;
            end;
            PreviousNo := LocationNo;
        until TempFilteredLocation.Next() = 0;

        // close range if needed
        if FilterRangeStarted then begin
            FilterText += StrSubstNo('%1', PreviousNo);
            ParameterCount += 1;
        end;
    end;

    procedure InheritAttributesFromLocationCategory(Location: Record Location; NewLocationCategoryCode: Code[20]; OldLocationCategoryCode: Code[20])
    var
        TempLocationAttributeValueToDelete: Record "BET FN Loc Attr Value" temporary;
        TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        GenerateAttributesToInsertAndToDelete(
          TempLocationAttributeValueToInsert, TempLocationAttributeValueToDelete, NewLocationCategoryCode, OldLocationCategoryCode);

        if not TempLocationAttributeValueToDelete.IsEmpty() then
            if not GuiAllowed() then
                DeleteLocationAttributeValueMapping(Location, TempLocationAttributeValueToDelete)
            else
                if ConfirmManagement.GetResponse(StrSubstNo(DeleteAttributesInheritedFromOldCategoryQst, OldLocationCategoryCode), false) then
                    DeleteLocationAttributeValueMapping(Location, TempLocationAttributeValueToDelete);

        if not TempLocationAttributeValueToInsert.IsEmpty() then
            InsertLocationAttributeValueMapping(Location, TempLocationAttributeValueToInsert);
    end;

    procedure UpdateCategoryAttributesAfterChangingParentCategory(LocationCategoryCode: Code[20]; NewParentLocationCategory: Code[20]; OldParentLocationCategory: Code[20])
    var
        TempNewParentLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
        TempOldParentLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
    begin
        TempNewParentLocationAttributeValue.LoadCategoryAttributesFactBoxData(NewParentLocationCategory);
        TempOldParentLocationAttributeValue.LoadCategoryAttributesFactBoxData(OldParentLocationCategory);
        UpdateCategoryLocationsAttributeValueMapping(
          TempNewParentLocationAttributeValue, TempOldParentLocationAttributeValue, LocationCategoryCode, OldParentLocationCategory);
    end;

    local procedure GenerateAttributesToInsertAndToDelete(var TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary; var TempLocationAttributeValueToDelete: Record "BET FN Loc Attr Value" temporary; NewLocationCategoryCode: Code[20]; OldLocationCategoryCode: Code[20])
    var
        TempNewCategLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
        TempOldCategLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
    begin
        TempNewCategLocationAttributeValue.LoadCategoryAttributesFactBoxData(NewLocationCategoryCode);
        TempOldCategLocationAttributeValue.LoadCategoryAttributesFactBoxData(OldLocationCategoryCode);
        GenerateAttributeDifference(TempNewCategLocationAttributeValue, TempOldCategLocationAttributeValue, TempLocationAttributeValueToInsert);
        GenerateAttributeDifference(TempOldCategLocationAttributeValue, TempNewCategLocationAttributeValue, TempLocationAttributeValueToDelete);
    end;

    local procedure GenerateAttributeDifference(var TempFirstLocationAttributeValue: Record "BET FN Loc Attr Value" temporary; var TempSecondLocationAttributeValue: Record "BET FN Loc Attr Value" temporary; var TempResultingLocationAttributeValue: Record "BET FN Loc Attr Value" temporary)
    begin
        if TempFirstLocationAttributeValue.FindFirst() then
            repeat
                if not TempSecondLocationAttributeValue.Get(TempFirstLocationAttributeValue."Attribute ID", TempFirstLocationAttributeValue.ID) then begin
                    TempResultingLocationAttributeValue.TransferFields(TempFirstLocationAttributeValue);
                    TempResultingLocationAttributeValue.Insert();
                end;
            until TempFirstLocationAttributeValue.Next() = 0;
    end;

    procedure DeleteLocationAttributeValueMapping(Location: Record Location; var TempLocationAttributeValueToRemove: Record "BET FN Loc Attr Value" temporary)
    begin
        DeleteLocationAttributeValueMappingWithTriggerOption(Location, TempLocationAttributeValueToRemove, true);
    end;

    local procedure DeleteLocationAttributeValueMappingWithTriggerOption(Location: Record Location; var TempLocationAttributeValueToRemove: Record "BET FN Loc Attr Value" temporary; RunTrigger: Boolean)
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        LocationAttributeValuesToRemoveTxt: Text;
    begin
        LocationAttributeValueMapping.SetRange("Table ID", Database::Location);
        LocationAttributeValueMapping.SetRange(Code, Location.Code);
        if TempLocationAttributeValueToRemove.FindFirst() then begin
            repeat
                if LocationAttributeValuesToRemoveTxt <> '' then
                    LocationAttributeValuesToRemoveTxt += StrSubstNo('|%1', TempLocationAttributeValueToRemove."Attribute ID")
                else
                    LocationAttributeValuesToRemoveTxt := Format(TempLocationAttributeValueToRemove."Attribute ID");
            until TempLocationAttributeValueToRemove.Next() = 0;
            LocationAttributeValueMapping.SetFilter("Location Attribute ID", LocationAttributeValuesToRemoveTxt);
            LocationAttributeValueMapping.DeleteAll(RunTrigger);
        end;
    end;

    local procedure InsertLocationAttributeValueMapping(Location: Record Location; var TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary)
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        if TempLocationAttributeValueToInsert.FindFirst() then
            repeat
                LocationAttributeValueMapping."Table ID" := Database::Location;
                LocationAttributeValueMapping.Code := Location.Code;
                LocationAttributeValueMapping."Location Attribute ID" := TempLocationAttributeValueToInsert."Attribute ID";
                LocationAttributeValueMapping."Location Attribute Value ID" := TempLocationAttributeValueToInsert.ID;
                OnBeforeLocationAttributeValueMappingInsert(LocationAttributeValueMapping, TempLocationAttributeValueToInsert);
                if LocationAttributeValueMapping.Insert(true) then;
            until TempLocationAttributeValueToInsert.Next() = 0;
    end;

    procedure UpdateCategoryLocationsAttributeValueMapping(var TempNewLocationAttributeValue: Record "BET FN Loc Attr Value" temporary; var TempOldLocationAttributeValue: Record "BET FN Loc Attr Value" temporary; LocationCategoryCode: Code[20]; OldLocationCategoryCode: Code[20])
    var
        TempLocationAttributeValueToDelete: Record "BET FN Loc Attr Value" temporary;
        TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        GenerateAttributeDifference(TempNewLocationAttributeValue, TempOldLocationAttributeValue, TempLocationAttributeValueToInsert);
        GenerateAttributeDifference(TempOldLocationAttributeValue, TempNewLocationAttributeValue, TempLocationAttributeValueToDelete);

        if not TempLocationAttributeValueToDelete.IsEmpty() then
            if not GuiAllowed() then
                DeleteCategoryLocationsAttributeValueMapping(TempLocationAttributeValueToDelete, LocationCategoryCode)
            else
                if ConfirmManagement.GetResponse(StrSubstNo(DeleteLocationInheritedParentCategoryAttributesQst, LocationCategoryCode, OldLocationCategoryCode), false) then
                    DeleteCategoryLocationsAttributeValueMapping(TempLocationAttributeValueToDelete, LocationCategoryCode);

        if not TempLocationAttributeValueToInsert.IsEmpty() then
            InsertCategoryLocationsAttributeValueMapping(TempLocationAttributeValueToInsert, LocationCategoryCode);
    end;

    procedure DeleteCategoryLocationsAttributeValueMapping(var TempLocationAttributeValueToRemove: Record "BET FN Loc Attr Value" temporary; CategoryCode: Code[20])
    var
        LocationCategory: Record "BET FN Location Attr Category";
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        Location: Record Location;
    begin
        Location.SetRange("BET FN Location Category Code", CategoryCode);
        if Location.FindSet() then
            repeat
                DeleteLocationAttributeValueMappingWithTriggerOption(Location, TempLocationAttributeValueToRemove, false);
            until Location.Next() = 0;

        LocationCategory.SetRange("Parent Category", CategoryCode);
        if LocationCategory.FindSet() then
            repeat
                DeleteCategoryLocationsAttributeValueMapping(TempLocationAttributeValueToRemove, LocationCategory.Code);
            until LocationCategory.Next() = 0;

        if TempLocationAttributeValueToRemove.FindSet() then
            repeat
                LocationAttributeValueMapping.SetRange("Location Attribute ID", TempLocationAttributeValueToRemove."Attribute ID");
                LocationAttributeValueMapping.SetRange("Location Attribute Value ID", TempLocationAttributeValueToRemove.ID);
                if LocationAttributeValueMapping.IsEmpty() then
                    if LocationAttributeValue.Get(TempLocationAttributeValueToRemove."Attribute ID", TempLocationAttributeValueToRemove.ID) then
                        LocationAttributeValue.Delete();
            until TempLocationAttributeValueToRemove.Next() = 0;
    end;

    procedure InsertCategoryLocationsAttributeValueMapping(var TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary; CategoryCode: Code[20])
    var
        LocationCategory: Record "BET FN Location Attr Category";
        Location: Record Location;
    begin
        Location.SetRange("BET FN Location Category Code", CategoryCode);
        if Location.FindSet() then
            repeat
                InsertLocationAttributeValueMapping(Location, TempLocationAttributeValueToInsert);
            until Location.Next() = 0;

        LocationCategory.SetRange("Parent Category", CategoryCode);
        if LocationCategory.FindSet() then
            repeat
                InsertCategoryLocationsAttributeValueMapping(TempLocationAttributeValueToInsert, LocationCategory.Code);
            until LocationCategory.Next() = 0;
    end;

    procedure InsertCategoryLocationsBufferedAttributeValueMapping(var TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary; var TempInsertedLocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping" temporary; CategoryCode: Code[20])
    var
        LocationCategory: Record "BET FN Location Attr Category";
        Location: Record Location;
    begin
        Location.SetRange("BET FN Location Category Code", CategoryCode);
        if Location.FindSet() then
            repeat
                InsertBufferedLocationAttributeValueMapping(Location, TempLocationAttributeValueToInsert, TempInsertedLocationAttributeValueMapping);
            until Location.Next() = 0;

        LocationCategory.SetRange("Parent Category", CategoryCode);
        if LocationCategory.FindSet() then
            repeat
                InsertCategoryLocationsBufferedAttributeValueMapping(
                  TempLocationAttributeValueToInsert, TempInsertedLocationAttributeValueMapping, LocationCategory.Code);
            until LocationCategory.Next() = 0;
    end;

    local procedure InsertBufferedLocationAttributeValueMapping(Location: Record Location; var TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary; var TempInsertedLocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping" temporary)
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        if TempLocationAttributeValueToInsert.FindFirst() then
            repeat
                LocationAttributeValueMapping."Table ID" := Database::Location;
                LocationAttributeValueMapping.Code := Location.Code;
                LocationAttributeValueMapping."Location Attribute ID" := TempLocationAttributeValueToInsert."Attribute ID";
                LocationAttributeValueMapping."Location Attribute Value ID" := TempLocationAttributeValueToInsert.ID;
                OnInsertBufferedLocationAttributeValueMappingOnBeforeLocationAttributeValueMappingInsert(TempLocationAttributeValueToInsert, LocationAttributeValueMapping);
                if LocationAttributeValueMapping.Insert(true) then begin
                    TempInsertedLocationAttributeValueMapping.TransferFields(LocationAttributeValueMapping);
                    OnBeforeBufferedLocationAttributeValueMappingInsert(LocationAttributeValueMapping, TempInsertedLocationAttributeValueMapping);
                    TempInsertedLocationAttributeValueMapping.Insert();
                end;
            until TempLocationAttributeValueToInsert.Next() = 0;
    end;

    procedure SearchCategoryLocationsForAttribute(CategoryCode: Code[20]; AttributeID: Integer): Boolean
    var
        LocationCategory: Record "BET FN Location Attr Category";
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        Location: Record Location;
        IsHandled: Boolean;
    begin
        Location.SetRange("BET FN Location Category Code", CategoryCode);
        if Location.FindSet() then
            repeat
                LocationAttributeValueMapping.SetRange("Table ID", Database::Location);
                LocationAttributeValueMapping.SetRange(Code, Location.Code);
                LocationAttributeValueMapping.SetRange("Location Attribute ID", AttributeID);
                if not LocationAttributeValueMapping.IsEmpty() then
                    exit(true);
            until Location.Next() = 0;

        IsHandled := false;
        OnSearchCategoryLocationsForAttributeOnBeforeSearchByParentCategory(CategoryCode, AttributeID, IsHandled);
        if IsHandled then
            exit;
        LocationCategory.SetRange("Parent Category", CategoryCode);
        if LocationCategory.FindSet() then
            repeat
                if SearchCategoryLocationsForAttribute(LocationCategory.Code, AttributeID) then
                    exit(true);
            until LocationCategory.Next() = 0;
    end;

    procedure DoesValueExistInLocationAttributeValues(Text: Text[250]; var LocationAttributeValue: Record "BET FN Loc Attr Value"): Boolean
    begin
        LocationAttributeValue.Reset();
        LocationAttributeValue.SetFilter(Value, '@' + Text);
        exit(LocationAttributeValue.FindSet());
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeLocationAttributeValueMappingInsert(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; var TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeBufferedLocationAttributeValueMappingInsert(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; var TempLocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertBufferedLocationAttributeValueMappingOnBeforeLocationAttributeValueMappingInsert(var TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary; var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSearchCategoryLocationsForAttributeOnBeforeSearchByParentCategory(CategoryCode: Code[20]; AttributeID: Integer; var IsHandled: Boolean)
    begin
    end;
}

