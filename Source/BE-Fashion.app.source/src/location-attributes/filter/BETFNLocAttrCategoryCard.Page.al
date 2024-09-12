page 5079408 "BET FN Loc Attr Category Card"
{
    Caption = 'Location Attribute Category Card';
    DeleteAllowed = false;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "BET FN Location Attr Category";
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    NotBlank = true;
                    ToolTip = 'Specifies the location category.';

                    trigger OnValidate()
                    begin
                        if (xRec.Code <> '') and (xRec.Code <> Rec.Code) then
                            CurrPage."BET FN Loc Category Attributes".Page.SaveAttributes(Rec.Code);
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies a description of the location category.';
                }
                field("Parent Category"; Rec."Parent Category")
                {
                    ToolTip = 'Specifies the location category that this location category belongs to. Location attributes that are assigned to a parent location category also apply to the child location category.';

                    trigger OnValidate()
                    begin
                        if (Rec.Code <> '') and (Rec."Parent Category" <> xRec."Parent Category") then
                            PersistCategoryAttributes();
                    end;
                }
            }
            part("BET FN Loc Category Attributes"; "BET FN Loc Category Attributes")
            {
                Caption = 'Attributes';
                ShowFilter = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Delete)
            {
                Caption = 'Delete';
                Enabled = CanDelete;
                Image = Delete;
                ToolTip = 'Delete the record.';

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                begin
                    if ConfirmManagement.GetResponse(StrSubstNo(DeleteQst, Rec.Code), false) then
                        Rec.Delete(true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Delete_Promoted; Delete)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec.Code <> '' then
            CurrPage."BET FN Loc Category Attributes".Page.LoadAttributes(Rec.Code);

        CanDelete := not Rec.HasChildren();
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        CurrPage."BET FN Loc Category Attributes".Page.SetLocationCategoryCode(Rec.Code);
    end;

    trigger OnOpenPage()
    begin
        if Rec.Code <> '' then
            CurrPage."BET FN Loc Category Attributes".Page.LoadAttributes(Rec.Code);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if Rec.Code <> '' then
            CurrPage."BET FN Loc Category Attributes".Page.SaveAttributes(Rec.Code);

        LocationCategoryManagement.CheckPresentationOrder();
    end;

    var
        LocationCategoryManagement: Codeunit "BET FN Loc Category Mgt";
        CanDelete: Boolean;
        DeleteQst: Label 'Delete %1?', Comment = '%1 - location category name';

    local procedure PersistCategoryAttributes()
    begin
        CurrPage."BET FN Loc Category Attributes".Page.SaveAttributes(Rec.Code);
        CurrPage."BET FN Loc Category Attributes".Page.LoadAttributes(Rec.Code);
        CurrPage.Update(true);
    end;
}

