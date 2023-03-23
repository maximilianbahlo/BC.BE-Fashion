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

    layout
    {
        area(content)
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
                    ApplicationArea = All;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Item No. 2.';
                    ApplicationArea = All;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    ApplicationArea = All;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    ToolTip = 'Specifies the Colour Code.';
                    ApplicationArea = All;
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    ApplicationArea = All;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size Run Code field.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    Visible = false;
                }
                field(FromLocationCode; Rec."From-Location Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the From Location Code.';
                    ApplicationArea = All;
                }
                field(FromLocationName; Rec."From-Location Name")
                {
                    ToolTip = 'Specifies the From-Location Name.';
                    ApplicationArea = All;
                }
                field(FromLocationAddress; Rec."From-Location Address")
                {
                    ToolTip = 'Specifies the From-Location Address.';
                    ApplicationArea = All;
                }
                field(FromLocationCity; Rec."From-Location City")
                {
                    ToolTip = 'Specifies the From-Location City.';
                    ApplicationArea = All;
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the To Location Code.';
                    ApplicationArea = All;
                }
                field(ToLocationName; Rec."To-Location Name")
                {
                    ToolTip = 'Specifies the To-Location Name.';
                    ApplicationArea = All;
                }
                field(ToLocationAddress; Rec."To-Location Address")
                {
                    ToolTip = 'Specifies the To-Location Address.';
                    ApplicationArea = All;
                }
                field(ToLocationCity; Rec."To-Location City")
                {
                    ToolTip = 'Specifies the To-Location City.';
                    ApplicationArea = All;
                }
                field(QuantityCalc; Rec."Quantity (calc.)")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Quantity (calc.).';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                    ToolTip = 'Specifies the Quantity.';
                    ApplicationArea = All;
                }
                field(ToIgnore; Rec."To Ignore")
                {
                    ToolTip = 'Specifies the To Ignore.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(SplitQtyForNoOfLocation; Rec."Split Qty. for No. of Location")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Split Qty. for No. of Location.';
                    ApplicationArea = All;
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                    ApplicationArea = All;
                }
                field(AddToLocationCode; Rec."Add. To-Location Code")
                {
                    ToolTip = 'Specifies the Additional To-Location Code.';
                    ApplicationArea = All;
                    Editable = Rec."Variant Code" = '';
                }
            }
        }
    }

    actions
    {
        area(processing)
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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

