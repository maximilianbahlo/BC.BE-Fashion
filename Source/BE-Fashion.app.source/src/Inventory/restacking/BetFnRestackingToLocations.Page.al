/// <summary>
/// [restacking]
/// </summary>
page 5594119 "BET FN Restacking To-Locations"
{
    Caption = 'Restacking To-Locations';
    PageType = ListPart;
    SourceTable = "BET FN Restacking To-Loc.";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Restacking Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(DocumentNo; Rec."Document No.")
                {
                    Visible = false;
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                }
                field(Address; Rec.Address)
                {
                    Editable = false;
                }
                field(City; Rec.City)
                {
                    Editable = false;
                }
                field(AttachedToCompany; Rec."Attached to Company")
                {
                    Editable = false;
                }
                field(CustomerPriceGroup; Rec."Customer Price Group")
                {
                    Editable = false;
                }
                field(MinInboundQty; Rec."Min. inbound Qty.")
                {
                }
                field(MaxInboundQty; Rec."Max. inbound Qty.")
                {
                }
                field(MaxQtyPerColour; Rec."Max. Qty. per Colour")
                {
                }
                field(InboundQty; Rec."Inbound Qty.")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            // action(ItemColours)
            // {
            //     CaptionML = DEU = 'Artikelfarben',
            //                 ENU = 'Item Colours';
            //     Image = AddToHome;
            //     Promoted = true;
            //     PromotedCategory = "Report";
            //     PromotedIsBig = true;
            //     RunObject = Page 61651;
            //     RunPageLink = Field1 = field("Document No."),
            //                   Field16 = field("To-Location Code");
            //     RunPageView = sorting(Field16);
            // }
            action(UpdateSalesRateSequence)
            {
                Caption = 'Update sales rate & sequence';
                Image = UpdateDescription;
                ToolTip = 'Update sales rate & sequence.';

                trigger OnAction()
                var
                    RestackingHeader_LT: Record "BET FN Restacking Header";
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Rec.TestField("Document No.");
                    RestackingHeader_LT.Get(Rec."Document No.");
                    RestackingMgt_LC.UpdateToSeq_AllLines(RestackingHeader_LT, true);
                end;
            }
        }
    }
}

