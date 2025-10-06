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
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "BET FN Restacking Header" = r;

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
                }
                field(LineNo; Rec."Line No.")
                {
                    Visible = false;
                }
                field(ItemNo; Rec."Item No.")
                {
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field(ItemDescription; Rec."Item Description")
                {
                }
                field(SizeRun; Rec."Size Run")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(ColourDescription; Rec."Colour Description")
                {
                }
                field(ToLocationCode; Rec."To-Location Code")
                {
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
                field(Inventory; Rec.Inventory)
                {
                }
                field(FirstReceiptDate; Rec."First Receipt Date")
                {
                }
                field(QtyToDistribute; Rec."Qty. to distribute")
                {
                }
                field(QtyCentralWhse; Rec."Qty. Central Whse.")
                {
                }
                field(NoOfWeeksFirstReceipt; Rec."No. of Weeks First Receipt")
                {
                }
                field(ModifiedManually; Rec."Modified manually")
                {
                }
                field(GrossSalesPrice; Rec."Gross Sales Price")
                {
                }
                field(DirectUnitCost; Rec."Direct Unit Cost")
                {
                }
                field(SalesMargin; Rec."Sales Margin")
                {
                }
                field(CustPriceGroup; Rec."Cust. Price Group")
                {
                    Editable = false;
                }
                field(VendorNo; Rec."Vendor No.")
                {
                }
                field(ToCompany; Rec."To-Company")
                {
                }
                field(SalesRateColourToLoc; Rec."Sales Rate Colour To-Loc.")
                {
                }
                field(Sequence; Rec.Sequence)
                {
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

