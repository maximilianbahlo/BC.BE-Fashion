page 5079339 "BET FN Location Attr Factbox"
{
    Caption = 'Location Attributes';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "BET FN Loc Attr Value";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control2)
            {
                ShowCaption = false;
                field(Attribute; Rec.GetAttributeNameInCurrentLanguage())
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Attribute';
                    ToolTip = 'Specifies the name of the location attribute.';
                    Visible = TranslatedValuesVisible;
                }
                field(Value; Rec.GetValueInCurrentLanguage())
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Value';
                    ToolTip = 'Specifies the value of the location attribute.';
                    Visible = TranslatedValuesVisible;
                }
                field("Attribute Name"; Rec."Attribute Name")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Attribute';
                    ToolTip = 'Specifies the name of the location attribute.';
                    Visible = not TranslatedValuesVisible;
                }
                field(RawValue; Rec.Value)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Value';
                    ToolTip = 'Specifies the value of the location attribute.';
                    Visible = not TranslatedValuesVisible;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Edit)
            {
                AccessByPermission = TableData "BET FN Location Attribute" = R;
                ApplicationArea = Basic, Suite;
                Caption = 'Edit';
                Image = Edit;
                ToolTip = 'Edit Locations attributes that help to describe the location.';
                Visible = IsLocation;

                trigger OnAction()
                var
                    Location: Record Location;
                begin
                    if not IsLocation then
                        exit;
                    if not Location.Get(ContextValue) then
                        exit;
                    Page.RunModal(Page::"BET FN Loc Attr Value Editor", Location);
                    CurrPage.SaveRecord();
                    LoadlocationAttributesData(ContextValue);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetAutoCalcFields("Attribute Name");
        TranslatedValuesVisible := ClientTypeManagement.GetCurrentClientType() <> ClientType::Phone;
        IsVisible := true;
        if LocationAttrCode <> '' then begin
            LoadLocationAttributesData(LocationAttrCode);
            LocationAttrCode := '';
        end;

        if CategoryAttrCode <> '' then begin
            LoadCategoryAttributesData(CategoryAttrCode);
            CategoryAttrCode := '';
        end;
    end;

    var
        ClientTypeManagement: Codeunit "Client Type Management";
        TranslatedValuesVisible: Boolean;
        ContextType: Option "None",Location,Category;
        ContextValue: Code[20];
        IsLocation: Boolean;
        IsVisible: Boolean;
        LocationAttrCode: Code[20];
        CategoryAttrCode: Code[20];

    procedure LoadLocationAttributesData(KeyValue: Code[20])
    begin
        if not IsVisible then begin
            LocationAttrCode := KeyValue;
            exit;
        end;
        Rec.LoadLocationAttributesFactBoxData(KeyValue);
        SetContext(ContextType::Location, KeyValue);
        CurrPage.Update(false);
    end;

    procedure LoadCategoryAttributesData(CategoryCode: Code[20])
    begin
        if not IsVisible then begin
            CategoryAttrCode := CategoryCode;
            exit;
        end;
        Rec.LoadCategoryAttributesFactBoxData(CategoryCode);
        SetContext(ContextType::Category, CategoryCode);
        CurrPage.Update(false);
    end;

    local procedure SetContext(NewType: Option; NewValue: Code[20])
    begin
        ContextType := NewType;
        ContextValue := NewValue;
        IsLocation := ContextType = ContextType::Location;
    end;
}

