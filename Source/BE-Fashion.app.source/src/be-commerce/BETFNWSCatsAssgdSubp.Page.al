/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407564 "BET FN WS Cats Assgd Subp"
{

    Caption = 'Webshop Categories Assigned Sub';
    PageType = ListPart;
    SourceTable = "BET FN WS Category Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                    Editable = false;
                }
                field("Webshop Category Code"; Rec."Webshop Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Category Code.';
                }
                field("Main Category"; Rec."Main Category")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Category.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WebshopCategory_LT: Record "BET FN WS Category";
                        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN WS Category",
                                                                   Rec."Webshop Channel Code",
                                                                   Rec."Webshop Category Code",
                                                                   '',
                                                                   '',
                                                                   true,
                                                                   false,
                                                                   WebshopCategory_LT.FieldNo(Description));
                    end;
                }
                field("Webshop Category Path"; Rec."Webshop Category Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Category Path.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Lines)
            {
                Caption = 'Lines';
                action("Copy to Item Selections")
                {
                    ApplicationArea = All;
                    Caption = 'Copy to Item Selections';
                    Tooltip = 'Copy to Item Selections';
                    Image = Copy;

                    trigger OnAction()
                    var
                        WebshopCategoryAssigned_LT: Record "BET FN WS Category Assigned";
                    begin
                        CurrPage.SetSelectionFilter(WebshopCategoryAssigned_LT);
                        Rec.CopyCategeorieToItems(WebshopCategoryAssigned_LT);
                    end;
                }
            }
        }
    }
}

