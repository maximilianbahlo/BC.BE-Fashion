page 5407565 "Dynamic Attributes"
{
    // BE.Commerce

    Caption = 'Dynamic Attributes';
    PageType = List;
    SourceTable = "Dynamic Attribute";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Dynamic Attribute",
                                                                   Code,
                                                                   '',
                                                                   '',
                                                                   '',
                                                                   false,
                                                                   true,
                                                                   FieldNo(Description));
                        CurrPage.Update(false);
                    end;
                }
                field("Filter"; Filter)
                {
                }
                field(Show; Show)
                {
                }
            }
        }
        area(factboxes)
        {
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
        area(navigation)
        {
            group("Master Data")
            {
                Caption = 'Master Data';
                action(Werte)
                {
                    Caption = 'Values';
                    Image = Relationship;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Dynamic Attribute Values";
                    RunPageLink = "Dynamic Attribute Code" = FIELD(Code);
                }
                action(Translations)
                {
                    Caption = 'Translations';
                    Image = Translations;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Dynamic Attribute",
                                                                   Code,
                                                                   '',
                                                                   '',
                                                                   '',
                                                                   false,
                                                                   true,
                                                                   FieldNo(Description));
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
                    Caption = 'Export';
                    Image = XMLFile;
                    RunObject = XMLport "Dynamic Attribute Export";
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable := not CurrPage.LookupMode();
    end;
}

