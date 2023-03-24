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

    layout
    {
        area(content)
        {
            cuegroup("Item")
            {
                Caption = 'Item';
                actions
                {
                    action("Item Information")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Information';
                        ToolTip = 'Let''s you scan a barcode and shows you available information for that item variant.';
                        Image = TileInfo;
                        RunObject = Page "BET FN Mobile Item Inf Scn";
                    }
                    action("Item Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Search';
                        ToolTip = 'Open the item search';
                        Image = TileInfo;
                        RunObject = Page "BET FN Item Search Mobile";
                    }
                }
            }
            cuegroup("Documents")
            {
                Caption = 'Documents';
                actions
                {
                    action("Create New Transfer Order")
                    {
                        ApplicationArea = All;
                        Caption = 'New Transfer Order';
                        ToolTip = 'Creates a new transfer order in order to perform a manual transfer.';
                        Image = TileNew;
                        RunObject = Page "BET FN Mobile Transfer Order";
                        RunPageMode = Create;
                    }
                    action("Create New Print Job")
                    {
                        ApplicationArea = All;
                        Caption = 'New Label Print Job';
                        ToolTip = 'Create a new label print job that let''s you print price labels.';
                        Image = TileNew;

                        trigger OnAction()
                        var
                            BETFNFashionSetup: Record "BET FN Fashion Setup";
                            BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
                            Location: Record Location;
                            UserSetup: Record "User Setup";
                            BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                            BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
                            BETFNLabelPrintJob: Page "BET FN Label Print Job";
                            SalesCode: Code[20];
                        begin
                            if LocationFilter <> '' then
                                if Location.Get(LocationFilter) then
                                    SalesCode := Location."BET FN Location Price Group";

                            if SalesCode = '' then begin
                                BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
                                SalesCode := BETFNFashionSetup."Retail Price Group";
                            end;

                            UserSetup.Get(UserId);

                            BETFNLabelPrintJobMgt.CreateLabelPrintJobHeader(BETFNLabelPrintJobHeader, 0, 0, '', BETFNMobStoremanagerSetup."Default Label Type", UserSetup."BET FN Default Printer Name", Location.Code, '',
              BETFNLabelPrintJobHeader."Sales Type"::"Customer Price Group", SalesCode, WorkDate());

                            BETFNLabelPrintJob.SetTableView(BETFNLabelPrintJobHeader);
                            BETFNLabelPrintJob.SetRecord(BETFNLabelPrintJobHeader);
                            BETFNLabelPrintJob.Run();
                        end;
                    }
                }
            }
            cuegroup("Contact")
            {
                Caption = 'Contacts';
                actions
                {
                    action("Customer Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Customer Search';
                        ToolTip = 'Search a customer.';
                        Visible = false;
                        Image = TileInfo;
                        RunObject = Page "BET FN Customer Search";
                    }
                    action("Contact List")
                    {
                        ApplicationArea = All;
                        Caption = 'Contacts';
                        ToolTip = 'Shows the contact list.';
                        Image = TilePeople;
                        RunObject = Page "BET FN Mobile Contact List";
                        RunPageMode = View;
                    }
                    action("Create Contact")
                    {
                        ApplicationArea = All;
                        Caption = 'New Contact';
                        ToolTip = 'Creates a new contact.';
                        Image = TileNew;
                        RunObject = Page "BET FN Mobile Contact Creation";
                        RunPageMode = Create;
                    }
                    action("Mobile Storemanager Setup")
                    {
                        ApplicationArea = All;
                        Caption = 'Setup';
                        ToolTip = 'Opens the mobile storemanager setup.';
                        Image = TileSettings;
                        RunObject = Page "BET FN Mob Storemanager Setup";
                        RunPageMode = View;
                        Visible = SetupVisible;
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
        SetupVisible: Boolean;
        CentralLocationFilter: Text;
        LocationFilter: Text;

    procedure GetFilterValues()
    var
        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
    begin
        LocationFilter := BETFNPackageScanMgt.GetDefaultLocation(UserId(), false);

        SetupVisible := BETFNMobStoremanagerSetup."Show Setup";
    end;
}