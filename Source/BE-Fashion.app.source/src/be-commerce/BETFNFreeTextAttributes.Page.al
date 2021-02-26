/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407569 "BET FN Free Text Attributes"
{
    // [be-commerce]
    // BEDAV CLI 18.12.15 Action Export -> XMLport geändert

    ApplicationArea = All;
    Caption = 'Free Text Attributes';
    PageType = List;
    SourceTable = "BET FN Free Text Attribute";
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
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Free Text Attribute",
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
                field("Sort Order"; Rec."Sort Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sort Order.';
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
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Free Text Attribute",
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
                    RunObject = XMLport "BET FN Free Text Attr Expt";
                }
            }
        }
    }
}

