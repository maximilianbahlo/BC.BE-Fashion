/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079215 "BET FN Colours"
{
    // BEDAV USC 23.07.14 - Fktn. GetSelectionFilter, SetSelection
    // BEDAV USC 14.10.15 - BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter" geändert (COD46 -> COD5079425)
    // beterna KWE 25.04.19 - Code-Isolierung: RGB Value - OnAssistEdit entfernt

    ApplicationArea = All;
    Caption = 'Colours';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Colour";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value.';
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Red).';
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Green).';
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Blue).';
                }
            }
        }
        area(factboxes)
        {
            part(ColorPicker; "BET FN Color Picker")
            {
                Caption = 'Color Picker';
                ApplicationArea = All;
                Visible = true;
                SubPageLink = Code = FIELD(Code);
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Co&lours")
            {
                Caption = 'Colours';
                action("Vendor Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Vendor Colours';
                    Tooltip = 'Vendor Colours';
                    Image = Category;
                    RunObject = Page "BET FN Vendor Colours";
                    RunPageLink = "Colour Code" = FIELD(Code);
                    RunPageView = SORTING("Colour Code");
                    Visible = true;
                }
            }
        }
        area(Processing)
        {
            group("Validate Colour Picture")
            {
                Caption = 'Validate Colour Pictures';
                action("Run Validate Colour Pictures")
                {
                    ApplicationArea = All;
                    Caption = 'Run Validate Colour Pictures';
                    Tooltip = 'Run Validate Colour Pictures';
                    Image = UpdateDescription;

                    trigger OnAction()
                    var
                        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
                    begin
                        BETFNColourFunctionsFN.ValidateColourPictureINColourList()
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Vendor Colours_Promoted"; "Vendor Colours")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();
    end;

    procedure GetSelectionFilter(): Text
    var
        Colour_LT: Record "BET FN Colour";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        // BEDAV USC 23.07.14..
        CurrPage.SetSelectionFilter(Colour_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForColour_FN(Colour_LT));
        // ..BEDAV USC 23.07.14
    end;

    procedure SetSelection(var Colour_PT: Record "BET FN Colour")
    begin
        // BEDAV USC 23.07.14
        CurrPage.SetSelectionFilter(Colour_PT);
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

