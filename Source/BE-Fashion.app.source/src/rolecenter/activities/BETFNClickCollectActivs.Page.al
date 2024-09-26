/// <summary>
/// [multi-channel]
/// </summary>
page 5407576 "BET FN Click Collect Activs"
{
    Caption = 'Click & Collect Activities';
    PageType = CardPart;
    SourceTable = "BET FN Store Mgt Cue";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Orders)
            {
                ShowCaption = false;
                cuegroup(OrderCues)
                {
                    Caption = 'Sales Orders';
                    field("Sales Orders for Collect"; Rec."Sales Orders for Collect")
                    {
                        DrillDownPageId = "Sales Order List";
                        Caption = 'Open';
                        ToolTip = 'Specifies the Open Sales Orders for In-house Collection.';
                    }
                }
            }

            group(WarehouseShipments)
            {
                ShowCaption = false;
                cuegroup(WarehouseShipmentCues)
                {
                    Caption = 'Warehouse Shipments';
                    field("Warehouse Shipments to pick"; Rec."Warehouse Shipments to pick")
                    {
                        DrillDownPageId = "Warehouse Shipment List";
                        Caption = 'To Pick';
                        ToolTip = 'Specifies the Warehouse Shipments for In-house Collection to be picked.';
                    }
                    field("Posted WS to collect"; Rec."Posted WS to collect")
                    {
                        DrillDownPageId = "Posted Whse. Shipment List";
                        Caption = 'Posted - to Collect';
                        ToolTip = 'Specifies the Posted Warehouse Shipments to be collected in-house.';
                    }
                }

                cuegroup(ScanActions)
                {
                    Caption = 'Actions';
                    actions
                    {
                        action(Collect)
                        {
                            Caption = 'Collect';
                            Image = TilePeople;
                            ToolTip = 'Open a new package scan document to process an in-house collection.';

                            trigger OnAction()
                            var
                                BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                                BETFNPackageScanType: Enum "BET FN Package Scan Type";
                            begin
                                BETFNPackageScanMgt.OpenNewScanPage(BETFNPackageScanType::"In-house Collect");
                            end;
                        }
                        action(Return)
                        {
                            Caption = 'Return';
                            Image = TileBrickNew;
                            ToolTip = 'Create a sales return order for store returns.';
                            RunObject = page "BET FN Store S. Return Order";
                            RunPageMode = Create;
                        }
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        GetFilterValues();
    end;

    /// <summary>
    /// GetFilterValues.
    /// </summary>
    procedure GetFilterValues()
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        BETFNWMSMgtFunctions: Codeunit "BET FN WMS Mgt Functions";
        LocationFilter: Text;
    begin
        LocationFilter := BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), false);
        if LocationFilter = '' then
            LocationFilter := BETFNWMSMgtFunctions.GetLocationFilterFromWhseEmployee_FN(CopyStr(UserId(), 1, 50));

        Rec.SetFilter("Location Filter", LocationFilter);
    end;
}
