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
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field("Statistic Colour Description"; Rec."Statistic Colour Description")
                {
                    ToolTip = 'Specifies the Statistic Colour Description.';
                    Visible = false;
                }
                field(Picture; Rec.Picture)
                {
                    ToolTip = 'Specifies the Picture.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ToolTip = 'Specifies the RGB-Value.';
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                    ToolTip = 'Specifies the RGB-Value (Red).';
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                    ToolTip = 'Specifies the RGB-Value (Green).';
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                    ToolTip = 'Specifies the RGB-Value (Blue).';
                }
            }
        }
        area(FactBoxes)
        {
            part(ColorPicker; "BET FN Color Picker")
            {
                Caption = 'Color Picker';
                Visible = true;
                SubPageLink = Code = field(Code);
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
        area(Navigation)
        {
            group("Co&lours")
            {
                Caption = 'Colours';
                action("Vendor Colours")
                {
                    Caption = 'Vendor Colours';
                    ToolTip = 'Vendor Colours';
                    Image = Category;
                    RunObject = page "BET FN Vendor Colours";
                    RunPageLink = "Colour Code" = field(Code);
                    RunPageView = sorting("Colour Code");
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
                    Caption = 'Run Validate Colour Pictures';
                    ToolTip = 'Run Validate Colour Pictures';
                    Image = UpdateDescription;

                    trigger OnAction()
                    var
                        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
                    begin
                        BETFNColourFunctionsFN.ValidateColourPictureInColourList()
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

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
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

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="Colour_PT">VAR Record "BET FN Colour".</param>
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

