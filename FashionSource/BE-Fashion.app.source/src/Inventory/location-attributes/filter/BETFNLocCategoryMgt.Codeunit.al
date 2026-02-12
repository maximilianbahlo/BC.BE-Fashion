codeunit 5079292 "BET FN Loc Category Mgt"
{
    EventSubscriberInstance = Manual;
    Access = Public;
    Permissions = tabledata "BET FN Location Attr Category" = rmid;

    var
        TempLocationCategory: Record "BET FN Location Attr Category" temporary;

    procedure UpdatePresentationOrder()
    var
        LocationCategory: Record "BET FN Location Attr Category";
    begin
        TempLocationCategory.Reset();
        TempLocationCategory.DeleteAll();

        // This is to cleanup wrong created blank entries created by an import mistake
        if LocationCategory.Get('') then
            LocationCategory.Delete();

        if LocationCategory.FindSet(false) then
            repeat
                TempLocationCategory.TransferFields(LocationCategory);
                TempLocationCategory.Insert();
            until LocationCategory.Next() = 0;
        UpdatePresentationOrderIterative();
    end;

    local procedure UpdatePresentationOrderIterative()
    var
        LocationCategory: Record "BET FN Location Attr Category";
        TempCurLocationCategory: Record "BET FN Location Attr Category" temporary;
        TempStack: Record TempStack temporary;
        CurLocationCategoryID: RecordId;
        HasChildren: Boolean;
        Indentation: Integer;
        PresentationOrder: Integer;
    begin
        PresentationOrder := 0;

        TempCurLocationCategory.Copy(TempLocationCategory, true);

        TempLocationCategory.SetCurrentKey("Parent Category");
        TempLocationCategory.Ascending(false);
        TempLocationCategory.SetRange("Parent Category", '');
        if TempLocationCategory.FindSet(false) then
            repeat
                TempStack.Push(TempLocationCategory.RecordId());
            until TempLocationCategory.Next() = 0;

        while TempStack.Pop(CurLocationCategoryID) do begin
            TempCurLocationCategory.Get(CurLocationCategoryID);
            HasChildren := false;

            TempLocationCategory.SetRange("Parent Category", TempCurLocationCategory.Code);
            if TempLocationCategory.FindSet(false) then
                repeat
                    TempStack.Push(TempLocationCategory.RecordId());
                    HasChildren := true;
                until TempLocationCategory.Next() = 0;

            if TempCurLocationCategory."Parent Category" <> '' then begin
                TempLocationCategory.Get(TempCurLocationCategory."Parent Category");
                Indentation := TempLocationCategory.Indentation + 1;
            end else
                Indentation := 0;
            PresentationOrder := PresentationOrder + 10000;

            if (TempCurLocationCategory."Presentation Order" <> PresentationOrder) or
               (TempCurLocationCategory.Indentation <> Indentation) or (TempCurLocationCategory."Has Children" <> HasChildren)
            then begin
                LocationCategory.Get(TempCurLocationCategory.Code);
                LocationCategory.Validate("Presentation Order", PresentationOrder);
                LocationCategory.Validate(Indentation, Indentation);
                LocationCategory.Validate("Has Children", HasChildren);
                LocationCategory.Modify();
                TempLocationCategory.Get(TempCurLocationCategory.Code);
                TempLocationCategory.Validate("Presentation Order", PresentationOrder);
                TempLocationCategory.Validate(Indentation, Indentation);
                TempLocationCategory.Validate("Has Children", HasChildren);
                TempLocationCategory.Modify();
            end;
        end;
    end;

    procedure DoesValueExistInLocationCategories(Text: Code[20]; var LocationCategory: Record "BET FN Location Attr Category"): Boolean
    begin
        LocationCategory.Reset();
        LocationCategory.SetFilter(Code, '@' + Text);
        exit(LocationCategory.FindSet());
    end;

    procedure CalcPresentationOrder(var LocationCategory: Record "BET FN Location Attr Category")
    var
        LocationCategoryNext: Record "BET FN Location Attr Category";
        LocationCategoryPrev: Record "BET FN Location Attr Category";
        LocationCategorySearch: Record "BET FN Location Attr Category";
        LocationCategoryNextExists: Boolean;
        LocationCategoryPrevExists: Boolean;
    begin
        if LocationCategory.HasChildren() then begin
            LocationCategory."Presentation Order" := 0;
            exit;
        end;

        LocationCategoryPrev.SetRange("Parent Category", LocationCategory."Parent Category");
        LocationCategoryPrev.SetFilter(Code, '<%1', LocationCategory.Code);
        LocationCategoryPrevExists := LocationCategoryPrev.FindLast();
        if not LocationCategoryPrevExists then
            LocationCategoryPrevExists := LocationCategoryPrev.Get(LocationCategory."Parent Category")
        else
            LocationCategoryPrev.Get(GetLastChildCode(LocationCategoryPrev.Code));

        LocationCategoryNext.SetRange("Parent Category", LocationCategory."Parent Category");
        LocationCategoryNext.SetFilter(Code, '>%1', LocationCategory.Code);
        LocationCategoryNextExists := LocationCategoryNext.FindFirst();
        if not LocationCategoryNextExists and LocationCategoryPrevExists then begin
            LocationCategoryNext.Reset();
            LocationCategoryNext.SetCurrentKey("Presentation Order");
            LocationCategoryNext.SetFilter(Code, '<>%1', LocationCategory.Code);
            LocationCategoryNext.SetFilter("Presentation Order", '>%1', LocationCategoryPrev."Presentation Order");
            LocationCategoryNextExists := LocationCategoryNext.FindFirst();
        end;

        case true of
            not LocationCategoryPrevExists and not LocationCategoryNextExists:
                LocationCategory."Presentation Order" := 10000;
            not LocationCategoryPrevExists and LocationCategoryNextExists:
                LocationCategory."Presentation Order" := LocationCategoryNext."Presentation Order" div 2;
            LocationCategoryPrevExists and not LocationCategoryNextExists:
                LocationCategory."Presentation Order" := LocationCategoryPrev."Presentation Order" + 10000;
            LocationCategoryPrevExists and LocationCategoryNextExists:
                LocationCategory."Presentation Order" := (LocationCategoryPrev."Presentation Order" + LocationCategoryNext."Presentation Order") div 2;
        end;

        LocationCategorySearch.SetRange("Presentation Order", LocationCategory."Presentation Order");
        LocationCategorySearch.SetFilter(Code, '<>%1', LocationCategory.Code);
        if not LocationCategorySearch.IsEmpty() then
            LocationCategory."Presentation Order" := 0;

    end;

    procedure CheckPresentationOrder()
    var
        LocationCategory: Record "BET FN Location Attr Category";
    begin
        LocationCategory.SetRange("Presentation Order", 0);
        if not LocationCategory.IsEmpty() then
            UpdatePresentationOrder();
    end;

    local procedure GetLastChildCode(ParentCode: Code[20]) ChildCode: Code[20]
    var
        LocationCategory: Record "BET FN Location Attr Category";
        TempStack: Record TempStack temporary;
        RecId: RecordId;
    begin
        ChildCode := ParentCode;

        LocationCategory.Ascending(false);
        LocationCategory.SetRange("Parent Category", ParentCode);
        if LocationCategory.FindSet() then
            repeat
                TempStack.Push(LocationCategory.RecordId());
            until LocationCategory.Next() = 0;

        while TempStack.Pop(RecId) do begin
            LocationCategory.Get(RecId);
            ChildCode := LocationCategory.Code;

            LocationCategory.SetRange("Parent Category", LocationCategory.Code);
            if LocationCategory.FindSet() then
                repeat
                    TempStack.Push(LocationCategory.RecordId());
                until LocationCategory.Next() = 0;
        end;
    end;
}

