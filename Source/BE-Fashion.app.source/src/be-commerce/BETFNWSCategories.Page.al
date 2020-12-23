/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407563 "BET FN WS Categories"
{
    // [be-commerce]
    // BEDAV CLI 18.12.15 Action Export -> XMLport geändert

    ApplicationArea = All;
    Caption = 'Webshop Categories';
    PageType = List;
    SourceTable = "BET FN WS Category";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN WS Category",
                                                                   "Webshop Channel Code",
                                                                   Code,
                                                                   '',
                                                                   '',
                                                                   false,
                                                                   true,
                                                                   FieldNo(Description));
                        CalcFields(Description);
                    end;
                }
                field("Parent Category Code"; "Parent Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Parent Category Code.';
                }
                field(Active; Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active.';
                }
                field(Path; Path)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Path.';
                    Visible = false;
                }
                field("GetCategoryDescriptionPath(Rec)"; GetCategoryDescriptionPath(Rec))
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GetCategoryDescriptionPath(Rec).';
                    CaptionClass = '3,' + FieldCaption(Path);
                }
                field(Level; Level)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level.';
                }
                field("Lowest Level"; "Lowest Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lowest Level.';
                }
                field(Hidden; Hidden)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Hidden.';
                }
                field("Show Code"; "Show Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Show Code.';
                }
                field("Assignment Count"; "Assignment Count")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assignment Count.';
                }
                field("Meta Title"; "Meta Title")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Meta Title.';
                }
                field("Meta Description"; "Meta Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Meta Description.';
                }
                field("Meta Tags"; "Meta Tags")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Meta Tags.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079219; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079218; Notes)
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
            group("Master Data")
            {
                Caption = 'Master Data';
                action(Translations)
                {
                    ApplicationArea = All;
                    Caption = 'Translations';
                    Tooltip = 'Translations';
                    Image = Translations;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN WS Category",
                                                                   "Webshop Channel Code",
                                                                   Code,
                                                                   '',
                                                                   '',
                                                                   false,
                                                                   true,
                                                                   FieldNo(Description));
                        CalcFields(Description);
                    end;
                }
            }
        }
        area(processing)
        {
            group("Function")
            {
                Caption = 'Function';
                action(Export)
                {
                    ApplicationArea = All;
                    Caption = 'Export';
                    Tooltip = 'Export';
                    Image = XMLFile;
                    RunObject = XMLport "BET FN Category Export";
                }
                action("Copy Categorie to Webshop Channel")
                {
                    ApplicationArea = All;
                    Caption = 'Copy Categorie to Webshop Channel';
                    Tooltip = 'Copy Categorie to Webshop Channel';
                    Image = Copy;

                    trigger OnAction()
                    var
                        WebshopCategory_LT: Record "BET FN WS Category";
                        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
                    begin
                        CurrPage.SetSelectionFilter(WebshopCategory_LT);
                        Clear(WebshopMgt_LC);
                        WebshopMgt_LC.CopyWebshopCategorieToNewWebshopChannel(WebshopCategory_LT);
                    end;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        "Webshop Channel Code" := WebshopMgt_LC.GetDefaulltWebshopChannel();
    end;
}

