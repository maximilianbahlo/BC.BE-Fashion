/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079215 "BET FN Colours"
{
    AccessByPermission = tabledata "BET FN Colour" = r;
    ApplicationArea = All;
    Caption = 'Colours';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Colour";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Colour" = r;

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
                    Visible = true;
                }
                field("Statistic Colour Description"; Rec."Statistic Colour Description")
                {
                    Visible = true;
                }
                field(Picture; Rec.Picture)
                {
                }
                field("RGB Value"; Rec."RGB Value")
                {
                }
                field("RGB HEX Value"; Rec."RGB Hex Value")
                {
                    ToolTip = 'Specifies the RGB Hex Value.';
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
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
            part("BET FN Fashion Doc Prevw Part"; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Source Table" = const(5079215),
                              "Source SystemId" = field(SystemId),
                              "Default Picture" = const(true);
                Visible = false;
            }
            part("BET FN Colour Picture Part"; "BET FN Colour Picture Part")
            {
                SubPageLink = SystemId = field(SystemId);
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
                action("Season Colours")
                {
                    Caption = 'Season Colours';
                    ToolTip = 'View the season colours for the selected colour.';
                    Image = Category;
                    RunObject = page "BET FN Season Colours";
                    RunPageLink = "Colour Code" = field(Code);
                    RunPageMode = View;
                    RunPageView = sorting("Item No.", "Colour Code", "Season Code");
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

            group("Correct RGB Values")
            {
                Caption = 'Correct RGB Values';
                action("Run Correct Single RGB Values")
                {
                    Caption = 'Run Correct Single RGB Values';
                    Image = UpdateDescription;
                    ToolTip = 'Recalculate single RGB Values from "RGB Value" field for selected colours';
                    Visible = false;

                    trigger OnAction()
                    var
                        Colour: Record "BET FN Colour";
                        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
                    begin
                        CurrPage.SetSelectionFilter(Colour);
                        BETFNColourFunctionsFN.CorrectRGBValueOnColour(Colour);
                    end;
                }
                action("Run Correct RGB Values")
                {
                    Caption = 'Run Correct RGB Value';
                    Image = UpdateDescription;
                    ToolTip = 'Recalculate RGB Value from Single RGB Values for selected colours';
                    Visible = false;

                    trigger OnAction()
                    var
                        Colour: Record "BET FN Colour";
                        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
                    begin
                        CurrPage.SetSelectionFilter(Colour);
                        BETFNColourFunctionsFN.CorrectSingleRGBValueOnColour(Colour);
                    end;
                }
            }
            group(External_Documents)
            {
                action("&External Documents")
                {
                    Caption = 'External Documents';
                    ToolTip = 'External Documents';
                    Image = ExternalDocument;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef_LRR: RecordRef;
                    begin
                        // [fashion-documents]
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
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
                actionref("&External Documents_Promoted"; "&External Documents")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        BETFNColour: Record "BET FN Colour";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNColour);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNColour, BETFNColour.FieldNo(Code)));
    end;

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="Colour_PT">VAR Record "BET FN Colour".</param>
    procedure SetSelection(var Colour_PT: Record "BET FN Colour")
    begin
        CurrPage.SetSelectionFilter(Colour_PT);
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

