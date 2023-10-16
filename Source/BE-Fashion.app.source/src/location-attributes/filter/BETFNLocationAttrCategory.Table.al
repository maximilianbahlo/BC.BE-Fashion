table 5079274 "BET FN Location Attr Category"
{
    Caption = 'Location Attribute Category';
    LookupPageID = "BET FN Loc Attr Categories";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            DataClassification = CustomerContent;
        }
        field(2; "Parent Category"; Code[20])
        {
            Caption = 'Parent Category';
            TableRelation = "BET FN Location Attr Category";
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;
        }
        field(9; Indentation; Integer)
        {
            Caption = 'Indentation';
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(10; "Presentation Order"; Integer)
        {
            Caption = 'Presentation Order';
            DataClassification = CustomerContent;
        }
        field(11; "Has Children"; Boolean)
        {
            Caption = 'Has Children';
            DataClassification = CustomerContent;
        }
        field(12; "Last Modified Date Time"; DateTime)
        {
            Caption = 'Last Modified Date Time';
            Editable = false;
            DataClassification = CustomerContent;
        }
        // field(8000; Id; Guid)
        // {
        //     Caption = 'Id';
        //     ObsoleteState = Pending;
        //     ObsoleteReason = 'This functionality will be replaced by the systemID field';
        //     ObsoleteTag = '15.0';
        // }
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
        DeleteWithChildrenErr: Label 'You cannot delete this location category because it has child location categories.';
        DeleteLocationInheritedAttributesQst: Label 'One or more locations belong to location category ''''%1''''.\\Do you want to delete the inherited location attributes for the locations in question? ', Comment = '%1 - location category code';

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
            exit('Strong');

        if HasChildren() then
            exit('Strong');

        exit('');
    end;

    local procedure UpdateDeletedCategoryLocations()
    var
        CategoryLocation: Record Location;
        TempCategoryLocationAttributeValue: Record "BET FN Loc Attr Value" temporary;
        LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
        DeleteLocationInheritedAttributes: Boolean;
    begin
        CategoryLocation.SetRange("BET FN Location Category Code", Code);
        if CategoryLocation.IsEmpty() then
            exit;
        DeleteLocationInheritedAttributes := Confirm(StrSubstNo(DeleteLocationInheritedAttributesQst, Code));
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
                LocationCategory.Modify();
            until LocationCategory.Next() = 0;
    end;
}

