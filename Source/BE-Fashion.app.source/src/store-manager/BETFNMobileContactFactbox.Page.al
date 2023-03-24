page 5594150 "BET FN Contact FactBox"
{
    Caption = 'Contact Statistics';
    PageType = CardPart;
    SourceTable = Contact;

    layout
    {
        area(content)
        {
            group(SalesHistory1Year)
            {
                Caption = 'Sales History 1 Year';
                field(NoOfBuys1Y2; NoOfBuys1Y)
                {
                    Caption = 'No. of Buys';
                    ToolTip = 'Specifies how many purchases the contact made in the last year.';
                    ApplicationArea = All;
                    Visible = false;
                    enabled = false;

                    trigger OnDrillDown()
                    begin
                        // to be implemented in BE-POS
                        // ShowValues(Database::"POS Receipt", true);
                    end;
                }
                field(SaleQty1Y2; SaleQty1Y)
                {
                    ApplicationArea = RelationshipMgmt;
                    Caption = 'Sales Qty.';
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies how many items the contact has purchased in the last year.';

                    trigger OnDrillDown()
                    begin
                        ShowValues(Database::"Item Ledger Entry", true);
                    end;
                }
                field(SaleAmount1Y2; SaleAmount1Y)
                {
                    ApplicationArea = RelationshipMgmt;
                    Caption = 'Sales Amount';
                    ToolTip = 'Specifies the amount that the customer has spent in the last year.';

                    trigger OnDrillDown()
                    begin
                        ShowValues(Database::"Item Ledger Entry", true);
                    end;
                }
            }
            group(TotalSalesHistory)
            {
                Caption = 'Total Sales History';
                field(NoOfBuys2; NoOfBuys)
                {
                    Caption = 'No. of Buys';
                    ToolTip = 'Specifies how many purchases the contact made.';
                    ApplicationArea = All;
                    Visible = false;
                    enabled = false;

                    trigger OnDrillDown()
                    begin
                        // to be implemented in BE-POS
                        // ShowValues(Database::"POS Receipt", false);
                    end;
                }
                field(SaleQty2; SaleQty)
                {
                    ApplicationArea = RelationshipMgmt;
                    Caption = 'Sales Qty.';
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies how many items the contact has purchased in the last year.';

                    trigger OnDrillDown()
                    begin
                        ShowValues(Database::"Item Ledger Entry", false);
                    end;
                }
                field(SaleAmount2; SaleAmount)
                {
                    ApplicationArea = RelationshipMgmt;
                    Caption = 'Sales Amount';
                    ToolTip = 'Specifies the amount that the customer has spent.';

                    trigger OnDrillDown()
                    begin
                        ShowValues(Database::"Item Ledger Entry", false);
                    end;
                }
            }
            group(Opportunities)
            {
                Caption = 'Opportunities';
                field(ItemsPerReceipt2; ItemsPerReceipt)
                {
                    Caption = 'Items per receipt';
                    DecimalPlaces = 0 : 1;
                    ToolTip = 'Specifies the average items per receipt.';
                    ApplicationArea = All;
                    visible = false;
                    enabled = false;
                    // to be implemented in BE-POS
                }
                field(AmoutPerReceipt2; AmoutPerReceipt)
                {
                    Caption = 'Amout per receipt';
                    DecimalPlaces = 0 : 0;
                    ToolTip = 'Specifies the average amout per receipt.';
                    ApplicationArea = All;
                    visible = false;
                    enabled = false;
                    // to be implemented in BE-POS
                }
                field(OpenVoucher2; OpenVoucher)
                {
                    Caption = 'Open Vouchers';
                    ToolTip = 'Specifies the number of open vouchers.';
                    ApplicationArea = All;
                    visible = false;
                    enabled = false;
                    // to be implemented in BE-Voucher/BE-POS
                }
                field(NoOfIItem2; NoOfIItem)
                {
                    ApplicationArea = RelationshipMgmt;
                    Caption = 'Purchased items';
                    ToolTip = 'Specifies the number of items purchased.';

                    trigger OnDrillDown()
                    begin
                        ShowValues(Database::Item, false);
                    end;
                }
                field(NoOfSizeRun2; NoOfSizeRun)
                {
                    ApplicationArea = RelationshipMgmt;
                    Caption = 'Purchases sizes';
                    ToolTip = 'Specifies the sizes purchased.';

                    trigger OnDrillDown()
                    begin
                        ShowValues(Database::"BET FN Sizes Assigned", false);
                    end;
                }
                field(NoOfItemCat2; NoOfItemCat)
                {
                    ApplicationArea = RelationshipMgmt;
                    Caption = 'Purchases item categories';
                    ToolTip = 'Specifies the item categories purchased.';

                    trigger OnDrillDown()
                    begin
                        ShowValues(Database::"Item Category", false);
                    end;
                }
                field(NoOfChannels2; NoOfChannels)
                {
                    Caption = 'No. of sales channels';
                    ToolTip = 'Specifies the no. of sales channels.';
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        ShowValues(Database::Location, false);
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        BETFNMobStoremanagerSetup.Get();
    end;

    trigger OnAfterGetRecord()
    begin
        CalcValues;
    end;

    var
        BETFNContactStatisticView: Record "BET FN Contact Statistic View" temporary;
        BETFNContactStatisticView1Y: Record "BET FN Contact Statistic View" temporary;
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
        AmoutPerReceipt: Decimal;
        ItemsPerReceipt: Decimal;
        OpenVoucher: Decimal;
        SaleAmount: Decimal;
        SaleAmount1Y: Decimal;
        SaleQty: Decimal;
        SaleQty1Y: Decimal;
        NoOfBuys: Integer;
        NoOfBuys1Y: Integer;
        NoOfChannels: Integer;
        NoOfChannels1Y: Integer;
        NoOfIItem: Integer;
        NoOfIItem1Y: Integer;
        NoOfItemCat: Integer;
        NoOfItemCat1Y: Integer;
        NoOfSizeRun: Integer;
        NoOfSizeRun1Y: Integer;

    local procedure CalcValues()
    var
        SourceNo: Code[20];
    begin
        SourceNo := GetSourceNo();

        BETFNMobileStoremanagerMgt.GetContactSalesValues(BETFNMobStoremanagerSetup."Contact Statistic Source Type", SourceNo, SaleQty, SaleAmount, 0D, 0D);
        BETFNMobileStoremanagerMgt.GetContactSalesValues(BETFNMobStoremanagerSetup."Contact Statistic Source Type", SourceNo, SaleQty1Y, SaleAmount1Y, CalcDate('<-1Y>', Today), Today);

        BETFNMobileStoremanagerMgt.GetContactStatistic(BETFNMobStoremanagerSetup."Contact Statistic Source Type", SourceNo, BETFNContactStatisticView, 0D, 0D);
        // NoOfBuys := BETFNMobileStoremanagerMgt.GetNoOfStoreStatisticEntries(BETFNContactStatisticView, Database::"POS Receipt");
        NoOfSizeRun := BETFNMobileStoremanagerMgt.GetNoOfStoreStatisticEntries(BETFNContactStatisticView, Database::"BET FN Sizes Assigned");
        NoOfItemCat := BETFNMobileStoremanagerMgt.GetNoOfStoreStatisticEntries(BETFNContactStatisticView, Database::"Item Category");
        NoOfIItem := BETFNMobileStoremanagerMgt.GetNoOfStoreStatisticEntries(BETFNContactStatisticView, Database::Item);
        NoOfChannels := BETFNMobileStoremanagerMgt.GetNoOfStoreStatisticEntries(BETFNContactStatisticView, Database::Location);

        BETFNMobileStoremanagerMgt.GetContactStatistic(BETFNMobStoremanagerSetup."Contact Statistic Source Type", SourceNo, BETFNContactStatisticView1Y, CalcDate('<-1Y>', Today), Today);
        // NoOfBuys1Y := BEStoreManagement_GC.GetNoOfStoreStatisticEntries(BETFNContactStatisticView1Y, Database::"POS Receipt");
        NoOfSizeRun1Y := BETFNMobileStoremanagerMgt.GetNoOfStoreStatisticEntries(BETFNContactStatisticView1Y, Database::"BET FN Sizes Assigned");
        NoOfItemCat1Y := BETFNMobileStoremanagerMgt.GetNoOfStoreStatisticEntries(BETFNContactStatisticView1Y, Database::"Item Category");
        NoOfIItem1Y := BETFNMobileStoremanagerMgt.GetNoOfStoreStatisticEntries(BETFNContactStatisticView1Y, Database::Item);
        NoOfChannels1Y := BETFNMobileStoremanagerMgt.GetNoOfStoreStatisticEntries(BETFNContactStatisticView1Y, Database::Location);

        if NoOfBuys <> 0 then begin
            ItemsPerReceipt := SaleQty / NoOfBuys;
            AmoutPerReceipt := SaleAmount / NoOfBuys;
        end else begin
            ItemsPerReceipt := 0;
            AmoutPerReceipt := 0;
        end;
    end;

    local procedure GetSourceNo(): Code[20]
    var
        Customer: Record Customer;
        Vendor: Record Vendor;
    begin
        case BETFNMobStoremanagerSetup."Contact Statistic Source Type" of
            BETFNMobStoremanagerSetup."Contact Statistic Source Type"::Contact:
                begin
                    exit(Rec."No.");
                end;
            BETFNMobStoremanagerSetup."Contact Statistic Source Type"::Customer:
                begin
                    Customer.Reset();
                    Customer.SetRange("Primary Contact No.", Rec."No.");
                    if Customer.FindFirst() then
                        exit(Customer."No.");
                    exit('');
                end;
        end;
    end;

    local procedure ShowValues(SourceTable: Integer; Is1Y: Boolean)
    begin
        if Is1Y then begin
            BETFNContactStatisticView1Y.Reset;
            BETFNMobileStoremanagerMgt.ShowStoreStatisticEntries(BETFNContactStatisticView1Y, SourceTable, Rec."No.");
        end else begin
            BETFNContactStatisticView.Reset;
            BETFNMobileStoremanagerMgt.ShowStoreStatisticEntries(BETFNContactStatisticView, SourceTable, Rec."No.");
        end;
    end;
}

