/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407571 "BET FN Cross Sellg Items Subp"
{
    // [be-commerce]

    AutoSplitKey = true;
    Caption = 'Cross Selling Items Sub';
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "BET FN Cross Selling Item";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                FreezeColumn = "Variant Code";
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';

                    trigger OnValidate()
                    begin
                        SetEnableFields();
                    end;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Enabled = SetEnableItemColour_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Enabled = SetEnableItemSizeRun_G;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Enabled = SetEnableItemSize_G;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Enabled = SetEnableItemVariant_G;
                }
                field("Cross Item No."; Rec."Cross Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Item No.';
                }
                field("Cross Item No. 2"; Rec."Cross Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Item No. 2.';
                }
                field("Cross Colour Code"; Rec."Cross Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Colour Code.';
                    Enabled = SetEnableCrossItemColour_G;
                }
                field("Cross Size Run"; Rec."Cross Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Size Run.';
                    Enabled = SetEnableCrossItemSizeRun_G;
                }
                field("Cross Size"; Rec."Cross Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Size.';
                    Enabled = SetEnableCrossItemSize_G;
                }
                field("Cross Variant Code"; Rec."Cross Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Variant Code.';
                    Enabled = SetEnableCrossItemVariant_G;
                }
                field("Cross Item Description"; Rec."Cross Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Item Description.';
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
                action("Copy to Item Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Copy to Item Selection';
                    Tooltip = 'Copy to Item Selection';
                    Image = Copy;

                    trigger OnAction()
                    var
                        CrossSellingItem_LT: Record "BET FN Cross Selling Item";
                    begin
                        CurrPage.SetSelectionFilter(CrossSellingItem_LT);
                        Rec.CopyDynamicAttributesToItems(CrossSellingItem_LT);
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
                        CrossSellingItem_LT: Record "BET FN Cross Selling Item";
                    begin
                        CurrPage.SetSelectionFilter(CrossSellingItem_LT);
                        Rec.CopyDynamicAttributesToChannel(CrossSellingItem_LT);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetEnableFields();
    end;

    trigger OnInit()
    begin
        SetEnableFields();
    end;

    var
        SetEnableCrossItemColour_G: Boolean;
        SetEnableCrossItemSizeRun_G: Boolean;
        SetEnableCrossItemSize_G: Boolean;
        SetEnableCrossItemVariant_G: Boolean;
        SetEnableItemColour_G: Boolean;
        SetEnableItemSizeRun_G: Boolean;
        SetEnableItemSize_G: Boolean;
        SetEnableItemVariant_G: Boolean;

    [Scope('OnPrem')]
    procedure SetEnableFields()
    begin
        case Rec.Type of

            Rec.Type::Item:
                begin
                    SetEnableCrossItemColour_G := false;
                    SetEnableCrossItemSizeRun_G := false;
                    SetEnableCrossItemSize_G := false;
                    SetEnableCrossItemVariant_G := false;

                    SetEnableItemColour_G := false;
                    SetEnableItemSizeRun_G := false;
                    SetEnableItemSize_G := false;
                    SetEnableItemVariant_G := false;
                end;

            Rec.Type::Colour:
                begin
                    SetEnableCrossItemColour_G := true;
                    SetEnableCrossItemSizeRun_G := false;
                    SetEnableCrossItemSize_G := false;
                    SetEnableCrossItemVariant_G := false;

                    SetEnableItemColour_G := true;
                    SetEnableItemSizeRun_G := false;
                    SetEnableItemSize_G := false;
                    SetEnableItemVariant_G := false;
                end;

            Rec.Type::Size:
                begin
                    SetEnableCrossItemColour_G := false;
                    SetEnableCrossItemSizeRun_G := true;
                    SetEnableCrossItemSize_G := true;
                    SetEnableCrossItemVariant_G := false;

                    SetEnableItemColour_G := false;
                    SetEnableItemSizeRun_G := true;
                    SetEnableItemSize_G := true;
                    SetEnableItemVariant_G := false;
                end;

            Rec.Type::"Item Variant":
                begin
                    SetEnableCrossItemColour_G := true;
                    SetEnableCrossItemSizeRun_G := true;
                    SetEnableCrossItemSize_G := true;
                    SetEnableCrossItemVariant_G := true;

                    SetEnableItemColour_G := true;
                    SetEnableItemSizeRun_G := true;
                    SetEnableItemSize_G := true;
                    SetEnableItemVariant_G := true;
                end;
        end;
    end;
}

