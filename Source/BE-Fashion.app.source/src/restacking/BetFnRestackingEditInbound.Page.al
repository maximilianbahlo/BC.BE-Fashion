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
                    ToolTip = 'Specifies the Item No..';
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the value of the Size Run Code field.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the value of the Size field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    Visible = false;
                }
                field(FromLocationCode; Rec."From-Location Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(FromLocationName; Rec."From-Location Name")
                {
                    ToolTip = 'Specifies the From-Location Name.';
                }
                field(FromLocationAddress; Rec."From-Location Address")
                {
                    ToolTip = 'Specifies the From-Location Address.';
                }
                field(FromLocationCity; Rec."From-Location City")
                {
                    ToolTip = 'Specifies the From-Location City.';
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the To Location Code.';
                }
                field(ToLocationName; Rec."To-Location Name")
                {
                    ToolTip = 'Specifies the To-Location Name.';
                }
                field(ToLocationAddress; Rec."To-Location Address")
                {
                    ToolTip = 'Specifies the To-Location Address.';
                }
                field(ToLocationCity; Rec."To-Location City")
                {
                    ToolTip = 'Specifies the To-Location City.';
                }
                field(QuantityCalc; Rec."Quantity (calc.)")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Quantity (calc.).';
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                    ToolTip = 'Specifies the Quantity.';
                }
                field(ToIgnore; Rec."To Ignore")
                {
                    ToolTip = 'Specifies the To Ignore.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(SplitQtyForNoOfLocation; Rec."Split Qty. for No. of Location")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Split Qty. for No. of Location.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                }
                field(AddToLocationCode; Rec."Add. To-Location Code")
                {
                    ToolTip = 'Specifies the Additional To-Location Code.';
                    Editable = Rec."Variant Code" = '';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("<Action1117300008>")
            {
                Caption = 'Functions';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Functions Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
            }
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
                    CurrPage.Update();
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
                    CurrPage.Update();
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

