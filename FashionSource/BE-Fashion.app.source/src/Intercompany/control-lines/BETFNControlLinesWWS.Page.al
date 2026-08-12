/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232706 "BET FN Control Lines WWS"
{
    AccessByPermission = tabledata "BET FN Control Line" = R;
    ApplicationArea = All;
    Caption = 'Control Lines WWS';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Control Line";
    UsageCategory = Lists;
    SourceTableTemporary = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                }
                field("S. Shpt. Shipped Not Invoiced"; Rec."S. Shpt. Shipped Not Invoiced")
                {
                    trigger OnDrillDown()
                    var
                        SalesShipmentHeader: Record "Sales Shipment Header";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;

                    begin
                        SalesShipmentHeader.Reset();
                        SalesShipmentHeader.SetCurrentKey("BET FN Shipped Not Invoiced");
                        SalesShipmentHeader.SetRange("BET FN Shipped Not Invoiced", true);

                        Clear(RecordRef);
                        RecordRef.GetTable(SalesShipmentHeader);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Posted Sales Shipments", RecordRef);
                    end;
                }
                field("P. Rcpt. Received Not Invoiced"; Rec."P. Rcpt. Received Not Invoiced")
                {
                    trigger OnDrillDown()
                    var
                        PurchRcptHeader: Record "Purch. Rcpt. Header";
                        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
                        RecordRef: RecordRef;

                    begin
                        PurchRcptHeader.Reset();
                        PurchRcptHeader.SetCurrentKey("BET FN Received Not Invoiced");
                        PurchRcptHeader.SetRange("BET FN Received Not Invoiced", true);

                        Clear(RecordRef);
                        RecordRef.GetTable(PurchRcptHeader);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Posted Purchase Receipts", RecordRef);
                    end;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079200; Notes)
            {
            }
            systempart(Control5079201; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                ToolTip = 'Update View';
                Image = Recalculate;

                trigger OnAction()
                begin
                    Rec.CreateWWSControlLines(Rec, true);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action("Controll Line Company Setup")
            {
                Caption = 'Controll Line Company Setup';
                ToolTip = 'Controll Line Company Setup';
                Image = SetupLines;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = page "BET FN Control Line Co Setup";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Update View_Promoted"; "Update View")
                {
                }
            }
        }
    }


    trigger OnOpenPage()
    begin
        Rec.CreateWWSControlLines(Rec, true);
    end;
}

