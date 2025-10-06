/// <summary>
/// [store-manager]
/// Modules:
/// </summary>
page 5407560 "BET FN Mobile Storemngr Act2"
{
    Caption = 'Actions';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "BET FN Store Mgt Cue";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Mob Storemanager Setup" = r,
                      tabledata "Transfer Header" = rmi;

    layout
    {
        area(Content)
        {
            cuegroup(Item)
            {
                Caption = 'Item';
                Visible = ItemActionsVisible;

                actions
                {
                    action("Item Information")
                    {
                        Caption = 'Item Information';
                        ToolTip = 'Let''s you scan a barcode and shows you available information for that item variant.';
                        Image = TileInfo;
                        RunObject = page "BET FN Mobile Item Inf Scn";
                    }
                    action("Item Search")
                    {
                        Caption = 'Item Search';
                        ToolTip = 'Open the item search';
                        Image = TileInfo;
                        RunObject = page "BET FN Item Search Mobile";
                    }
                }
            }
            cuegroup(Documents)
            {
                Caption = 'Documents';
                Visible = DocumentActionsVisible;

                actions
                {
                    action("Create New Transfer Order")
                    {
                        Caption = 'New Transfer Order';
                        ToolTip = 'Creates a new transfer order in order to perform a manual transfer.';
                        Image = TileNew;

                        trigger OnAction()
                        var
                            TransferHeader: Record "Transfer Header";
                            BETFNMobileTransferOrder: Page "BET FN Mobile Transfer Order";
                        begin
                            //Open Page with current location as Transfer-From Code
                            TransferHeader.Init();
                            TransferHeader."No." := '';
                            TransferHeader.Insert(true);

                            TransferHeader.Validate("Transfer-from Code", LocationFilter);
                            TransferHeader.Modify();

                            BETFNMobileTransferOrder.SetTableView(TransferHeader);
                            BETFNMobileTransferOrder.SetRecord(TransferHeader);
                            BETFNMobileTransferOrder.Run();
                        end;
                    }
                    action("New Item Request")
                    {
                        Caption = 'New Item Request';
                        ToolTip = 'Create a new item request.';
                        RunObject = page "BET FN Item Request";
                        RunPageMode = Create;
                        Image = TileNew;
                    }
                    action("Create New Print Job")
                    {
                        Caption = 'New Label Print Job';
                        ToolTip = 'Create a new label print job that let''s you print price labels.';
                        Image = TileNew;

                        trigger OnAction()
                        var
                            BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
                        begin
                            BETFNMobileStoremanagerMgt.CreateLabelPrintJob(Database::"BET FN Store Mgt Cue", 0, '');
                        end;
                    }
                    action("Replenishment Document")
                    {
                        Caption = 'New Replenishment Document';
                        ToolTip = 'Create a new Replenishment Document';
                        Image = TileNew;
                        RunObject = page "BET FN Replenishment";
                        RunPageMode = Create;
                    }
                    action("Document Search")
                    {
                        Caption = 'Document Search';
                        ToolTip = 'Opens the document search.';
                        Image = TileInfo;
                        RunObject = page "BET FN Document Search Fashion";
                    }
                    action("Posted Documents")
                    {
                        Caption = 'Posted Documents';
                        ToolTip = 'Opens Posted Docuemnts Cues.';
                        Image = TileInfo;
                        RunObject = page "BET FN Posted Documents Activs";
                        RunPageMode = View;
                    }
                }
            }
            cuegroup(Contact)
            {
                Caption = 'Contacts';
                Visible = ContactActionsVisible;

                actions
                {
                    action("Customer Search")
                    {
                        Caption = 'Customer Search';
                        ToolTip = 'Search a customer.';
                        Image = TileInfo;
                        RunObject = page "BET FN Customer Search";
                    }
                    action("Contact List")
                    {
                        Caption = 'Contacts';
                        ToolTip = 'Shows the contact list.';
                        Image = TilePeople;
                        RunObject = page "BET FN Mobile Contact List";
                        RunPageMode = View;
                    }
                    action("Create Contact")
                    {
                        Caption = 'New Contact';
                        ToolTip = 'Creates a new contact.';
                        Image = TileNew;
                        RunObject = page "BET FN Mobile Contact Creation";
                        RunPageMode = Create;
                    }
                    action("Mobile Storemanager Setup")
                    {
                        Caption = 'Setup';
                        ToolTip = 'Opens the mobile storemanager setup.';
                        Image = TileSettings;
                        RunObject = page "BET FN Mob Storemanager Setup";
                        RunPageMode = View;
                        Visible = SetupVisible;
                    }
                }
            }
            cuegroup("Multi-Channel")
            {
                Caption = 'Multi-Channel';
                Visible = MultiChannelActionsVisible;

                actions
                {
                    action("Store Delivery Package Receipt")
                    {
                        Caption = 'Store Delivery - Package Receipt';
                        Image = TileNew;
                        ToolTip = 'Open a new package scan document to receive arriving packages for the multi-channel process "delivery to store".';

                        trigger OnAction()
                        var
                            BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                            BETFNPackageScanType: Enum "BET FN Package Scan Type";
                        begin
                            BETFNPackageScanMgt.OpenNewScanPage(BETFNPackageScanType::Receive);
                        end;
                    }
                    action("Store Delivery Package Claim")
                    {
                        Caption = 'Store Delivery - Package Claim';
                        Image = TilePeople;
                        ToolTip = 'Open a new package scan document to process a package claim for the multi-channel process "delivery to store".';

                        trigger OnAction()
                        var
                            BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                            BETFNPackageScanType: Enum "BET FN Package Scan Type";
                        begin
                            BETFNPackageScanMgt.OpenNewScanPage(BETFNPackageScanType::Claim);
                        end;
                    }
                    action("Click Collect Collect")
                    {
                        Caption = 'Click & Collect - Collect';
                        Image = TilePeople;
                        ToolTip = 'Open a new package scan document to process an in-house collection for the multi-channel process "click and collect".';

                        trigger OnAction()
                        var
                            BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                            BETFNPackageScanType: Enum "BET FN Package Scan Type";
                        begin
                            BETFNPackageScanMgt.OpenNewScanPage(BETFNPackageScanType::"In-house Collect");
                        end;
                    }
                    action("Multi-Channel Return")
                    {
                        Caption = 'Multi-Channel - Return';
                        Image = TileCurrency;
                        ToolTip = 'Create a sales return order to process store returns of multi-channel orders.';
                        RunObject = page "BET FN Store S. Return Order";
                        RunPageMode = Create;
                    }
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        BETFNMobStoremanagerSetup.Get();
        GetFilterValues();
    end;

    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        ContactActionsVisible: Boolean;
        DocumentActionsVisible: Boolean;
        ItemActionsVisible: Boolean;
        MultiChannelActionsVisible: Boolean;
        SetupVisible: Boolean;
        LocationFilter: Text;

    procedure GetFilterValues()
    var
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
    begin
        LocationFilter := BETFNMobileStoremanagerMgt.GetStore(false);

        SetupVisible := BETFNMobStoremanagerSetup."Show Setup";
        ContactActionsVisible := BETFNMobStoremanagerSetup."Show Contact Actions";
        DocumentActionsVisible := BETFNMobStoremanagerSetup."Show Document Actions";
        ItemActionsVisible := BETFNMobStoremanagerSetup."Show Item Actions";
        MultiChannelActionsVisible := BETFNMobStoremanagerSetup."Show Multi-Channel Actions";
    end;
}