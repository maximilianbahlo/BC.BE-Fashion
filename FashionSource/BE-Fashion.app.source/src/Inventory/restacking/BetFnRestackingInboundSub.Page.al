/// <summary>
/// [restacking]
/// </summary>
page 5594123 "BET FN Restacking Inbound Sub"
{
    Caption = 'Restacking Inbound Quantity';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Restacking Inbound";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Restacking Inbound" = rm;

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
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Editable = false;
                    Visible = false;
                }
                field(ItemDescription; Rec."Item Description")
                {
                }
                field(ItemCategory; Rec."Item Category")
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

                            if not BETFNRestackingInbound.IsEmpty() then
                                BETFNRestackingInbound.ModifyAll("To Ignore", Rec."To Ignore");
                        end;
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
                field(SalesRateColourToLoc; Rec."Sales Rate Colour To-Loc.")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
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
    }

    trigger OnModifyRecord(): Boolean
    begin
        Rec."Modified manually" := true;
    end;
}

