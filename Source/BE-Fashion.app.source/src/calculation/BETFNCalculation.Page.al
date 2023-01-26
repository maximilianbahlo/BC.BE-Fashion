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
    SourceTableView = SORTING("Item No.", Season);
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';

                    trigger OnValidate()
                    begin
                        SeasonOnAfterValidate();
                    end;
                }
                field("Season Description"; Rec."Season Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Description.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';

                    trigger OnValidate()
                    begin
                        ItemNoOnAfterValidate();
                    end;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Start Date for Sales Price"; Rec."Start Date for Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date for Sales Price.';
                }
                field(LastModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    Caption = 'Last modified at';
                    Tooltip = 'Specifies the last date and time that the document was updated.';
                }
                field(LastModifiedBy; SystemModifiedByDisplayName)
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    Editable = false;
                    Caption = 'Last modified by';
                    Tooltip = 'Specifies the last user who changed the document.';
                }
                field(CreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    Caption = 'Created at';
                    Tooltip = 'Specifies the date and time that the document was created.';
                }
                field(CreatedBy; SystemCreatedByDisplayName)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Additional;
                    Caption = 'Created by';
                    Tooltip = 'Specifies the user who created the document.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Caption = 'Status';
                }
                field("No. of Calc. per Item Season"; Rec."No. of Calc. per Item Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Nr. of calc. item season.';
                }
                field("Calculation from Template"; Rec."Calculation from Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the calculation template.';
                }
                field("Calculation Templ. Descr."; Rec."Calculation Templ. Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the description of the calculation template';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Item Size Run"; Rec."Item Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size run of the item.';
                    Visible = false;
                }
            }
            part(CalcBOM; "BET FN Calculation BOM Subpage")
            {
                ApplicationArea = All;
                Caption = 'Calculation BOM';
                SubPageLink = "No." = FIELD("No.");
            }
            part(Subform; "BET FN Calculation Lines Subp")
            {
                ApplicationArea = All;
                Caption = 'Surcharges';
                SubPageLink = "No." = FIELD("No.");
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
                            Tooltip = 'Specifies the Compare Code 1.';
                            Editable = "Compare Code 1Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 2"; Rec."Compare Code 2")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Compare Code 2.';
                            Editable = "Compare Code 2Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 3"; Rec."Compare Code 3")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Compare Code 3.';
                            Editable = "Compare Code 3Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 4"; Rec."Compare Code 4")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Compare Code 4.';
                            Editable = "Compare Code 4Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 5"; Rec."Compare Code 5")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Compare Code 5.';
                            Editable = "Compare Code 5Editable";
                            ShowCaption = false;
                        }
                        field(Text000; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field("Compare Type"; Rec."Compare Type")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Compare Type.';

                            trigger OnValidate()
                            begin
                                CompareTypeOnAfterValidate();
                            end;
                        }
                        field("Base Amount Source"; Rec."Base Amount Source")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Base Amount Source.';
                            Editable = "Base Amount SourceEditable";
                        }
                    }
                    group(Control1907745001)
                    {
                        Caption = 'Description';
                        field("Description Calculation 1"; Rec."Description Calculation 1")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Description Calculation 1.';
                            Editable = DescriptionCalculation1Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 2"; Rec."Description Calculation 2")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Description Calculation 2.';
                            Editable = DescriptionCalculation2Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 3"; Rec."Description Calculation 3")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Description Calculation 3.';
                            Editable = DescriptionCalculation3Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 4"; Rec."Description Calculation 4")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Description Calculation 4.';
                            Editable = DescriptionCalculation4Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 5"; Rec."Description Calculation 5")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Description Calculation 5.';
                            Editable = DescriptionCalculation5Editabl;
                            ShowCaption = false;
                        }
                        field(Control5079215; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control5079211; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control1117300026; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Placeholder.';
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
                            Tooltip = 'Specifies the Total BOM Amount (LCY) 1.';
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 2"; Rec."Total BOM Amount (LCY) 2")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Total BOM Amount (LCY) 2.';
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 3"; Rec."Total BOM Amount (LCY) 3")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Total BOM Amount (LCY) 3.';
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 4"; Rec."Total BOM Amount (LCY) 4")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Total BOM Amount (LCY) 4.';
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 5"; Rec."Total BOM Amount (LCY) 5")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Total BOM Amount (LCY) 5.';
                            ShowCaption = false;
                        }
                        field(Control5079216; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control5079212; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control1117300024; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Placeholder.';
                            Visible = false;
                        }
                    }
                    group("Create Sales Price")
                    {
                        Caption = 'Create Sales Price';
                        Editable = true;
                        field("Create Sales Price Calc 1"; Rec."Create Sales Price Calc 1")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies if the sales price should be created.';
                            Editable = true;
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 2"; Rec."Create Sales Price Calc 2")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies if the sales price should be created.';
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 3"; Rec."Create Sales Price Calc 3")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies if the sales price should be created.';
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 4"; Rec."Create Sales Price Calc 4")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies if the sales price should be created.';
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 5"; Rec."Create Sales Price Calc 5")
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies if the sales price should be created.';
                            ShowCaption = false;
                        }
                        field(Control5079217; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Placeholder.';
                            Visible = false;
                        }
                        field(Control5079213; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Placeholder.';
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control5079209; PlaceholderLbl)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Placeholder.';
                            Visible = false;
                        }
                    }
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            group(Print)
            {
                Caption = 'Print';
                Visible = false;
                action(Calculationsheet)
                {
                    ApplicationArea = All;
                    Caption = 'Calculationsheet';
                    Tooltip = 'Calculationsheet';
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
                Caption = 'F&unctions';
                action("Fill Calculation BOM from BOM")
                {
                    ApplicationArea = All;
                    Caption = 'Fill Calculation BOM from BOM';
                    Tooltip = 'Fill Calculation BOM from BOM';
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
                    Tooltip = 'Import Template';
                    Image = Import;

                    trigger OnAction()
                    var
                        CalcTempl_LT: Record "BET FN Calculation Tmplt Hdr";
                        CalcMgt_LC: Codeunit "BET FN Calculation Mgt";
                        ImportCalcRuleQst: Label 'Import calculation rule from default? Attention: Existing line sill be deleted.';
                    begin
                        Rec.TestField(Status, Rec.Status::Preparation);
                        if not Confirm(ImportCalcRuleQst) then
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
                    Tooltip = 'Update Calculation';
                    Image = Refresh;
                    ShortCutKey = 'F9';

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
                separator(Action1140003)
                {
                }
                action("Create Sales Prices")
                {
                    ApplicationArea = All;
                    Caption = 'Create Sales Prices';
                    Tooltip = 'Create Sales Prices';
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
                    AccessByPermission = TableData "Sales Price Access" = R;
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
                        rec.TestField("Item No.");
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
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetFieldsEditable();
        DoSetTextValues();
    end;

    trigger OnAfterGetCurrRecord()
    var
        DimensionCorrectionMgt: Codeunit "Dimension Correction Mgt";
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
        VendorName_G: Text;
        PlaceholderLbl: Label 'Placeholder';
        [InDataSet]
        "Compare Code 1Editable": Boolean;
        [InDataSet]
        "Compare Code 2Editable": Boolean;
        [InDataSet]
        "Compare Code 3Editable": Boolean;
        [InDataSet]
        "Compare Code 4Editable": Boolean;
        [InDataSet]
        "Compare Code 5Editable": Boolean;
        [InDataSet]
        DescriptionCalculation1Editabl: Boolean;
        [InDataSet]
        DescriptionCalculation2Editabl: Boolean;
        [InDataSet]
        DescriptionCalculation3Editabl: Boolean;
        [InDataSet]
        DescriptionCalculation4Editabl: Boolean;
        [InDataSet]
        DescriptionCalculation5Editabl: Boolean;
        [InDataSet]
        "Base Amount SourceEditable": Boolean;
        SystemModifiedByDisplayName: Text;
        SystemCreatedByDisplayName: Text;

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
        User: Record "User";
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

