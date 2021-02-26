/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407567 "BET FN Dyn Attrs Assgd Subp"
{
    // [be-commerce]

    Caption = 'Dynamic Attributes Assigned Sub';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "BET FN Dynamic Attribute Assgd";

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
                }
                field("Dynamic Attribute Code"; Rec."Dynamic Attribute Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dynamic Attribute Code.';
                }
                field("Dyn. Attribute Description"; Rec."Dyn. Attribute Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dyn. Attribute Description.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        DynamicAttribute_LT: Record "BET FN Dynamic Attribute";
                        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Dynamic Attribute",
                                                                   Rec."Dynamic Attribute Code",
                                                                   '',
                                                                   '',
                                                                   '',
                                                                   true,
                                                                   false,
                                                                   DynamicAttribute_LT.FieldNo(Description));
                    end;
                }
                field("Dynamic Attribute Value Code"; Rec."Dynamic Attribute Value Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dynamic Attribute Value Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        DynamicAttributeValue_LT: Record "BET FN Dynamic Attribute Value";
                        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Dynamic Attribute Value",
                                                                   Rec."Dynamic Attribute Code",
                                                                   Rec."Dynamic Attribute Value Code",
                                                                   '',
                                                                   '',
                                                                   true,
                                                                   false,
                                                                   DynamicAttributeValue_LT.FieldNo(Description));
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
                        DynamicAttributeAssigned_LT: Record "BET FN Dynamic Attribute Assgd";
                    begin
                        CurrPage.SetSelectionFilter(DynamicAttributeAssigned_LT);
                        Rec.CopyDynamicAttributesToItems(DynamicAttributeAssigned_LT);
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
                        DynamicAttributeAssigned_LT: Record "BET FN Dynamic Attribute Assgd";
                    begin
                        CurrPage.SetSelectionFilter(DynamicAttributeAssigned_LT);
                        Rec.CopyDynamicAttributesToChannels(DynamicAttributeAssigned_LT);
                    end;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        Rec."Webshop Channel Code" := WebshopMgt_LC.GetDefaulltWebshopChannel();
    end;
}

