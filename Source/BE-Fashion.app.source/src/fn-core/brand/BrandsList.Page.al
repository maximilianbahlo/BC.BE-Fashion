page 5079226 "Brands List"
{
    // BEDAV USC 22.07.14 - Fktn. GetSelectionFilter, SetSelection
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter" geändert (COD46 -> COD5079425)

    Caption = 'Brands List';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = Brand;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field("Own Brand"; "Own Brand")
                {
                }
                field(Picture; Picture)
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control1906398807; "Brand Picture Part")
            {
                SubPageLink = Code = FIELD(Code);
                Visible = true;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Brands")
            {
                Caption = '&Brands';
                action("&Vendors")
                {
                    Caption = '&Vendors';
                    Image = Vendor;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Brands Assigned";
                    RunPageLink = "Brand Code" = FIELD(Code);
                    RunPageView = SORTING("Brand Code");
                }
                action("&Picture")
                {
                    Caption = '&Picture';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Brand Picture Part";
                    RunPageLink = Code = FIELD(Code);
                    Visible = true;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Brand_LT: Record Brand;
    begin
        if Brand_LT.Get(Code) then
            CalcFields(Picture);
    end;

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    [Scope('OnPrem')]
    procedure GetSelectionFilter(): Text
    var
        Brand_LT: Record Brand;
        SelectionFilterManagement_LC: Codeunit "SelectionFilterManagement Fct.";
    begin
        // BEDAV USC 22.07.14..
        CurrPage.SetSelectionFilter(Brand_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForBrand_FN(Brand_LT));
        // ..BEDAV USC 22.07.14
    end;

    [Scope('OnPrem')]
    procedure SetSelection(var Brand_PT: Record Brand)
    begin
        // BEDAV USC 22.07.14
        CurrPage.SetSelectionFilter(Brand_PT);
    end;
}

