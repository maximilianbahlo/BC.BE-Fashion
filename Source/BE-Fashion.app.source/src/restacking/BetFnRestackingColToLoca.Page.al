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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                ShowAsTree = true;
                IndentationColumn = Rec.Indentation;

                field(DocumentNo; Rec."Document No.")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document No..';
                }
                field(LineNo; Rec."Line No.")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Line No..';
                }
                field(ItemNo; Rec."Item No.")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No..';
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Description.';
                }
                field(SizeRun; Rec."Size Run")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size Run Code.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Code.';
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
                field(ColourDescription; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Description.';
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To-Location Code.';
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
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inventory.';
                }
                field(FirstReceiptDate; Rec."First Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the First Receipt Date.';
                }
                field(QtyToDistribute; Rec."Qty. to distribute")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Qty. to distribute.';
                }
                field(QtyCentralWhse; Rec."Qty. Central Whse.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Qty. Central Whse..';
                }
                field(NoOfWeeksFirstReceipt; Rec."No. of Weeks First Receipt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Weeks First Receipt.';
                }
                field(ModifiedManually; Rec."Modified manually")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Modified manually.';
                }
                field(GrossSalesPrice; Rec."Gross Sales Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Gross Sales Price.';
                }
                field(DirectUnitCost; Rec."Direct Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Direct Unit Cost.';
                }
                field(SalesMargin; Rec."Sales Margin")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sales Margin.';
                }
                field(CustPriceGroup; Rec."Cust. Price Group")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Price Group.';
                }
                field(VendorNo; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Vendor No..';
                }
                field(ToCompany; Rec."To-Company")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To-Company.';
                }
                field(SalesRateColourToLoc; Rec."Sales Rate Colour To-Loc.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sales Rate Colour To-Loc..';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sequence.';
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
                action(UpdateSalesRateSequence)
                {
                    Caption = 'Update sales rate & sequence';
                    Image = UpdateDescription;
                    ApplicationArea = All;
                    ToolTip = 'Update sales rate & sequence.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action UpdateSalesRateSequence2';
                    ObsoleteTag = '21.4';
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
                    ApplicationArea = All;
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
                }
#pragma warning restore AL0432
            }
        }
    }
}

