page 5138673 Calculation
{
    // BEDAV THK 09.05.16 - Global Var. VendorName_G: Length 30 -> leer
    // BEDAV SF 18.07.16 #852 VK PReis angelegen

    Caption = 'Calculation';
    PageType = Document;
    PopulateAllFields = true;
    SourceTable = "Calculation Header";
    SourceTableView = SORTING("Item No.", Season);

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Caption = 'No.';

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Season; Season)
                {
                    Caption = 'Season';

                    trigger OnValidate()
                    begin
                        SeasonOnAfterValidate();
                    end;
                }
                field("Season Description"; "Season Description")
                {
                }
                field("Item No."; "Item No.")
                {
                    Caption = 'Item no.';

                    trigger OnValidate()
                    begin
                        ItemNoOnAfterValidate();
                    end;
                }
                field("Item Description"; "Item Description")
                {
                    Caption = 'Item description';
                }
                field(Description; Description)
                {
                    Caption = 'Description';
                }
                field("Start Date for Sales Price"; "Start Date for Sales Price")
                {
                }
                field("Create from User"; "Create from User")
                {
                    Caption = 'Created by user';
                    Editable = false;
                }
                field("Create Date"; "Create Date")
                {
                    Caption = 'Created on';
                    Editable = false;
                }
                field(Status; Status)
                {
                    Caption = 'Status';
                }
                field("No. of Calc. per Item Season"; "No. of Calc. per Item Season")
                {
                    Caption = 'Nr. of calc. item season';
                }
                field("Calculation from Template"; "Calculation from Template")
                {
                    Caption = 'Calculation from template';
                }
                field("Calculation Templ. Descr."; "Calculation Templ. Descr.")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Item Size Run"; "Item Size Run")
                {
                    Visible = false;
                }
            }
            part(CalcBOM; "Calculation BOM Subform")
            {
                Caption = 'Calculation BOM';
                SubPageLink = "No." = FIELD("No.");
            }
            part(Subform; "Calculation Lines Subform")
            {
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
                        Editable = false;
                        field("Compare Code 1"; "Compare Code 1")
                        {
                            Editable = "Compare Code 1Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 2"; "Compare Code 2")
                        {
                            Editable = "Compare Code 2Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 3"; "Compare Code 3")
                        {
                            Editable = "Compare Code 3Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 4"; "Compare Code 4")
                        {
                            Editable = "Compare Code 4Editable";
                            ShowCaption = false;
                        }
                        field("Compare Code 5"; "Compare Code 5")
                        {
                            Editable = "Compare Code 5Editable";
                            ShowCaption = false;
                        }
                        field(Text000; PlaceholderLbl)
                        {
                            ShowCaption = false;
                            Visible = false;
                        }
                        field("Compare Type"; "Compare Type")
                        {

                            trigger OnValidate()
                            begin
                                CompareTypeOnAfterValidate();
                            end;
                        }
                        field("Base Amount Source"; "Base Amount Source")
                        {
                            Editable = "Base Amount SourceEditable";
                        }
                    }
                    group(Control1907745001)
                    {
                        Caption = 'Description';
                        Editable = false;
                        field("Description Calculation 1"; "Description Calculation 1")
                        {
                            Editable = DescriptionCalculation1Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 2"; "Description Calculation 2")
                        {
                            Editable = DescriptionCalculation2Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 3"; "Description Calculation 3")
                        {
                            Editable = DescriptionCalculation3Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 4"; "Description Calculation 4")
                        {
                            Editable = DescriptionCalculation4Editabl;
                            ShowCaption = false;
                        }
                        field("Description Calculation 5"; "Description Calculation 5")
                        {
                            Editable = DescriptionCalculation5Editabl;
                            ShowCaption = false;
                        }
                        field(Control5079215; PlaceholderLbl)
                        {
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control5079211; PlaceholderLbl)
                        {
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control1117300026; PlaceholderLbl)
                        {
                            ShowCaption = false;
                            Visible = false;
                        }
                    }
                    group("Material Costs from Calculation BOM")
                    {
                        Caption = 'Material Costs from Calculation BOM';
                        Editable = false;
                        field("Total BOM Amount (LCY) 1"; "Total BOM Amount (LCY) 1")
                        {
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 2"; "Total BOM Amount (LCY) 2")
                        {
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 3"; "Total BOM Amount (LCY) 3")
                        {
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 4"; "Total BOM Amount (LCY) 4")
                        {
                            ShowCaption = false;
                        }
                        field("Total BOM Amount (LCY) 5"; "Total BOM Amount (LCY) 5")
                        {
                            ShowCaption = false;
                        }
                        field(Control5079216; PlaceholderLbl)
                        {
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control5079212; PlaceholderLbl)
                        {
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control1117300024; PlaceholderLbl)
                        {
                            Visible = false;
                        }
                    }
                    group("Create Sales Price")
                    {
                        Caption = 'Create Sales Price';
                        Editable = true;
                        field("Create Sales Price Calc 1"; "Create Sales Price Calc 1")
                        {
                            Editable = true;
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 2"; "Create Sales Price Calc 2")
                        {
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 3"; "Create Sales Price Calc 3")
                        {
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 4"; "Create Sales Price Calc 4")
                        {
                            ShowCaption = false;
                        }
                        field("Create Sales Price Calc 5"; "Create Sales Price Calc 5")
                        {
                            ShowCaption = false;
                        }
                        field(Control5079217; PlaceholderLbl)
                        {
                            Visible = false;
                        }
                        field(Control5079213; PlaceholderLbl)
                        {
                            ShowCaption = false;
                            Visible = false;
                        }
                        field(Control5079209; PlaceholderLbl)
                        {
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
        area(processing)
        {
            group(Print)
            {
                Caption = 'Print';
                Visible = false;
                action(Calculationsheet)
                {
                    Caption = 'Calculationsheet';

                    trigger OnAction()
                    var
                        CalcHeader_LT: Record "Calculation Header";
                    begin
                        CalcHeader_LT.Reset();
                        CalcHeader_LT.SetRange("No.", "No.");
                        Report.Run(Report::"BOM Selector", true, true, CalcHeader_LT);
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Fill Calculation BOM from BOM")
                {
                    Caption = 'Fill Calculation BOM from BOM';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CalculationMgt_LC: Codeunit "Calculation Mgt.";
                    begin
                        CalculationMgt_LC.FillCalculationBOMFromBOM(Rec);
                    end;
                }
                action("Import Template")
                {
                    Caption = 'Import Template';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CalcTempl_LT: Record "Calculation Template Header";
                        CalcMgt_LC: Codeunit "Calculation Mgt.";
                        ImportCalcRuleQst: Label 'Import calculation rule from default? Attention: Existing line sill be deleted.';
                    begin
                        TestField(Status, Status::Preparation);
                        if not Confirm(ImportCalcRuleQst) then
                            exit;
                        CalcTempl_LT.Reset();
                        if Page.RunModal(Page::"Calculation Templates", CalcTempl_LT) = Action::LookupOK then begin
                            Clear(CalcMgt_LC);
                            CalcMgt_LC.CalculateTemplImpToCalculation(Rec, CalcTempl_LT);
                        end;
                    end;
                }
                separator(Action1117300023)
                {
                }
                action("Actualize Calculation")
                {
                    Caption = 'Actualize Calculation';
                    Image = Refresh;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        CalculationMgt_LC: Codeunit "Calculation Mgt.";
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
                    Caption = 'Create Sales Prices';
                    Image = SalesPrices;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CalculationMgt_LC: Codeunit "Calculation Mgt.";
                    begin
                        //BEDAV SF 18.07.16 ...
                        Clear(CalculationMgt_LC);
                        CalculationMgt_LC.CreateSalesPrice(Rec, true);
                        //...BEDAV SF 18.07.16
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetFieldsEditable();
        DoSetTextValues();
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

    procedure SetTextValues()
    var
        Vendor_LT: Record Vendor;
    begin
        VendorName_G := '';

        CalcFields("Vendor No.");
        if Vendor_LT.Get("Vendor No.") then
            VendorName_G := Vendor_LT.Name;
    end;

    procedure SetFieldsEditable()
    begin
        if "Compare Type" <> "Compare Type"::" " then begin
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

        if "Compare Type" = "Compare Type"::Vendor then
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
}

