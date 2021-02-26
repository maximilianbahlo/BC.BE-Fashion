/// <summary>
/// [production]
/// Modules: 
/// </summary>
page 5079428 "BET FN Prod BOM Variant"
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
                field("No."; Rec."No.")
                {
                    Tooltip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Model No."; Rec."BET FN Model No")
                {
                    Tooltip = 'Specifies the value of the Model No. field.';
                    ApplicationArea = All;
                }
                field("Model No. 2"; Rec."BET FN Model No 2")
                {
                    Tooltip = 'Specifies the value of the Model No. 2 field.';
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."BET FN Vendor No")
                {
                    Tooltip = 'Specifies the value of the Vendor No. field.';
                    ApplicationArea = All;
                }
                field(Season; Rec."BET FN Season")
                {
                    Tooltip = 'Specifies the value of the Season field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    Tooltip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Tooltip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    Tooltip = 'Specifies the value of the Status field.';
                    ApplicationArea = All;
                }
                field("Nos. of Production BOM"; Rec."BET FN Nos Of Prod BOM")
                {
                    Tooltip = 'Specifies the value of the Nos. of Production BOM field.';
                    ApplicationArea = All;
                }
                field("Search Name"; Rec."Search Name")
                {
                    Tooltip = 'Specifies the value of the Search Name field.';
                    ApplicationArea = All;
                }
                field("Without Base Positions"; WithOutBasePositions_G)
                {
                    Tooltip = 'Specifies the value of the Without Base Positions field.';
                    ApplicationArea = All;
                    Caption = 'Without Base Positions';

                    trigger OnValidate()
                    begin
                        WithOutBasePositionsGOnAfterValidate();
                    end;
                }
                field("Model Variant Filter"; ModelVariantFilter)
                {
                    Tooltip = 'Specifies the value of the Model Variant Filter field.';
                    ApplicationArea = All;
                    Caption = 'Model Variant Filter';

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("BET FN Model Variant Filter", ModelVariantFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
                field("Model Size Run Filter"; ModelSizeRunFilter)
                {
                    Tooltip = 'Specifies the value of the Model Size Run Filter field.';
                    ApplicationArea = All;
                    Caption = 'Model Size Run Filter';

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("BET FN Model Size Run Filter", ModelSizeRunFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
                field("Model Size Filter"; ModelSizeFilter)
                {
                    Tooltip = 'Specifies the value of the Model Size Filter field.';
                    ApplicationArea = All;
                    Caption = 'Model Size Filter';

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("BET FN Model Size Filter", ModelSizeFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
                field("Model Colour Filter"; ModelColourFilter)
                {
                    Tooltip = 'Specifies the value of the Model Colour Filter field.';
                    ApplicationArea = All;
                    Caption = 'Model Colour Filter';

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("BET FN Model Colour Filter", ModelColourFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
            }
            part(ProdBOMLine; "BET FN Prod BOM Variant Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Production BOM No." = FIELD("No."),
                              "BET FN Model Variant" = FIELD(FILTER("BET FN Model Variant Filter")),
                              "BET FN Model Colour" = FIELD(FILTER("BET FN Model Colour Filter")),
                              "BET FN Model Size Run" = FIELD(FILTER("BET FN Model Size Run Filter")),
                              "BET FN Model Size" = FIELD(FILTER("BET FN Model Size Filter"));
            }
        }
        area(factboxes)
        {
            part("<Item Picture Part>"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("BET FN Model No");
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
                    Tooltip = 'Co&mments';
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
        ActiveVersionCode := VersionMgt.GetBOMVersion(Rec."No.", WorkDate(), true);
        ModelColourFilter := Rec.GetFilter("BET FN Model Colour Filter");
        ModelSizeFilter := Rec.GetFilter("BET FN Model Size Filter");
        ModelSizeRunFilter := Rec.GetFilter("BET FN Model Size Run Filter");
        ModelVariantFilter := Rec.GetFilter("BET FN Model Variant Filter");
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
        //CurrPage.Update(false);
        CurrPage.ProdBOMLine.Page.UpdateSubPage();
    end;
}

