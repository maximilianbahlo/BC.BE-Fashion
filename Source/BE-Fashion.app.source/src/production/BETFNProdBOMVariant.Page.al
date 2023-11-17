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
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Model No."; Rec."BET FN Model No")
                {
                    ToolTip = 'Specifies the value of the Model No. field.';
                }
                field("Model No. 2"; Rec."BET FN Model No 2")
                {
                    ToolTip = 'Specifies the value of the Model No. 2 field.';
                }
                field("Vendor No."; Rec."BET FN Vendor No")
                {
                    ToolTip = 'Specifies the value of the Vendor No. field.';
                }
                field(Season; Rec."BET FN Season")
                {
                    ToolTip = 'Specifies the value of the Season field.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field("Nos. of Production BOM"; Rec."BET FN Nos Of Prod BOM")
                {
                    ToolTip = 'Specifies the value of the Nos. of Production BOM field.';
                }
                field("Search Name"; Rec."Search Name")
                {
                    ToolTip = 'Specifies the value of the Search Name field.';
                }
                field("Without Base Positions"; WithOutBasePositions_G)
                {
                    ToolTip = 'Specifies the value of the Without Base Positions field.';
                    Caption = 'Without Base Positions';

                    trigger OnValidate()
                    begin
                        WithOutBasePositionsGOnAfterValidate();
                    end;
                }
                field("Model Variant Filter"; ModelVariantFilter)
                {
                    ToolTip = 'Specifies the value of the Model Variant Filter field.';
                    Caption = 'Model Variant Filter';

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("BET FN Model Variant Filter", ModelVariantFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
                field("Model Size Run Filter"; ModelSizeRunFilter)
                {
                    ToolTip = 'Specifies the value of the Model Size Run Filter field.';
                    Caption = 'Model Size Run Filter';

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("BET FN Model Size Run Filter", ModelSizeRunFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
                field("Model Size Filter"; ModelSizeFilter)
                {
                    ToolTip = 'Specifies the value of the Model Size Filter field.';
                    Caption = 'Model Size Filter';

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("BET FN Model Size Filter", ModelSizeFilter);
                        CurrPage.ProdBOMLine.Page.UpdateSubPage();
                    end;
                }
                field("Model Colour Filter"; ModelColourFilter)
                {
                    ToolTip = 'Specifies the value of the Model Colour Filter field.';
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
                SubPageLink = "Production BOM No." = field("No."),
                              "BET FN Model Variant" = field(filter("BET FN Model Variant Filter")),
                              "BET FN Model Colour" = field(filter("BET FN Model Colour Filter")),
                              "BET FN Model Size Run" = field(filter("BET FN Model Size Run Filter")),
                              "BET FN Model Size" = field(filter("BET FN Model Size Filter"));
            }
        }
        area(FactBoxes)
        {
            part("<Item Picture Part>"; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("BET FN Model No");
                SubPageView = sorting("No.");
            }
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Prod. BOM")
            {
                Caption = 'Prod. BOM';
                action("Co&mments")
                {
                    Caption = 'Comments';
                    ToolTip = 'Comments';
                    Image = ViewComments;
                    RunObject = page "Manufacturing Comment Sheet";
                    RunPageLink = "Table Name" = const("Production BOM Header"),
                                  "No." = field("No.");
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
        WithOutBasePositions_G: Boolean;
        ActiveVersionCode: Code[20];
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

