namespace BeTerna.Fashion.Inventory.Lot.Document;

using BeTerna.Fashion.Inventory.Lot;

page 5407824 "Default Lot Card"
{
    ApplicationArea = All;
    Caption = 'Default Lot';
    PageType = Card;
    SourceTable = "Default Lot Header";
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                    trigger OnValidate()
                    begin
                        SetEditable();
                        CurrPage.DefaultLotSubpage.Page.CreateLotMatrix(Rec, ShowOnlyRecordedSizes);
                    end;
                }
                field("Source Code"; Rec."Source Code")
                {
                    Editable = SourceCodeEditable;
                    trigger OnValidate()
                    begin
                        CurrPage.DefaultLotSubpage.Page.CreateLotMatrix(Rec, ShowOnlyRecordedSizes);
                    end;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field(Division; Rec.Division)
                {
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = ItemCategoryCodeVisible;
                }
                field(Brand; Rec.Brand)
                {
                }
                field(Season; Rec.Season)
                {
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                }
                field("Sizes"; DefaultLotHelper.GetSizeRangeForDefaultLotCode(Rec."No."))
                {
                    Caption = 'Sizes';
                    ToolTip = 'Specifies the size of the lot.';
                }
                field(Blocked; Rec.Blocked)
                {
                }
                field("Show Only Recorded Variants"; ShowOnlyRecordedSizes)
                {
                    Caption = 'Show Only Recorded Sizes';
                    ToolTip = 'Specifies whether to show only recorded sizes or all.';
                    trigger OnValidate()
                    begin
                        CurrPage.DefaultLotSubpage.Page.CreateLotMatrix(Rec, ShowOnlyRecordedSizes);
                    end;
                }
            }
            part(DefaultLotSubpage; "Default Lot Subpage")
            {
                SubPageLink = "Default Lot No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"Default Lot Card");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Default Lot Card");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Default Lot Card");
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable();
        CurrPage.DefaultLotSubpage.Page.CreateLotMatrix(Rec, ShowOnlyRecordedSizes);
    end;

    local procedure SetEditable()
    begin
        SourceCodeEditable := Rec."Source Type" <> Rec."Source Type"::" ";
    end;

    var
        DefaultLotHelper: Codeunit "Default Lot Helper";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        SourceCodeEditable: Boolean;
        ItemCategoryCodeVisible: Boolean;
        MainWaregroupVisible: Boolean;
        DivisionVisible: Boolean;
        ShowOnlyRecordedSizes: Boolean;

}
