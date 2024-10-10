/// <summary>
/// [restacking]
/// </summary>
page 5594120 "BET FN Restacking Col. To-Loca"
{
    Caption = 'Restacking Colours To-Location';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Restacking Col. To-Loc.";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                ShowAsTree = true;
                IndentationColumn = Rec.Indentation;

                field(DocumentNo; Rec."Document No.")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Document No..';
                }
                field(LineNo; Rec."Line No.")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Line No..';
                }
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field(SizeRun; Rec."Size Run")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Size Run Code.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour Code.';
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
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                    ToolTip = 'Specifies the To-Location Code.';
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
                field(Inventory; Rec.Inventory)
                {
                    ToolTip = 'Specifies the Inventory.';
                }
                field(FirstReceiptDate; Rec."First Receipt Date")
                {
                    ToolTip = 'Specifies the First Receipt Date.';
                }
                field(QtyToDistribute; Rec."Qty. to distribute")
                {
                    ToolTip = 'Specifies the Qty. to distribute.';
                }
                field(QtyCentralWhse; Rec."Qty. Central Whse.")
                {
                    ToolTip = 'Specifies the Qty. Central Whse..';
                }
                field(NoOfWeeksFirstReceipt; Rec."No. of Weeks First Receipt")
                {
                    ToolTip = 'Specifies the No. of Weeks First Receipt.';
                }
                field(ModifiedManually; Rec."Modified manually")
                {
                    ToolTip = 'Specifies the Modified manually.';
                }
                field(GrossSalesPrice; Rec."Gross Sales Price")
                {
                    ToolTip = 'Specifies the Gross Sales Price.';
                }
                field(DirectUnitCost; Rec."Direct Unit Cost")
                {
                    ToolTip = 'Specifies the Direct Unit Cost.';
                }
                field(SalesMargin; Rec."Sales Margin")
                {
                    ToolTip = 'Specifies the Sales Margin.';
                }
                field(CustPriceGroup; Rec."Cust. Price Group")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Customer Price Group.';
                }
                field(VendorNo; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No..';
                }
                field(ToCompany; Rec."To-Company")
                {
                    ToolTip = 'Specifies the To-Company.';
                }
                field(SalesRateColourToLoc; Rec."Sales Rate Colour To-Loc.")
                {
                    ToolTip = 'Specifies the Sales Rate Colour To-Loc..';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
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
                ObsoleteTag = '24.0';
#pragma warning disable AW0014
                Visible = false;
#pragma warning restore AW0014
                Enabled = false;
                action(UpdateSalesRateSequence)
                {
                    Caption = 'Update sales rate & sequence';
                    Image = UpdateDescription;
                    ToolTip = 'Update sales rate & sequence.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action UpdateSalesRateSequence2';
                    ObsoleteTag = '24.0';
                    Visible = false;
                    Enabled = false;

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
            group("Functions Group")
            {
                Caption = 'Functions';
                action(UpdateSalesRateSequence2)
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

#pragma warning disable AL0432
                actionref(UpdateSalesRateSequence_Promoted; UpdateSalesRateSequence)
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#31289 - Will be removed in the future';
                    ObsoleteTag = '24.0';
                }
#pragma warning restore AL0432
            }
        }
    }
}

