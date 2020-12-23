/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407570 "BET FN Free Text Attrs Assgd"
{
    // [be-commerce]

    Caption = 'Free Text Attributes Assigned';
    PageType = ListPart;
    SourceTable = "BET FN Free Text Attr Assgd";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Sort Order"; "Sort Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sort Order.';
                    Visible = false;
                }
                field("Free Text Attribute Code"; "Free Text Attribute Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Free Text Attribute Code.';
                }
                field("Free Text Attribute Descr."; "Free Text Attribute Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Free Text Attribute Descr.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Free Text Attribute",
                                                                   "Free Text Attribute Code",
                                                                   '',
                                                                   '',
                                                                   '',
                                                                   true,
                                                                   false,
                                                                   FieldNo("Free Text Attribute Descr."));
                    end;
                }
                field("Free Text"; "Free Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Free Text.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Free Text Attr Assgd",
                                                                   "Item No.",
                                                                   "Webshop Channel Code",
                                                                   "Free Text Attribute Code",
                                                                   '',
                                                                   false,
                                                                   true,
                                                                   FieldNo("Free Text"));
                        CurrPage.Update(false);
                    end;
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
                        FreeTextAttributeAssigned_LT: Record "BET FN Free Text Attr Assgd";
                    begin
                        CurrPage.SetSelectionFilter(FreeTextAttributeAssigned_LT);
                        CopyFreeTextAttributeToItems(FreeTextAttributeAssigned_LT);
                    end;
                }
                action("Copy to Channels")
                {
                    ApplicationArea = All;
                    Caption = 'Copy to Channels';
                    Tooltip = 'Copy to Channels';
                    Image = Copy;

                    trigger OnAction()
                    var
                        FreeTextAttributeAssigned_LT: Record "BET FN Free Text Attr Assgd";
                    begin
                        CurrPage.SetSelectionFilter(FreeTextAttributeAssigned_LT);
                        CopyFreeTextAttributeToChannels(FreeTextAttributeAssigned_LT);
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

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

