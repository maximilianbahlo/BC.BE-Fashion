/// <summary>
/// [restacking]
/// </summary>
page 5594124 "BET FN Restacking edit Inbound"
{
    Caption = 'Restacking edit inbound Qty.';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Restacking Inbound";
    SourceTableView = sorting("From-Location Code", "Item No.", Colour, "To-Location Code");
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                ShowAsTree = true;
                IndentationColumn = Rec.Indentation;

                field(ItemNo; Rec."Item No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Editable = false;
                }
                field(ItemDescription; Rec."Item Description")
                {
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
                field(ColourDescription; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(FromLocationCode; Rec."From-Location Code")
                {
                    Editable = false;
                }
                field(FromLocationName; Rec."From-Location Name")
                {
                }
                field(FromLocationAddress; Rec."From-Location Address")
                {
                }
                field(FromLocationCity; Rec."From-Location City")
                {
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                    Editable = false;
                }
                field(ToLocationName; Rec."To-Location Name")
                {
                }
                field(ToLocationAddress; Rec."To-Location Address")
                {
                }
                field(ToLocationCity; Rec."To-Location City")
                {
                }
                field(QuantityCalc; Rec."Quantity (calc.)")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                }
                field(ToIgnore; Rec."To Ignore")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(SplitQtyForNoOfLocation; Rec."Split Qty. for No. of Location")
                {
                    Editable = false;
                }
                field(Comment; Rec.Comment)
                {
                }
                field(AddToLocationCode; Rec."Add. To-Location Code")
                {
                    Editable = Rec."Variant Code" = '';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Functions Group")
            {
                Caption = 'Functions';
            }
            action(SplitQuantity)
            {
                Caption = 'Split Quantity';
                Image = Splitlines;
                ToolTip = 'Split Quantity.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    RestackingMgt_LC.SplitInboundQty(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(ChangeToLocation)
            {
                Caption = 'Change To-Location';
                Image = UpdateShipment;
                ToolTip = 'Change To-Location.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    RestackingMgt_LC.ChangeInboundLocation(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(SplitQuantity_Promoted; SplitQuantity)
                {
                }
                actionref(ChangeToLocation_Promoted; ChangeToLocation)
                {
                }
            }
        }
    }

    trigger OnModifyRecord(): Boolean
    begin
        Rec."Modified manually" := true;
    end;
}

