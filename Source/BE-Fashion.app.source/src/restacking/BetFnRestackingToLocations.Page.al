/// <summary>
/// [restacking]
/// </summary>
page 5594119 "BET FN Restacking To-Locations"
{
    Caption = 'Restacking To-Locations';
    PageType = ListPart;
    SourceTable = "BET FN Restacking To-Loc.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(DocumentNo; Rec."Document No.")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document No..';
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To-Location Code.';
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Name.';
                }
                field(Address; Rec.Address)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Address.';
                }
                field(City; Rec.City)
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the City.';
                }
                field(AttachedToCompany; Rec."Attached to Company")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Attached to Company.';
                }
                field(CustomerPriceGroup; Rec."Customer Price Group")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Price Group.';
                }
                field(MinInboundQty; Rec."Min. inbound Qty.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Min. inbound Qty..';
                }
                field(MaxInboundQty; Rec."Max. inbound Qty.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Max. inbound Qty..';
                }
                field(MaxQtyPerColour; Rec."Max. Qty. per Colour")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Max. Qty. per Colour.';
                }
                field(InboundQty; Rec."Inbound Qty.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inbound Qty..';
                }
            }
        }
    }

    actions
    {
        area(processing)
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
                Caption = 'Update sales rate && sequence';
                Image = UpdateDescription;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                ToolTip = 'Update sales rate && sequence.';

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

