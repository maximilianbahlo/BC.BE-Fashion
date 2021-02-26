/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407565 "BET FN Dynamic Attributes"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'Dynamic Attributes';
    PageType = List;
    SourceTable = "BET FN Dynamic Attribute";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Dynamic Attribute",
                                                                   Rec.Code,
                                                                   '',
                                                                   '',
                                                                   '',
                                                                   false,
                                                                   true,
                                                                   Rec.FieldNo(Description));
                        CurrPage.Update(false);
                    end;
                }
                field("Filter"; Rec.Filter)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filter.';
                }
                field(Show; Rec.Show)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Show.';
                }
            }
        }
        area(factboxes)
        {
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
            group("Master Data")
            {
                Caption = 'Master Data';
                action(Werte)
                {
                    ApplicationArea = All;
                    Caption = 'Values';
                    Tooltip = 'Values';
                    Image = Relationship;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Dynamic Attribute Vals";
                    RunPageLink = "Dynamic Attribute Code" = FIELD(Code);
                }
                action(Translations)
                {
                    ApplicationArea = All;
                    Caption = 'Translations';
                    Tooltip = 'Translations';
                    Image = Translations;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Dynamic Attribute",
                                                                   Rec.Code,
                                                                   '',
                                                                   '',
                                                                   '',
                                                                   false,
                                                                   true,
                                                                   Rec.FieldNo(Description));
                        CurrPage.Update(false);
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
                    RunObject = XMLport "BET FN Dynamic Attribute Expt";
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable := not CurrPage.LookupMode();
    end;
}

