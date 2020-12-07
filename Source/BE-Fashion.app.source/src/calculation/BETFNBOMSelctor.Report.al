/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
report 5138643 "BET FN BOM Selctor"
{
    // BEDAV USC 24.06.16 Ticket 712 œbergabe der Filterwerte korrigiert

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'BOM Selector';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Production BOM Header"; "Production BOM Header")
        {
            DataItemTableView = SORTING("No.");

            trigger OnAfterGetRecord()
            begin
                if ProductionBOMHeaderNo_G <> '' then
                    Canceled_G := false;
                CurrReport.Break();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Production BOM Header No."; ProductionBOMHeaderNo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'BOM';
                        TableRelation = "Production BOM Header";
                        ToolTip = 'Specifies the value of the BOM field';

                        trigger OnValidate()
                        begin
                            if not ProductionBOMHeader_GT.Get(ProductionBOMHeaderNo_G) then begin
                                ProductionBOMHeaderNo_G := '';
                                Clear(ProductionBOMHeader_GT);
                            end else
                                ProductionBOMHeader_GT.SetRange("No.", ProductionBOMHeaderNo_G);
                        end;
                    }
                    field("Model No."; ProductionBOMHeader_GT."BET FN Model No")
                    {
                        ApplicationArea = All;
                        Caption = 'Style';
                        Editable = false;
                        ToolTip = 'Specifies the value of the Style field';
                    }
                    field("Size Run Filter Text"; SizeRunFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Size Run Filter';
                        TableRelation = "BET FN Size Runs Total";
                        ToolTip = 'Specifies the value of the Size Run Filter field';

                        trigger OnValidate()
                        begin
                            if SizeRunFilterText_G <> '' then
                                ProductionBOMHeader_GT.SetFilter("BET FN Model Size Run Filter", SizeRunFilterText_G);
                        end;
                    }
                    field("Size Filter Text"; SizeFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Size Filter';
                        TableRelation = "BET FN Sizes Total";
                        ToolTip = 'Specifies the value of the Size Filter field';

                        trigger OnValidate()
                        begin
                            if SizeFilterText_G <> '' then
                                ProductionBOMHeader_GT.SetFilter("BET FN Model Size Filter", SizeFilterText_G);
                        end;
                    }
                    field("Colour Filter Text"; ColourFilterText_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Filter';
                        TableRelation = "BET FN Colour";
                        ToolTip = 'Specifies the value of the Colour Filter field';

                        trigger OnValidate()
                        begin
                            if ColourFilterText_G <> '' then
                                ProductionBOMHeader_GT.SetFilter("BET FN Model Colour Filter", ColourFilterText_G);
                        end;
                    }
                    field("ProductionBOMHeader_GT.Description"; ProductionBOMHeader_GT.Description)
                    {
                        ApplicationArea = All;
                        Caption = 'Description';
                        Editable = false;
                        ToolTip = 'Specifies the value of the Description field';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        Canceled_G := true;
    end;

    var
        ProductionBOMHeader_GT: Record "Production BOM Header";
        ProductionBOMHeaderNo_G: Code[20];
        Canceled_G: Boolean;
        SizeRunFilterText_G: Text[30];
        SizeFilterText_G: Text[30];
        ColourFilterText_G: Text[30];

    [Scope('OnPrem')]
    procedure IfCanceled(var Canceled_P: Boolean)
    begin
        Canceled_P := Canceled_G;
    end;

    [Scope('OnPrem')]
    procedure SetRecord(var ProductionBOMHeader_P: Record "Production BOM Header")
    begin
        // BEDAV USC 24.06.16...
        ProductionBOMHeader_P.Get(ProductionBOMHeader_GT."No.");
        // beterna CLI 21.02.19...
        // statt:
        // ProductionBOMHeader_P."Model Size Run Filter" := ProductionBOMHeader_GT."Model Size Run Filter";
        // ProductionBOMHeader_P."Model Size Filter" := ProductionBOMHeader_GT."Model Size Filter";
        // ProductionBOMHeader_P."Model Colour Filter" := ProductionBOMHeader_GT."Model Colour Filter";
        IF SizeRunFilterText_G <> '' THEN
            ProductionBOMHeader_P.SetFilter("BET FN Model Size Run Filter", SizeRunFilterText_G);

        IF SizeFilterText_G <> '' THEN
            ProductionBOMHeader_P.SetFilter("BET FN Model Size Filter", SizeFilterText_G);

        IF ColourFilterText_G <> '' THEN
            ProductionBOMHeader_P.SetFilter("BET FN Model Colour Filter", ColourFilterText_G);
        // ...beterna CLI 21.02.19
        // statt: ProductionBOMHeader_P.COPYFILTERS(ProductionBOMHeader_GT);
        // ...BEDAV USC 24.06.16
    end;
}

