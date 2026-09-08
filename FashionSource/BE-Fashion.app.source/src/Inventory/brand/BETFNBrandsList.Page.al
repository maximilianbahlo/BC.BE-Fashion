/// <summary>
/// 
/// Modules: [brand]
/// </summary>
page 5079226 "BET FN Brands List"
{
    AccessByPermission = tabledata "BET FN Brand" = r;
    ApplicationArea = All;
    Caption = 'Brands';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Brand";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Brand" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Picture2; Rec.Picture2)
                {
                    Editable = false;
                }
                field("Own Brand"; Rec."Own Brand")
                {
                }
                field(Description; Rec.Description)
                {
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
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        CurrPage.Editable(not CurrPage.LookupMode());

        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        Brand: Record "BET FN Brand";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(Brand);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(Brand, Brand.FieldNo(Code)));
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
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

