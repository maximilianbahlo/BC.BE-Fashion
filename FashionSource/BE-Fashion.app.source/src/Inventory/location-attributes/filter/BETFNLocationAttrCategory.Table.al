table 5079274 "BET FN Location Attr Category"
{
    Caption = 'Location Attribute Category';
    LookupPageId = "BET FN Loc Attr Categories";
    DrillDownPageId = "BET FN Loc Attr Categories";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Loc Attr Value" = r,
                      tabledata "BET FN Loc Attr Value Mapping" = rd,
                      tabledata "BET FN Location Attr Category" = r,
                      tabledata "Location" = rm;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the code for the location category.';
        }
        field(2; "Parent Category"; Code[20])
        {
            Caption = 'Parent Category';
            TableRelation = "BET FN Location Attr Category";
            ToolTip = 'Specifies the location category that this location category belongs to. Location attributes that are assigned to a parent location category also apply to the child location category.';
            trigger OnValidate()
            var
                LocationCategory: Record "BET FN Location Attr Category";
                LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
                ParentCategory: Code[20];
            begin
                ParentCategory := "Parent Category";
                while LocationCategory.Get(ParentCategory) do begin
                    if LocationCategory.Code = Code then
                        Error(CyclicInheritanceErr);
                    ParentCategory := LocationCategory."Parent Category";
                end;
                if "Parent Category" <> xRec."Parent Category" then
                    LocationAttributeManagement.UpdateCategoryAttributesAfterChangingParentCategory(Code, "Parent Category", xRec."Parent Category");
            end;
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the location category.';
        }
        field(9; Indentation; Integer)
        {
            Caption = 'Indentation';
            MinValue = 0;
        }
        field(10; "Presentation Order"; Integer)
        {
            Caption = 'Presentation Order';
        }
        field(11; "Has Children"; Boolean)
        {
            Caption = 'Has Children';
        }
        field(12; "Last Modified Date Time"; DateTime)
        {
            Caption = 'Last Modified Date Time';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Parent Category")
        {
        }
        key(Key3; "Presentation Order")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if HasChildren() then
            Error(DeleteWithChildrenErr);

        UpdateDeletedCategoryLocations();
        DeleteAssignedAttributes();
    end;

    trigger OnInsert()
    begin
        TestField(Code);
        UpdateIndentation();
        LocationCategoryManagement.CalcPresentationOrder(Rec);
        "Last Modified Date Time" := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        UpdateIndentation();
        LocationCategoryManagement.CalcPresentationOrder(Rec);
        "Last Modified Date Time" := CurrentDateTime();
    end;

    trigger OnRename()
    begin
        "Presentation Order" := 0;
        "Last Modified Date Time" := CurrentDateTime();
    end;

    var
        LocationCategoryManagement: Codeunit "BET FN Loc Category Mgt";
        CyclicInheritanceErr: Label 'An location category cannot be a parent of itself or any of its children.';
        DeleteLocationInheritedAttributesQst: Label 'One or more locations belong to location category ''''%1''''.\\Do you want to delete the inherited location attributes for the locations in question? ', Comment = '%1 - location category code';
        DeleteWithChildrenErr: Label 'You cannot delete this location category because it has child location categories.';

    procedure HasChildren(): Boolean
    var
        LocationCategory: Record "BET FN Location Attr Category";
    begin
        LocationCategory.SetRange("Parent Category", Code);
        exit(not LocationCategory.IsEmpty())
    end;

    procedure GetStyleText(): Text
    begin
        if Indentation = 0 then
            exit(Format(PageStyle::Strong));

        if HasChildren() then
            exit(Format(PageStyle::Strong));

        exit('');
    end;

    local procedure UpdateDeletedCategoryLocations()
    var
        TempCategoryLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
        CategoryLocation: Record Location;
        LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        DeleteLocationInheritedAttributes: Boolean;
    begin
        CategoryLocation.SetRange("BET FN Location Category Code", Code);
        if CategoryLocation.IsEmpty() then
            exit;
        DeleteLocationInheritedAttributes := ConfirmManagement.GetResponse(StrSubstNo(DeleteLocationInheritedAttributesQst, Code), false);
        if DeleteLocationInheritedAttributes then
            TempCategoryLocationAttributeValue.LoadCategoryAttributesFactBoxData(Code);
        if CategoryLocation.Find('-') then
            repeat
                CategoryLocation.Validate("BET FN Location Category Code", '');
                CategoryLocation.Modify();
                if DeleteLocationInheritedAttributes then
                    LocationAttributeManagement.DeleteLocationAttributeValueMapping(CategoryLocation, TempCategoryLocationAttributeValue);
            until CategoryLocation.Next() = 0;
    end;

    local procedure DeleteAssignedAttributes()
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        LocationAttributeValueMapping.SetRange("Table ID", Database::"BET FN Location Attr Category");
        LocationAttributeValueMapping.SetRange(Code, Code);
        LocationAttributeValueMapping.DeleteAll();
    end;

    local procedure UpdateIndentation()
    var
        ParentLocationCategory: Record "BET FN Location Attr Category";
    begin
        if ParentLocationCategory.Get("Parent Category") then
            UpdateIndentationTree(ParentLocationCategory.Indentation + 1)
        else
            UpdateIndentationTree(0);
    end;

    procedure UpdateIndentationTree(Level: Integer)
    var
        LocationCategory: Record "BET FN Location Attr Category";
    begin
        Indentation := Level;

        LocationCategory.SetRange("Parent Category", Code);
        if LocationCategory.FindSet() then
            repeat
                LocationCategory.UpdateIndentationTree(Level + 1);
            until LocationCategory.Next() = 0;
    end;
}

