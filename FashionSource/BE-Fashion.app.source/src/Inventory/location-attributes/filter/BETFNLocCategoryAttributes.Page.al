page 5079407 "BET FN Loc Category Attributes"
{
    Caption = 'Location Category Attributes';
    LinksAllowed = false;
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "BET FN Loc Attr Value Select";
    SourceTableTemporary = true;
    SourceTableView = sorting("Inheritance Level", "Attribute Name")
                      order(ascending);
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Loc Attr Value" = ri,
                      tabledata "BET FN Loc Attr Value Mapping" = rmid,
                      tabledata "BET FN Location Attr Category" = r,
                      tabledata "BET FN Location Attribute" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                Enabled = RowEditable;
                ShowCaption = false;
                field("Attribute Name"; Rec."Attribute Name")
                {
                    AssistEdit = false;
                    Caption = 'Attribute';
                    StyleExpr = StyleTxt;
                    TableRelation = "BET FN Location Attribute".Name where(Blocked = const(false));
                    trigger OnValidate()
                    begin
                        PersistInheritanceData();
                    end;
                }
                field(Value; Rec.Value)
                {
                    Caption = 'Default Value';
                    StyleExpr = StyleTxt;
                    TableRelation = if ("Attribute Type" = const(Option)) "BET FN Loc Attr Value".Value where("Attribute ID" = field("Attribute ID"),
                                                                                                            Blocked = const(false));
                    trigger OnValidate()
                    begin
                        PersistInheritanceData();
                        ChangeDefaultValue();
                    end;
                }
                field("Inherited-From Key Value"; Rec."Inherited-From Key Value")
                {
                    Caption = 'Inherited From';
                    Editable = false;
                    StyleExpr = StyleTxt;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateProperties();
    end;

    trigger OnAfterGetRecord()
    begin
        UpdateProperties();
    end;

    trigger OnClosePage()
    begin
        TempRecentlyLocationAttributeValueMapping.DeleteAll();
    end;

    trigger OnDeleteRecord(): Boolean
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        TempLocationAttributeValueToDelete: Record "BET FN Loc Attr Value" temporary;
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if Rec."Inherited-From Key Value" <> '' then
            Error(DeleteInheritedAttribErr);

        LocationAttributeValueMapping.SetRange("Table ID", Database::"BET FN Location Attr Category");
        LocationAttributeValueMapping.SetRange(Code, LocationCategoryCode);
        LocationAttributeValueMapping.SetRange("Location Attribute ID", Rec."Attribute ID");
        LocationAttributeValueMapping.FindFirst();
        if LocationAttributeManagement.SearchCategoryLocationsForAttribute(LocationCategoryCode, Rec."Attribute ID") then
            if ConfirmManagement.GetResponse(StrSubstNo(DeleteLocationInheritedParentCategoryAttributesQst, LocationCategoryCode), false) then begin
                LocationAttributeValue.SetRange("Attribute ID", Rec."Attribute ID");
                LocationAttributeValue.SetRange(ID, LocationAttributeValueMapping."Location Attribute Value ID");
                LocationAttributeValue.FindFirst();
                TempLocationAttributeValueToDelete.TransferFields(LocationAttributeValue);
                TempLocationAttributeValueToDelete.Insert();
                DeleteRecentlyLocationAttributeValueMapping(Rec."Attribute ID");
                LocationAttributeManagement.DeleteCategoryLocationsAttributeValueMapping(TempLocationAttributeValueToDelete, LocationCategoryCode);
            end;
        LocationAttributeValueMapping.Delete();
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary;
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
    begin
        if LocationCategoryCode <> '' then begin
            LocationAttributeValueMapping."Table ID" := Database::"BET FN Location Attr Category";
            LocationAttributeValueMapping.Code := CopyStr(LocationCategoryCode, 1, 10);
            LocationAttributeValueMapping."Location Attribute ID" := Rec."Attribute ID";
            LocationAttributeValueMapping."Location Attribute Value ID" := Rec.GetAttributeValueID(TempLocationAttributeValueToInsert);
            OnInsertRecordOnBeforeLocationAttributeValueMappingInsert(LocationAttributeValueMapping, TempLocationAttributeValueToInsert, Rec);
            LocationAttributeValueMapping.Insert();
            LocationAttributeManagement.InsertCategoryLocationsBufferedAttributeValueMapping(
              TempLocationAttributeValueToInsert, TempRecentlyLocationAttributeValueMapping, LocationCategoryCode);
            InsertRecentlyAddedCategoryAttribute(LocationAttributeValueMapping);
        end;
    end;

    var
        RowEditable: Boolean;
        LocationCategoryCode: Code[20];
        ChangingDefaultValueMsg: Label 'The new default value will not apply to locations that use the current location category, ''''%1''''. It will only apply to new locations.', Comment = '%1 - location category code';
        DeleteInheritedAttribErr: Label 'You cannot delete attributes that are inherited from a parent location category.';
        DeleteLocationInheritedParentCategoryAttributesQst: Label 'One or more locations belong to location category ''''%1''''.\\Do you want to delete the inherited location attributes for the locations in question?', Comment = '%1 - location category code,%2 - location category code';
        StyleTxt: Text;

    protected var
        TempRecentlyLocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping" temporary;

    procedure LoadAttributes(CategoryCode: Code[20])
    var
        LocationCategory: Record "BET FN Location Attr Category";
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        CurrentCategoryCode: Code[20];
    begin
        Rec.Reset();
        Rec.DeleteAll();
        if CategoryCode = '' then
            exit;
        SortByInheritance();
        LocationAttributeValueMapping.SetRange("Table ID", Database::"BET FN Location Attr Category");
        SetLocationCategoryCode(CategoryCode);
        CurrentCategoryCode := CategoryCode;
        repeat
            if LocationCategory.Get(CurrentCategoryCode) then begin
                LocationAttributeValueMapping.SetRange(Code, CurrentCategoryCode);
                if LocationAttributeValueMapping.FindSet() then
                    repeat
                        if LocationAttributeValue.Get(
                             LocationAttributeValueMapping."Location Attribute ID", LocationAttributeValueMapping."Location Attribute Value ID")
                        then begin
                            TempLocationAttributeValue.TransferFields(LocationAttributeValue);

                            OnLoadAttributesOnBeforeTempLocationAttributeValueInsert(LocationAttributeValueMapping, TempLocationAttributeValue);
                            if TempLocationAttributeValue.Insert() then
                                if not AttributeExists(TempLocationAttributeValue."Attribute ID") then begin
                                    if CurrentCategoryCode = LocationCategoryCode then
                                        Rec.InsertRecord(TempLocationAttributeValue, Database::"BET FN Location Attr Category", '')
                                    else
                                        Rec.InsertRecord(TempLocationAttributeValue, Database::"BET FN Location Attr Category", CurrentCategoryCode);
                                    Rec."Inheritance Level" := LocationCategory.Indentation;
                                    Rec.Modify();
                                end;
                        end
                    until LocationAttributeValueMapping.Next() = 0;
                CurrentCategoryCode := LocationCategory."Parent Category";
            end else
                CurrentCategoryCode := '';
        until CurrentCategoryCode = '';
        Rec.Reset();
        SortByInheritance();
        CurrPage.Update(false);
    end;

    procedure SaveAttributes(CategoryCode: Code[20])
    var
        LocationAttribute: Record "BET FN Location Attribute";
        TempNewCategLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
        TempNewLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
        TempOldCategLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
    begin
        if CategoryCode = '' then
            exit;
        TempOldCategLocationAttributeValue.LoadCategoryAttributesFactBoxData(CategoryCode);

        Rec.SetRange("Inherited-From Table ID", Database::"BET FN Location Attr Category");
        Rec.SetRange("Inherited-From Key Value", '');
        Rec.PopulateLocationAttributeValue(TempNewLocationAttributeValue);
        LocationAttributeValueMapping.SetRange("Table ID", Database::"BET FN Location Attr Category");
        LocationAttributeValueMapping.SetRange(Code, CategoryCode);
        LocationAttributeValueMapping.DeleteAll();

        if TempNewLocationAttributeValue.FindSet() then
            repeat
                LocationAttributeValueMapping."Table ID" := Database::"BET FN Location Attr Category";
                LocationAttributeValueMapping.Code := CopyStr(CategoryCode, 1, 10);
                LocationAttributeValueMapping."Location Attribute ID" := TempNewLocationAttributeValue."Attribute ID";
                LocationAttributeValueMapping."Location Attribute Value ID" := TempNewLocationAttributeValue.ID;
                OnSaveAttributesOnBeforeLocationAttributeValueMappingInsert(LocationAttributeValueMapping, TempNewLocationAttributeValue);
                LocationAttributeValueMapping.Insert();
                LocationAttribute.Get(LocationAttributeValueMapping."Location Attribute ID");
                LocationAttribute.RemoveUnusedArbitraryValues();
            until TempNewLocationAttributeValue.Next() = 0;

        TempNewCategLocationAttributeValue.LoadCategoryAttributesFactBoxData(CategoryCode);
        LocationAttributeManagement.UpdateCategoryLocationsAttributeValueMapping(
          TempNewCategLocationAttributeValue, TempOldCategLocationAttributeValue, LocationCategoryCode, LocationCategoryCode);
    end;

    local procedure PersistInheritanceData()
    begin
        Rec."Inherited-From Table ID" := Database::"BET FN Location Attr Category";
        CurrPage.SaveRecord();
    end;

    procedure SetLocationCategoryCode(CategoryCode: Code[20])
    begin
        if LocationCategoryCode <> CategoryCode then begin
            LocationCategoryCode := CategoryCode;
            TempRecentlyLocationAttributeValueMapping.DeleteAll();
        end;
    end;

    procedure SortByInheritance()
    begin
        Rec.SetCurrentKey(Rec."Inheritance Level", Rec."Attribute Name");
    end;

    local procedure UpdateProperties()
    begin
        RowEditable := Rec."Inherited-From Key Value" = '';
        if RowEditable then
            StyleTxt := Format(PageStyle::Standard)
        else
            StyleTxt := Format(PageStyle::Strong);
    end;

    local procedure AttributeExists(AttributeID: Integer) AttribExist: Boolean
    begin
        Rec.SetRange("Attribute ID", AttributeID);
        AttribExist := not Rec.IsEmpty();
        Rec.Reset();
    end;

    local procedure ChangeDefaultValue()
    var
        TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary;
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
        LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
    begin
        LocationAttributeValueMapping.SetRange("Table ID", Database::"BET FN Location Attr Category");
        LocationAttributeValueMapping.SetRange(Code, LocationCategoryCode);
        LocationAttributeValueMapping.SetRange("Location Attribute ID", Rec."Attribute ID");
        if LocationAttributeValueMapping.FindFirst() then begin
            LocationAttributeValueMapping."Location Attribute Value ID" := Rec.GetAttributeValueID(TempLocationAttributeValueToInsert);
            LocationAttributeValueMapping.Modify();
        end;

        if IsRecentlyAddedCategoryAttribute(Rec."Attribute ID") then
            UpdateRecentlyLocationAttributeValueMapping(TempLocationAttributeValueToInsert)
        else
            if LocationAttributeManagement.SearchCategoryLocationsForAttribute(LocationCategoryCode, Rec."Attribute ID") then
                Message(StrSubstNo(ChangingDefaultValueMsg, LocationCategoryCode));
    end;

    local procedure InsertRecentlyAddedCategoryAttribute(LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping")
    begin
        TempRecentlyLocationAttributeValueMapping.TransferFields(LocationAttributeValueMapping);
        if TempRecentlyLocationAttributeValueMapping.Insert() then;
    end;

    local procedure IsRecentlyAddedCategoryAttribute(AttributeID: Integer): Boolean
    begin
        TempRecentlyLocationAttributeValueMapping.SetRange("Location Attribute ID", AttributeID);
        exit(not TempRecentlyLocationAttributeValueMapping.IsEmpty())
    end;

    local procedure UpdateRecentlyLocationAttributeValueMapping(var TempLocationAttributeValueToInsert: Record "BET FN Loc Attr Value" temporary)
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        TempRecentlyLocationAttributeValueMapping.SetRange("Location Attribute ID", TempLocationAttributeValueToInsert."Attribute ID");
        if TempRecentlyLocationAttributeValueMapping.FindSet() then
            repeat
                LocationAttributeValueMapping.SetRange("Table ID", TempRecentlyLocationAttributeValueMapping."Table ID");
                LocationAttributeValueMapping.SetRange(Code, TempRecentlyLocationAttributeValueMapping.Code);
                LocationAttributeValueMapping.SetRange("Location Attribute ID", TempRecentlyLocationAttributeValueMapping."Location Attribute ID");
                LocationAttributeValueMapping.FindFirst();
                LocationAttributeValueMapping.Validate("Location Attribute Value ID", TempLocationAttributeValueToInsert.ID);
                LocationAttributeValueMapping.Modify();
            until TempRecentlyLocationAttributeValueMapping.Next() = 0;
    end;

    local procedure DeleteRecentlyLocationAttributeValueMapping(AttributeID: Integer)
    begin
        TempRecentlyLocationAttributeValueMapping.SetRange("Location Attribute ID", AttributeID);
        TempRecentlyLocationAttributeValueMapping.DeleteAll();
    end;

    procedure GetLocationCategoryCode(): Code[20]
    begin
        exit(LocationCategoryCode);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertRecordOnBeforeLocationAttributeValueMappingInsert(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; var LocationAttributeValue: Record "BET FN Loc Attr Value"; LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLoadAttributesOnBeforeTempLocationAttributeValueInsert(LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; var TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSaveAttributesOnBeforeLocationAttributeValueMappingInsert(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; LocationAttributeValue: Record "BET FN Loc Attr Value")
    begin
    end;
}

