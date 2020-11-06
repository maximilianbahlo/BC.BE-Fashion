/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407567 "Dynamic Attributes Ass. Sub"
{
    // BE.Commerce

    Caption = 'Dynamic Attributes Assigned Sub';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Dynamic Attribute Assigned";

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
                field("Dynamic Attribute Code"; "Dynamic Attribute Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dynamic Attribute Code.';
                }
                field("Dyn. Attribute Description"; "Dyn. Attribute Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dyn. Attribute Description.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        DynamicAttribute_LT: Record "Dynamic Attribute";
                        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Dynamic Attribute",
                                                                   "Dynamic Attribute Code",
                                                                   '',
                                                                   '',
                                                                   '',
                                                                   true,
                                                                   false,
                                                                   DynamicAttribute_LT.FieldNo(Description));
                    end;
                }
                field("Dynamic Attribute Value Code"; "Dynamic Attribute Value Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dynamic Attribute Value Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        DynamicAttributeValue_LT: Record "Dynamic Attribute Value";
                        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Dynamic Attribute Value",
                                                                   "Dynamic Attribute Code",
                                                                   "Dynamic Attribute Value Code",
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
                        DynamicAttributeAssigned_LT: Record "Dynamic Attribute Assigned";
                    begin
                        CurrPage.SetSelectionFilter(DynamicAttributeAssigned_LT);
                        CopyDynamicAttributesToItems(DynamicAttributeAssigned_LT);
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
                        DynamicAttributeAssigned_LT: Record "Dynamic Attribute Assigned";
                    begin
                        CurrPage.SetSelectionFilter(DynamicAttributeAssigned_LT);
                        CopyDynamicAttributesToChannels(DynamicAttributeAssigned_LT);
                    end;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        "Webshop Channel Code" := WebshopMgt_LC.GetDefaulltWebshopChannel();
    end;
}

