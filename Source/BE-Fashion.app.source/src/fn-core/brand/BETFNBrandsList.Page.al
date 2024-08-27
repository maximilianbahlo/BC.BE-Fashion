/// <summary>
/// 
/// Modules: [brand]
/// </summary>
page 5079226 "BET FN Brands List"
{
    // BEDAV USC 22.07.14 - Fktn. GetSelectionFilter, SetSelection
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
    Caption = 'Brands';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Brand";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Picture2; Rec.Picture2)
                {
                    Editable = false;
                    ToolTip = 'Specifies the Picture.';
                }
                field("Own Brand"; Rec."Own Brand")
                {
                    ToolTip = 'Specifies if the brand is a home brand.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1906398807; "BET FN Brand Picture Part")
            {
                SubPageLink = Code = field(Code);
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
        area(Processing)
        {
            action("Upload Picture")
            {
                Caption = 'Upload Picture';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload a picture.';

                trigger OnAction()
                var
                    BETFNBrandManagement: Codeunit "BET FN Brand Management";
                begin
                    BETFNBrandManagement.UploadBrandPicture(Rec);
                    CurrPage.Update();
                end;
            }
            action("Download Picture")
            {
                Caption = 'Download Picture';
                Image = ExportAttachment;
                ToolTip = 'Download Picture';
                trigger OnAction()
                var
                    BETFNBrandManagement: Codeunit "BET FN Brand Management";
                begin
                    BETFNBrandManagement.DownloadBrandPictures(Rec);
                end;
            }
        }
        area(Navigation)
        {
            action("&Vendors")
            {
                Caption = 'Vendors';
                Image = Vendor;
                RunObject = page "BET FN Brands Assigned";
                RunPageLink = "Brand Code" = field(Code);
                RunPageView = sorting("Brand Code");
                ToolTip = 'Vendors';
            }

        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Vendors_Promoted"; "&Vendors")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());

        // [licensing]
        CheckLicence();
    end;

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        Brand_LT: Record "BET FN Brand";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(Brand_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForBrand_FN(Brand_LT));
    end;

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="Brand_PT">VAR Record "BET FN Brand".</param>
    procedure SetSelection(var Brand_PT: Record "BET FN Brand")
    begin
        CurrPage.SetSelectionFilter(Brand_PT);
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

