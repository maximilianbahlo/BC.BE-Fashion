page 5079397 "BET FN Loc Attr Value Selects"
{
    Caption = 'Location Attribute Values';
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Loc Attr Value Select";
    SourceTableTemporary = true;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Loc Attr Value" = rid,
                      tabledata "BET FN Loc Attr Value Mapping" = rmid,
                      tabledata "BET FN Location Attribute" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Attribute Name"; Rec."Attribute Name")
                {
                    AssistEdit = false;
                    Caption = 'Attribute';
                    TableRelation = "BET FN Location Attribute".Name where(Blocked = const(false));
                    ToolTip = 'Specifies the Location attribute.';

                    trigger OnValidate()
                    var
                        LocationAttribute: Record "BET FN Location Attribute";
                        LocationAttributeValue: Record "BET FN Loc Attr Value";
                        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
                    begin
                        OnBeforeCheckAttributeName(Rec, RelatedRecordCode);

                        if xRec."Attribute Name" <> '' then begin
                            xRec.FindLocationAttributeByName(LocationAttribute);
                            DeleteLocationAttributeValueMapping(LocationAttribute.ID);
                        end;

                        if not Rec.FindAttributeValue(LocationAttributeValue) then
                            Rec.InsertLocationAttributeValue(LocationAttributeValue, Rec);

                        if LocationAttributeValue.Get(LocationAttributeValue."Attribute ID", LocationAttributeValue.ID) then begin
                            LocationAttributeValueMapping.Reset();
                            LocationAttributeValueMapping.Init();
                            LocationAttributeValueMapping."Table ID" := Database::Location;
                            LocationAttributeValueMapping.Code := RelatedRecordCode;
                            LocationAttributeValueMapping."Location Attribute ID" := LocationAttributeValue."Attribute ID";
                            LocationAttributeValueMapping."Location Attribute Value ID" := LocationAttributeValue.ID;

                            OnBeforeLocationAttributeValueMappingInsert(LocationAttributeValueMapping, LocationAttributeValue, Rec);
                            LocationAttributeValueMapping.Insert();
                        end;
                    end;
                }
                field(Value; Rec.Value)
                {
                    Caption = 'Value';
                    TableRelation = if ("Attribute Type" = const(Option)) "BET FN Loc Attr Value".Value where("Attribute ID" = field("Attribute ID"), Blocked = const(false));
                    ToolTip = 'Specifies the value of the Location attribute.';

                    trigger OnValidate()
                    var
                        LocationAttribute: Record "BET FN Location Attribute";
                        LocationAttributeValue: Record "BET FN Loc Attr Value";
                        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
                    begin
                        if not Rec.FindAttributeValue(LocationAttributeValue) then
                            Rec.InsertLocationAttributeValue(LocationAttributeValue, Rec);

                        LocationAttributeValueMapping.SetRange("Table ID", Database::Location);
                        LocationAttributeValueMapping.SetRange(Code, RelatedRecordCode);
                        LocationAttributeValueMapping.SetRange("Location Attribute ID", LocationAttributeValue."Attribute ID");
                        if LocationAttributeValueMapping.FindFirst() then begin
                            LocationAttributeValueMapping."Location Attribute Value ID" := LocationAttributeValue.ID;
                            OnBeforeLocationAttributeValueMappingModify(LocationAttributeValueMapping, LocationAttributeValue, RelatedRecordCode);
                            LocationAttributeValueMapping.Modify();
                            OnAfterLocationAttributeValueMappingModify(LocationAttributeValueMapping, Rec);
                        end;

                        LocationAttribute.Get(Rec."Attribute ID");
                        if LocationAttribute.Type <> LocationAttribute.Type::Option then
                            if Rec.FindAttributeValueFromRecord(LocationAttributeValue, xRec) then
                                if not LocationAttributeValue.HasBeenUsed() then
                                    LocationAttributeValue.Delete();
                    end;
                }
            }
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        DeleteLocationAttributeValueMapping(Rec."Attribute ID");
    end;

    trigger OnOpenPage()
    begin
        CurrPage.Editable(true);
    end;

    protected var
        RelatedRecordCode: Code[10];

    /// <summary>
    /// Load the Attributes for the "BET FN Loc Attr Value Editor"
    /// </summary>
    /// <param name="LocationCode">The Code of the Location</param>
    procedure LoadAttributes(LocationCode: Code[10])
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
        TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        RelatedRecordCode := LocationCode;
        LocationAttributeValueMapping.SetRange("Table ID", Database::Location);
        LocationAttributeValueMapping.SetRange(Code, LocationCode);
        if LocationAttributeValueMapping.FindSet() then
            repeat
                LocationAttributeValue.Get(LocationAttributeValueMapping."Location Attribute ID", LocationAttributeValueMapping."Location Attribute Value ID");
                TempLocationAttributeValue.TransferFields(LocationAttributeValue);
                OnLoadAttributesOnBeforeTempLocationAttributeValueInsert(TempLocationAttributeValue, LocationAttributeValueMapping, RelatedRecordCode);
                TempLocationAttributeValue.Insert();
            until LocationAttributeValueMapping.Next() = 0;

        Rec.PopulateLocationAttributeValueSelection(TempLocationAttributeValue, Database::Location, LocationCode);
    end;

    local procedure DeleteLocationAttributeValueMapping(AttributeToDeleteID: Integer)
    var
        LocationAttribute: Record "BET FN Location Attribute";
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        LocationAttributeValueMapping.SetRange("Table ID", Database::Location);
        LocationAttributeValueMapping.SetRange(Code, RelatedRecordCode);
        LocationAttributeValueMapping.SetRange("Location Attribute ID", AttributeToDeleteID);
        if LocationAttributeValueMapping.FindFirst() then begin
            LocationAttributeValueMapping.Delete();
            OnAfterLocationAttributeValueMappingDelete(AttributeToDeleteID, RelatedRecordCode, Rec);
        end;

        LocationAttribute.Get(AttributeToDeleteID);
        LocationAttribute.RemoveUnusedArbitraryValues();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterLocationAttributeValueMappingDelete(AttributeToDeleteID: Integer; RelatedRecordCode: Code[20]; LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterLocationAttributeValueMappingModify(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeLocationAttributeValueMappingInsert(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; LocationAttributeValue: Record "BET FN Loc Attr Value"; LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeLocationAttributeValueMappingModify(var LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; LocationAttributeValue: Record "BET FN Loc Attr Value"; RelatedRecordCode: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLoadAttributesOnBeforeTempLocationAttributeValueInsert(var TempLocationAttributeValue: Record "BET FN Loc Attr Value" temporary; LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping"; RelatedRecordCode: Code[20]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckAttributeName(var LocationAttributeValueSelection: Record "BET FN Loc Attr Value Select"; RelatedRecordCode: Code[20]);
    begin
    end;
}

