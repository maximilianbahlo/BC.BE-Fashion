/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407566 "BET FN Dynamic Attribute Vals"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Dynamic Attribute Values';
    PageType = List;
    SourceTable = "BET FN Dynamic Attribute Value";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Dynamic Attribute Code"; Rec."Dynamic Attribute Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dynamic Attribute Code.';
                    Visible = false;
                }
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
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Dynamic Attribute Value",
                                                                   Rec."Dynamic Attribute Code",
                                                                   Rec.Code,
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
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079205; Notes)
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
                Image = DataEntry;
                action("Übersetzungen")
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
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Dynamic Attribute Value",
                                                                   Rec."Dynamic Attribute Code",
                                                                   Rec.Code,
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
    }
}

