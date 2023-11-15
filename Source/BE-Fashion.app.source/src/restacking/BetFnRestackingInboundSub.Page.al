/// <summary>
/// [restacking]
/// </summary>
page 5594123 "BET FN Restacking Inbound Sub"
{
    Caption = 'Restacking Inbound Quantity';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Restacking Inbound";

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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No..';
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Editable = false;
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Description.';
                }
                field(ItemCategory; Rec."Item Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Category.';
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Description.';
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(FromLocationName; Rec."From-Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From-Location Name.';
                }
                field(FromLocationAddress; Rec."From-Location Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From-Location Address.';
                }
                field(FromLocationCity; Rec."From-Location City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From-Location City.';
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To Location Code.';
                }
                field(ToLocationName; Rec."To-Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To-Location Name.';
                }
                field(ToLocationAddress; Rec."To-Location Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To-Location Address.';
                }
                field(ToLocationCity; Rec."To-Location City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To-Location City.';
                }
                field(QuantityCalc; Rec."Quantity (calc.)")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity (calc.).';
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity.';
                }
                field(ToIgnore; Rec."To Ignore")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To Ignore.';

                    trigger OnValidate()
                    var
                        BETFNRestackingInbound: Record "BET FN Restacking Inbound";
                    begin
                        if (Rec."Variant Code" = '') then begin
                            BETFNRestackingInbound.Reset();
                            BETFNRestackingInbound.SetRange("Document No.", Rec."Document No.");
                            BETFNRestackingInbound.SetRange("Item No.", Rec."Item No.");
                            BETFNRestackingInbound.SetRange(Colour, Rec.Colour);
                            BETFNRestackingInbound.SetRange("From-Location Code", Rec."From-Location Code");
                            BETFNRestackingInbound.SetFilter("Variant Code", '<>', '');
                            BETFNRestackingInbound.LockTable();
                            BETFNRestackingInbound.ModifyAll("To Ignore", Rec."To Ignore");
                        end;
                        CurrPage.Update();
                    end;
                }
                field(SplitQtyForNoOfLocation; Rec."Split Qty. for No. of Location")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Split Qty. for No. of Location.';
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Comment.';
                }
                field(AddToLocationCode; Rec."Add. To-Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Additional To-Location Code.';
                    Editable = Rec."Variant Code" = '';
                }
                field(SalesRateColourToLoc; Rec."Sales Rate Colour To-Loc.")
                {
                    ToolTip = 'Specifies the Sales Rate Colour To-Loc..';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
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
    }

    trigger OnModifyRecord(): Boolean
    begin
        Rec."Modified manually" := true;
    end;
}

