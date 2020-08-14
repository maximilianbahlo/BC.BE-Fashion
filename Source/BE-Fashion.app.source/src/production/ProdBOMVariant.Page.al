page 5079428 "Prod. BOM Variant"
{
    ApplicationArea = All;
    Caption = 'Model BOM (Details)';
    Editable = true;
    InsertAllowed = false;
    PageType = ListPlus;
    SourceTable = "Production BOM Header";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Model No."; "Model No.")
                {
                    ApplicationArea = All;
                }
                field("Model No. 2"; "Model No. 2")
                {
                    ApplicationArea = All;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                }
                field("Nos. of Production BOM"; "Nos. of Production BOM")
                {
                    ApplicationArea = All;
                }
                field("Search Name"; "Search Name")
                {
                    ApplicationArea = All;
                }
                field("Without Base Positions"; WithOutBasePositions_G)
                {
                    ApplicationArea = All;
                    Caption = 'Without Base Positions';

                    trigger OnValidate()
                    begin
                        WithOutBasePositionsGOnAfterValidate();
                    end;
                }
                field("Model Variant Filter"; ModelVariantFilter)
                {
                    ApplicationArea = All;
                    Caption = 'Model Variant Filter';

                    trigger OnValidate()
                    begin
                        SetFilter("Model Variant Filter", ModelVariantFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
                field("Model Size Run Filter"; ModelSizeRunFilter)
                {
                    ApplicationArea = All;
                    Caption = 'Model Size Run Filter';

                    trigger OnValidate()
                    begin
                        SetFilter("Model Size Run Filter", ModelSizeRunFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
                field("Model Size Filter"; ModelSizeFilter)
                {
                    ApplicationArea = All;
                    Caption = 'Model Size Filter';

                    trigger OnValidate()
                    begin
                        SetFilter("Model Size Filter", ModelSizeFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
                field("Model Colour Filter"; ModelColourFilter)
                {
                    ApplicationArea = All;
                    Caption = 'Model Colour Filter';

                    trigger OnValidate()
                    begin
                        SetFilter("Model Colour Filter", ModelColourFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
            }
            part(ProdBOMLine; "Prod. BOM Variant Sub.")
            {
                ApplicationArea = All;
                SubPageLink = "Production BOM No." = FIELD("No."),
                              "Model Variant" = FIELD(FILTER("Model Variant Filter")),
                              "Model Colour" = FIELD(FILTER("Model Colour Filter")),
                              "Model Size Run" = FIELD(FILTER("Model Size Run Filter")),
                              "Model Size" = FIELD(FILTER("Model Size Filter"));
            }
        }
        area(factboxes)
        {
            part("<Item Picture Part>"; "Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Model No.");
                SubPageView = SORTING("No.");
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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
            group("&Prod. BOM")
            {
                Caption = '&Prod. BOM';
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Manufacturing Comment Sheet";
                    RunPageLink = "Table Name" = CONST("Production BOM Header"),
                                  "No." = FIELD("No.");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ActiveVersionCode := VersionMgt.GetBOMVersion("No.", WorkDate(), true);
        ModelColourFilter := GetFilter("Model Colour Filter");
        ModelSizeFilter := GetFilter("Model Size Filter");
        ModelSizeRunFilter := GetFilter("Model Size Run Filter");
        ModelVariantFilter := GetFilter("Model Variant Filter");
        CurrPage.ProdBOMLine.Page.UpdateSubPage();
    end;

    var
        VersionMgt: Codeunit VersionManagement;
        ActiveVersionCode: Code[20];
        WithOutBasePositions_G: Boolean;
        ModelColourFilter: Text;
        ModelSizeFilter: Text;
        ModelSizeRunFilter: Text;
        ModelVariantFilter: Text;

    local procedure WithOutBasePositionsGOnAfterValidate()
    begin
        CurrPage.ProdBOMLine.Page.WithOutBasePositions(WithOutBasePositions_G);
        //CurrPage.UPDATE(FALSE);
        CurrPage.ProdBOMLine.Page.UpdateSubPage();
    end;
}

