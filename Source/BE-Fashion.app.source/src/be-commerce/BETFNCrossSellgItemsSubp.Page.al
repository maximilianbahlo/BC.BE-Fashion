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
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';

                    trigger OnValidate()
                    begin
                        SetEnableFields();
                    end;
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Enabled = SetEnableItemColour_G;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Enabled = SetEnableItemSizeRun_G;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Enabled = SetEnableItemSize_G;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Enabled = SetEnableItemVariant_G;
                }
                field("Cross Item No."; "Cross Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Item No.';
                }
                field("Cross Item No. 2"; "Cross Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Item No. 2.';
                }
                field("Cross Colour Code"; "Cross Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Colour Code.';
                    Enabled = SetEnableCrossItemColour_G;
                }
                field("Cross Size Run"; "Cross Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Size Run.';
                    Enabled = SetEnableCrossItemSizeRun_G;
                }
                field("Cross Size"; "Cross Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Size.';
                    Enabled = SetEnableCrossItemSize_G;
                }
                field("Cross Variant Code"; "Cross Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cross Variant Code.';
                    Enabled = SetEnableCrossItemVariant_G;
                }
                field("Cross Item Description"; "Cross Item Description")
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
                        CopyDynamicAttributesToItems(CrossSellingItem_LT);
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
                        CopyDynamicAttributesToChannel(CrossSellingItem_LT);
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
        case Type of

            Type::Item:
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

            Type::Colour:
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

            Type::Size:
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

            Type::"Item Variant":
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

