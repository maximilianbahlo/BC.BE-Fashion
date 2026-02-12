namespace BeTerna.Fashion.Inventory.Lot.Document;

page 5407866 "Item Lot Card"
{
    ApplicationArea = All;
    DataCaptionFields = "Item No.", "Lot Code";
    InsertAllowed = false;
    Caption = 'Item Lot';
    PageType = Card;
    SourceTable = "BET FN Lot Header";
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                group(Item)
                {
                    Caption = 'Item';
                    field("Item No."; Rec."Item No.")
                    {
                        Editable = false;
                    }
                    field("Lot Code"; Rec."Lot Code")
                    {
                        Editable = false;
                    }
                    field("Lot Description"; Rec."Lot Description")
                    {
                        Editable = false;
                    }
                    field("Size Run Type"; Rec."Size Run Type")
                    {
                        trigger OnValidate()
                        begin
                            SetEditable();
                            CurrPage.ItemLotSubpage.Page.CreateLotMatrix(Rec, ShowOnlyRecordedVariants);
                        end;
                    }
                    field("Size Run Type Code"; Rec."Size Run Type Code")
                    {
                        Editable = SourceCodeEditable;

                        trigger OnValidate()
                        begin
                            CurrPage.ItemLotSubpage.Page.CreateLotMatrix(Rec, ShowOnlyRecordedVariants);
                        end;
                    }
                }
                group(LotInformation)
                {
                    Caption = 'Lot Information';
                    field("Lot Type"; Rec."Item Lot Type")
                    {
                        Editable = false;
                    }
                    field("Lot Quantity"; Rec."Lot Quantity")
                    {
                    }
                    field("No. of Item Lot Colours"; Rec."No. of Item Lot Colours")
                    {
                        Editable = false;
                    }
                    field("GTIN Code"; Rec."GTIN Code")
                    {
                        Editable = false;
                    }
                    field("Show Only Recorded Variants"; ShowOnlyRecordedVariants)
                    {
                        Caption = 'Show Only Recorded Variants';
                        ToolTip = 'Specifies whether to show only recorded variants or all.';
                        trigger OnValidate()
                        begin
                            CurrPage.ItemLotSubpage.Page.CreateLotMatrix(Rec, ShowOnlyRecordedVariants);
                        end;
                    }
                }
            }
            part(ItemLotSubpage; "Item Lot Subpage")
            {
                SubPageLink = "Item No." = field("Item No."),
                              "Lot Code" = field("Lot Code");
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

    var
        SourceCodeEditable: Boolean;
        ShowOnlyRecordedVariants: Boolean;

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable();
        CurrPage.ItemLotSubpage.Page.CreateLotMatrix(Rec, ShowOnlyRecordedVariants);
    end;

    local procedure SetEditable()
    begin
        SourceCodeEditable := Rec."Size Run Type" <> Rec."Size Run Type"::" ";
    end;

}
