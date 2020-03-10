report 5138643 "BOM Selector"
{
    // BEDAV USC 24.06.16 Ticket 712 œbergabe der Filterwerte korrigiert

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
                        Caption = 'BOM';
                        TableRelation = "Production BOM Header";

                        trigger OnValidate()
                        begin
                            if not ProductionBOMHeader_GT.Get(ProductionBOMHeaderNo_G) then begin
                                ProductionBOMHeaderNo_G := '';
                                Clear(ProductionBOMHeader_GT);
                            end else
                                ProductionBOMHeader_GT.SetRange("No.", ProductionBOMHeaderNo_G);
                        end;
                    }
                    field("Model No."; ProductionBOMHeader_GT."Model No.")
                    {
                        Caption = 'Style';
                        Editable = false;
                    }
                    field("Size Run Filter Text"; SizeRunFilterText_G)
                    {
                        Caption = 'Size Run Filter';
                        TableRelation = "Size Runs Total";

                        trigger OnValidate()
                        begin
                            if SizeRunFilterText_G <> '' then
                                ProductionBOMHeader_GT.SetFilter("Model Size Run Filter", SizeRunFilterText_G);
                        end;
                    }
                    field("Size Filter Text"; SizeFilterText_G)
                    {
                        Caption = 'Size Filter';
                        TableRelation = "Sizes Total";

                        trigger OnValidate()
                        begin
                            if SizeFilterText_G <> '' then
                                ProductionBOMHeader_GT.SetFilter("Model Size Filter", SizeFilterText_G);
                        end;
                    }
                    field("Colour Filter Text"; ColourFilterText_G)
                    {
                        Caption = 'Colour Filter';
                        TableRelation = Colour;

                        trigger OnValidate()
                        begin
                            if ColourFilterText_G <> '' then
                                ProductionBOMHeader_GT.SetFilter("Model Colour Filter", ColourFilterText_G);
                        end;
                    }
                    field("ProductionBOMHeader_GT.Description"; ProductionBOMHeader_GT.Description)
                    {
                        Caption = 'Description';
                        Editable = false;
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
        ProductionBOMHeader_P."Model Size Run Filter" := ProductionBOMHeader_GT."Model Size Run Filter";
        ProductionBOMHeader_P."Model Size Filter" := ProductionBOMHeader_GT."Model Size Filter";
        ProductionBOMHeader_P."Model Colour Filter" := ProductionBOMHeader_GT."Model Colour Filter";
        // statt: ProductionBOMHeader_P.COPYFILTERS(ProductionBOMHeader_GT);
        // ...BEDAV USC 24.06.16
    end;
}

