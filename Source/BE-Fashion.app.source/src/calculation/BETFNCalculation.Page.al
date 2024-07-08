/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138673 "BET FN Calculation"
{
    // BEDAV THK 09.05.16 - Global Var. VendorName_G: Length 30 -> leer
    // BEDAV SF 18.07.16 #852 VK PReis angelegen
    // SKe 24.08.2021 - #15228 added PageAction SalesPriceLists.
    // SKe 24.08.2021 - removed fields "Create from User", "Create Date". Replaced with system fields.

    Caption = 'Calculation';
    PageType = Document;
    PopulateAllFields = true;
    SourceTable = "BET FN Calculation Header";
    SourceTableView = sorting("Item No.", Season);
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Season.';

                    trigger OnValidate()
                    begin
                        SeasonOnAfterValidate();
                    end;
                }
                field("Season Description"; Rec."Season Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Season Description.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No.';

                    trigger OnValidate()
                    begin
                        ItemNoOnAfterValidate();
                    end;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Start Date for Sales Price"; Rec."Start Date for Sales Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Start Date for Sales Price.';
                }
                field(LastModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    Caption = 'Last modified at';
                    ToolTip = 'Specifies the last date and time that the document was updated.';
                }
                field(LastModifiedBy; SystemModifiedByDisplayName)
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    Editable = false;
                    Caption = 'Last modified by';
                    ToolTip = 'Specifies the last user who changed the document.';
                }
                field(CreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    Caption = 'Created at';
                    ToolTip = 'Specifies the date and time that the document was created.';
                }
                field(CreatedBy; SystemCreatedByDisplayName)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Additional;
                    Caption = 'Created by';
                    ToolTip = 'Specifies the user who created the document.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status.';
                    Caption = 'Status';
                }
                field("No. of Calc. per Item Season"; Rec."No. of Calc. per Item Season")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Nr. of calc. item season.';
                }
                field("Calculation from Template"; Rec."Calculation from Template")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the calculation template.';
                }
                field("Calculation Templ. Descr."; Rec."Calculation Templ. Descr.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the calculation template';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Item Size Run"; Rec."Item Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run of the item.';
                    Visible = false;
                }
            }
            part(CalcBOM; "BET FN Calculation BOM Subpage")
            {
                ApplicationArea = All;
                Caption = 'Calculation BOM';
                SubPageLink = "No." = field("No.");
            }
            part(Subform; "BET FN Calculation Lines Subp")
            {
                ApplicationArea = All;
                Caption = 'Surcharges';
                SubPageLink = "No." = field("No.");
            }
            group(Alternatives)
            {
                Caption = 'Alternatives';
                grid(Control1900145301)
                {
                    GridLayout = Columns;
                    ShowCaption = false;
                    group(Alternative)
                    {
                        Caption = 'Alternative';
                        field("Compare Code 1"; Rec."Compare Code 1")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Compare Code 1.';
                            Editable = "Compare Code 1Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 2"; Rec."Compare Code 2")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Compare Code 2.';
                            Editable = "Compare Code 2Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 3"; Rec."Compare Code 3")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Compare Code 3.';
                            Editable = "Compare Code 3Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 4"; Rec."Compare Code 4")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Compare Code 4.';
                            Editable = "Compare Code 4Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 5"; Rec."Compare Code 5")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Compare Code 5.';
                            Editable = "Compare Code 5Editable";
                            ShowCaption = false;
                        }
                        field(Text000; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field("Compare Type"; Rec."Compare Type")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Compare Type.';

                            trigger OnValidate()
                            begin
                                CompareTypeOnAfterValidate();
                            end;
                        }
                        field("Base Amount Source"; Rec."Base Amount Source")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Base Amount Source.';
                            Editable = "Base Amount SourceEditable";
                        }
                    }
                    group(Control1907745001)
                    {
                        Caption = 'Description';
                        field("Description Calculation 1"; Rec."Description Calculation 1")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Description Calculation 1.';
                            Editable = DescriptionCalculation1Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 2"; Rec."Description Calculation 2")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Description Calculation 2.';
                            Editable = DescriptionCalculation2Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 3"; Rec."Description Calculation 3")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Description Calculation 3.';
                            Editable = DescriptionCalculation3Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 4"; Rec."Description Calculation 4")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Description Calculation 4.';
                            Editable = DescriptionCalculation4Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 5"; Rec."Description Calculation 5")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Description Calculation 5.';
                            Editable = DescriptionCalculation5Editabl;
                            ShowCaption = false;
                        }
                        field(Control5079215; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control5079211; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control1117300026; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                    }
                    group("Material Costs from Calculation BOM")
                    {
                        Caption = 'Material Costs from Calculation BOM';
                        Editable = false;
                        field("Total BOM Amount (LCY) 1"; Rec."Total BOM Amount (LCY) 1")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Total BOM Amount (LCY) 1.';
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 2"; Rec."Total BOM Amount (LCY) 2")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Total BOM Amount (LCY) 2.';
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 3"; Rec."Total BOM Amount (LCY) 3")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Total BOM Amount (LCY) 3.';
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 4"; Rec."Total BOM Amount (LCY) 4")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Total BOM Amount (LCY) 4.';
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 5"; Rec."Total BOM Amount (LCY) 5")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Total BOM Amount (LCY) 5.';
                            ShowCaption = false;
                        }
                        field(Control5079216; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control5079212; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control1117300024; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Placeholder.';
                            Visible = false;
                            ShowCaption = false;
                        }
                    }
                    group("Create Sales Price")
                    {
                        Caption = 'Create Sales Price';
                        Editable = true;
                        field("Create Sales Price Calc 1"; Rec."Create Sales Price Calc 1")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the sales price should be created.';
                            Editable = true;
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 2"; Rec."Create Sales Price Calc 2")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the sales price should be created.';
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 3"; Rec."Create Sales Price Calc 3")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the sales price should be created.';
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 4"; Rec."Create Sales Price Calc 4")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the sales price should be created.';
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 5"; Rec."Create Sales Price Calc 5")
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the sales price should be created.';
                            ShowCaption = false;
                        }
                        field(Control5079217; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Placeholder.';
                            Visible = false;
                            ShowCaption = false;
                        }
                        field(Control5079213; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control5079209; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            ToolTip = 'Specifies the Placeholder.';
                            Visible = false;
                            ShowCaption = false;
                        }
                    }
                }
            }
        }
        area(FactBoxes)
        {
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
        area(Processing)
        {
            group(Print)
            {
                Caption = 'Print';
                Visible = false;
                action(Calculationsheet)
                {
                    ApplicationArea = All;
                    Caption = 'Calculationsheet';
                    ToolTip = 'Calculationsheet';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        CalcHeader_LT: Record "BET FN Calculation Header";
                    begin
                        CalcHeader_LT.Reset();
                        CalcHeader_LT.SetRange("No.", Rec."No.");
                        Report.Run(Report::"BET FN BOM Selctor", true, true, CalcHeader_LT);
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Fill Calculation BOM from BOM")
                {
                    ApplicationArea = All;
                    Caption = 'Fill Calculation BOM from BOM';
                    ToolTip = 'Fill Calculation BOM from BOM';
                    Image = BOM;

                    trigger OnAction()
                    var
                        CalculationMgt_LC: Codeunit "BET FN Calculation Mgt";
                    begin
                        CalculationMgt_LC.FillCalculationBOMFromBOM(Rec);
                    end;
                }
                action("Import Template")
                {
                    ApplicationArea = All;
                    Caption = 'Import Template';
                    ToolTip = 'Import Template';
                    Image = Import;

                    trigger OnAction()
                    var
                        CalcTempl_LT: Record "BET FN Calculation Tmplt Hdr";
                        CalcMgt_LC: Codeunit "BET FN Calculation Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ImportCalcRuleQst: Label 'Import calculation rule from default? Attention: Existing line sill be deleted.';
                    begin
                        Rec.TestField(Status, Rec.Status::Preparation);
                        if not ConfirmManagement.GetResponse(ImportCalcRuleQst, false) then
                            exit;
                        CalcTempl_LT.Reset();
                        if Page.RunModal(Page::"BET FN Calculation Templates", CalcTempl_LT) = Action::LookupOK then begin
                            Clear(CalcMgt_LC);
                            CalcMgt_LC.CalculateTemplImpToCalculation(Rec, CalcTempl_LT);
                        end;
                    end;
                }
                separator(Action1117300023)
                {
                }
                action("Update Calculation")
                {
                    ApplicationArea = All;
                    Caption = 'Update Calculation';
                    ToolTip = 'Update Calculation';
                    Image = Refresh;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    var
                        CalculationMgt_LC: Codeunit "BET FN Calculation Mgt";
                    begin
                        Clear(CalculationMgt_LC);
                        CalculationMgt_LC.CalculateTopDown(Rec);
                        CurrPage.Subform.Page.SetUncalculatedFromForm();
                        CurrPage.Update(true);
                    end;
                }
                group("Release Group")
                {
                    Caption = 'Status';
                    Image = ReleaseDoc;

                    action(Activate)
                    {
                        ApplicationArea = All;
                        Caption = 'Activate';
                        ToolTip = 'Activate.';
                        Image = Start;

                        trigger OnAction()
                        var
                            BETFNCalculationMgt: Codeunit "BET FN Calculation Mgt";
                        begin
                            BETFNCalculationMgt.Activate(Rec);
                        end;
                    }
                    action("Finish")
                    {
                        ApplicationArea = All;
                        Caption = 'Finish';
                        ToolTip = 'Finish.';
                        Image = ReleaseDoc;

                        trigger OnAction()
                        var
                            BETFNCalculationMgt: Codeunit "BET FN Calculation Mgt";
                        begin
                            BETFNCalculationMgt.Finish(Rec);
                        end;
                    }
                    action("Reset to Preparation")
                    {
                        ApplicationArea = All;
                        Caption = 'Reset';
                        ToolTip = 'Reset status to preparation.';
                        Image = ResetStatus;

                        trigger OnAction()
                        var
                            BETFNCalculationMgt: Codeunit "BET FN Calculation Mgt";
                        begin
                            BETFNCalculationMgt.ResetToPreparation(Rec);
                        end;
                    }
                }
                separator(Action1140003)
                {
                }
                action("Create Sales Prices")
                {
                    ApplicationArea = All;
                    Caption = 'Create Sales Prices';
                    ToolTip = 'Create Sales Prices';
                    Image = SalesPrices;

                    trigger OnAction()
                    var
                        CalculationMgt_LC: Codeunit "BET FN Calculation Mgt";
                    begin
                        //BEDAV SF 18.07.16 ...
                        Clear(CalculationMgt_LC);
                        CalculationMgt_LC.CreateSalesPrice(Rec, true);
                        //...BEDAV SF 18.07.16
                    end;
                }
                action(SalesPriceLists)
                {
                    AccessByPermission = tabledata "Sales Price Access" = R;
                    ApplicationArea = Basic, Suite;
                    Caption = 'Show Sales Prices';
                    Image = Price;
                    ToolTip = 'Show Sales Prices.';

                    trigger OnAction()
                    var
                        Item: Record Item;
                        AmountType: Enum "Price Amount Type";
                        PriceType: Enum "Price Type";
                    begin
                        Rec.TestField("Item No.");
                        if Item.Get(Rec."Item No.") then
                            Item.ShowPriceListLines(PriceType::Sale, AmountType::Price);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Update Calculation_Promoted"; "Update Calculation")
                {
                }
                actionref("Fill Calculation BOM from BOM_Promoted"; "Fill Calculation BOM from BOM")
                {
                }
                actionref("Import Template_Promoted"; "Import Template")
                {
                }
                actionref("Create Sales Prices_Promoted"; "Create Sales Prices")
                {
                }
            }
            group(Category_Status)
            {
                Caption = 'Status';

                actionref("Activate_Promoted"; Activate)
                {
                }
                actionref("Finish_Promoted"; Finish)
                {
                }
                actionref("Reset to Preparation_Promoted"; "Reset to Preparation")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetFieldsEditable();
        DoSetTextValues();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateUserDisplayName();
    end;

    trigger OnInit()
    begin
        "Base Amount SourceEditable" := true;
        DescriptionCalculation5Editabl := true;
        DescriptionCalculation4Editabl := true;
        DescriptionCalculation3Editabl := true;
        DescriptionCalculation2Editabl := true;
        DescriptionCalculation1Editabl := true;
        "Compare Code 5Editable" := true;
        "Compare Code 4Editable" := true;
        "Compare Code 3Editable" := true;
        "Compare Code 2Editable" := true;
        "Compare Code 1Editable" := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        DoSetTextValues();
    end;

    var
        "Base Amount SourceEditable": Boolean;
        "Compare Code 1Editable": Boolean;
        "Compare Code 2Editable": Boolean;
        "Compare Code 3Editable": Boolean;
        "Compare Code 4Editable": Boolean;
        "Compare Code 5Editable": Boolean;
        DescriptionCalculation1Editabl: Boolean;
        DescriptionCalculation2Editabl: Boolean;
        DescriptionCalculation3Editabl: Boolean;
        DescriptionCalculation4Editabl: Boolean;
        DescriptionCalculation5Editabl: Boolean;
        PlaceholderLbl: Label 'Placeholder';
        SystemCreatedByDisplayName: Text;
        SystemModifiedByDisplayName: Text;
        VendorName_G: Text;

    procedure SetTextValues()
    var
        Vendor_LT: Record Vendor;
    begin
        VendorName_G := '';

        Rec.CalcFields("Vendor No.");
        if Vendor_LT.Get(Rec."Vendor No.") then
            VendorName_G := Vendor_LT.Name;
    end;

    procedure SetFieldsEditable()
    begin
        if Rec."Compare Type" <> Rec."Compare Type"::" " then begin
            "Compare Code 1Editable" := true;
            "Compare Code 2Editable" := true;
            "Compare Code 3Editable" := true;
            "Compare Code 4Editable" := true;
            "Compare Code 5Editable" := true;
            DescriptionCalculation1Editabl := false;
            DescriptionCalculation2Editabl := false;
            DescriptionCalculation3Editabl := false;
            DescriptionCalculation4Editabl := false;
            DescriptionCalculation5Editabl := false;
        end else begin
            "Compare Code 1Editable" := false;
            "Compare Code 2Editable" := false;
            "Compare Code 3Editable" := false;
            "Compare Code 4Editable" := false;
            "Compare Code 5Editable" := false;
            DescriptionCalculation1Editabl := true;
            DescriptionCalculation2Editabl := true;
            DescriptionCalculation3Editabl := true;
            DescriptionCalculation4Editabl := true;
            DescriptionCalculation5Editabl := true;
        end;

        if Rec."Compare Type" = Rec."Compare Type"::Vendor then
            "Base Amount SourceEditable" := true
        else
            "Base Amount SourceEditable" := false;
    end;

    local procedure DoSetTextValues()
    begin
        xRec := Rec;
        SetTextValues();
    end;

    local procedure ItemNoOnAfterValidate()
    begin
        SetTextValues();
        CurrPage.Update();
    end;

    local procedure SeasonOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CompareTypeOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure UpdateUserDisplayName()
    var
        User: Record User;
    begin
        // SKe 24.08.2021
        Clear(SystemCreatedByDisplayName);
        Clear(SystemModifiedByDisplayName);

        if not User.ReadPermission() then
            exit;

        if User.Get(Rec.SystemCreatedBy) then
            SystemCreatedByDisplayName := User."User Name";

        if User.Get(Rec.SystemModifiedBy) then
            SystemModifiedByDisplayName := User."User Name";
    end;
}

