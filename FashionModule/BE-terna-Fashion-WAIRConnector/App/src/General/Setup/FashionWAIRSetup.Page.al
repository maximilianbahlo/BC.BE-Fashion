namespace BeTerna.Fashion.WAIRConnector;

using System.Security.AccessControl;
using Wair.Connector.Logging;

page 5241083 "Fashion-WAIR Setup"
{
    PageType = Card;
    Extensible = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Fashion-WAIR Setup";
    Caption = 'Fashion-WAIR Connector Setup';
    Permissions =
        tabledata "Fashion-WAIR Setup" = rimd;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    Caption = 'Last Modified At';
                    Editable = false;
                    ToolTip = 'Specifies the date and time when the record was last modified.', Comment = '';
                }
                field(SystemModifiedBy; GetUserNameFromSecurityId(Rec.SystemModifiedBy))
                {
                    Caption = 'Last Modified By';
                    Editable = false;
                    ToolTip = 'Specifies the user who last modified the record.', Comment = '';
                }
            }
            group(Implementations)
            {
                Caption = 'Implementations';

                group(Export)
                {
                    Caption = 'Export Implementations';

                    field("Master Export Implementation"; Rec."Master Export Implementation")
                    {

                    }
                    field("Historic Export Implementation"; Rec."Historic Export Implementation")
                    {

                    }
                    field("Op. Export Implementation"; Rec."Op. Export Implementation")
                    {

                    }
                }
                group(Import)
                {
                    Caption = 'Import Implementations';

                    field("Stock Target Import Impl."; Rec."Stock Target Import Impl.")
                    {

                    }
                    field("Repl. Status Update Impl."; Rec."Repl. Status Update Impl.")
                    {

                    }
                    field("Transfer Import Impl."; Rec."Transfer Import Impl.")
                    {

                    }
                }
            }
            group(StockMutationExport)
            {
                Caption = 'Stock Mutation Export';

                field("Last ILE No. Stock Mutations"; Rec."Last ILE No. Stock Mutations")
                {
                    Editable = AdminMode;
                }
                field("Chunk Size Stock Mutations"; Rec."Chunk Size Stock Mutations")
                {

                }
            }
            group(SalesExport)
            {
                Caption = 'Sales Export';

                field("Send Sales Retail (ILE)"; Rec."Send Sales Retail (ILE)")
                {

                }
                field("Send Sales Retail (SLSRPT)"; Rec."Send Sales Retail (SLSRPT)")
                {

                }
                field("Last ILE No. Historic Sales"; Rec."Last ILE No. Historic Sales")
                {
                    Editable = AdminMode;
                }
                field("Last SlsRpt Stat Historic Sls"; Rec."Last SlsRpt Stat Historic Sls")
                {
                    Editable = AdminMode;
                }
                field("Chunk Size Sales"; Rec."Chunk Size Sales")
                {

                }
            }

            group(WRImport)
            {
                Caption = 'WAIR Import';

                field("WR Stock Target Processing"; Rec."WR Stock Target Processing")
                {
                }
                field("WR Repl. Status Processing"; Rec."WR Repl. Status Processing")
                {
                }
                field("Last Retrieval Repl. Status"; Rec."Last Retrieval Repl. Status")
                {
                    Editable = AdminMode;
                }
                field("WR Transfer Processing"; Rec."WR Transfer Processing")
                {
                }
            }

            group(Numbering)
            {
                Caption = 'Numbering';

                field("WR Stock Target Nos."; Rec."WR Stock Target Nos.")
                {

                }
                field("WR Repl. Status Nos."; Rec."WR Repl. Status Nos.")
                {

                }
                field("WR Transfer Nos."; Rec."WR Transfer Nos.")
                {

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(MasterData)
            {
                Caption = 'Master Data';
                Image = Item;

                action(ExportBrands)
                {
                    Caption = 'Export Brands';
                    ToolTip = 'Export brand master data to WAIR.';
                    Image = NewBranch;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Brands?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);

                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportBrands(FullLoad);
                    end;
                }

                action(ExportMerchandiseCategories)
                {
                    Caption = 'Export Merchandise Categories';
                    ToolTip = 'Export merchandise category master data to WAIR.';
                    Image = ItemTrackingLedger;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Merchandise Categories?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportMerchandiseCategories(FullLoad);
                    end;
                }

                action(ExportCollections)
                {
                    Caption = 'Export Collections';
                    ToolTip = 'Export collection master data to WAIR.';
                    Image = ExplodeBOM;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Collections?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportCollections(FullLoad);
                    end;
                }

                action(ExportColors)
                {
                    Caption = 'Export Colors';
                    ToolTip = 'Export color master data to WAIR.';
                    Image = Category;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Colors?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportColors(FullLoad);
                    end;
                }

                action(ExportUOM)
                {
                    Caption = 'Export Units of Measure';
                    ToolTip = 'Export unit of measure master data to WAIR.';
                    Image = UnitOfMeasure;
                    Visible = false;
                    ApplicationArea = All;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal - Deprecated in WAIR (will be removed in [31.1])';
                    ObsoleteTag = '29.1';

                    trigger OnAction()
                    begin
                        Message(ObsoletLblTok);
                    end;
                }

                action(ExportMaterials)
                {
                    Caption = 'Export Materials';
                    ToolTip = 'Export material master data to WAIR.';
                    Image = Allocate;
                    ApplicationArea = All;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal - Deprecated in WAIR (will be removed in [31.1])';
                    ObsoleteTag = '29.1';

                    trigger OnAction()
                    begin
                        Message(ObsoletLblTok);
                    end;
                }

                action(ExportSeasons)
                {
                    Caption = 'Export Seasons';
                    ToolTip = 'Export season master data to WAIR.';
                    Image = ExportMessage;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Seasons?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportSeasons(FullLoad);
                    end;
                }

                action(ExportSizes)
                {
                    Caption = 'Export Sizes';
                    ToolTip = 'Export size master data to WAIR.';
                    Image = Export1099;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Sizes?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportSizes(FullLoad);
                    end;
                }

                action(ExportThemes)
                {
                    Caption = 'Export Themes';
                    Image = ImplementPriceChange;
                    ApplicationArea = All;
                    ToolTip = 'Export theme master data to WAIR.';

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Themes?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportThemes(FullLoad);
                    end;
                }

                action(ExportItems)
                {
                    Caption = 'Export Items';
                    ToolTip = 'Export item master data to WAIR.';
                    Image = ItemTracking;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Items?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportItems(FullLoad);
                    end;
                }

                action(ExportItemImages)
                {
                    Caption = 'Export Item Images';
                    ToolTip = 'Export item images to WAIR.';
                    Image = Picture;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for images?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportImages(FullLoad, true);
                        ExportMasterData.ExportImages(FullLoad, false);
                    end;
                }

                action(ExportLocations)
                {
                    Caption = 'Export Locations';
                    ToolTip = 'Export location master data to WAIR.';
                    Image = ItemAvailbyLoc;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Locations?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportLocations(FullLoad);
                    end;
                }

                action(ExportStockTargets)
                {
                    Caption = 'Export Stock Targets';
                    ToolTip = 'Export stock target master data to WAIR.';
                    Image = InventoryCalculation;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportMasterData: Interface "IExport Master Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Stock Targets?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportMasterDataFactory(ExportMasterData);
                        ExportMasterData.ExportStockTargets(FullLoad);
                    end;
                }
            }
            group(HistoricData)
            {
                Caption = 'Historic Data';
                Image = History;

                group(Sales)
                {
                    Caption = 'Sales';

                    action(ExportHistoricSales)
                    {
                        Caption = 'Export Historic Sales (Item Ledger Entries)';
                        ToolTip = 'Export historic sales data to WAIR based on Item Ledger Entries.';
                        Image = Sales;
                        ApplicationArea = All;

                        trigger OnAction()
                        var
                            ExportMgt: Codeunit "Export Mgt.";
                            ExportHistoricDataHandler: Interface "IExport Historic Data Handler";
                            SplitTransmission: Boolean;
                            ConfirmSplitTransmissionLbl: Label 'Do you want to split the transmission of sales into smaller batches?';
                        begin
                            SplitTransmission := Confirm(ConfirmSplitTransmissionLbl, false);
                            ExportMgt.ExportHistoricDataFactory(ExportHistoricDataHandler);
                            ExportHistoricDataHandler.ExportSalesILE(SplitTransmission);
                        end;
                    }

                    action(ExportHistoricSalesSLSRPT)
                    {
                        Caption = 'Export Historic Sales (SLSRPT)';
                        ToolTip = 'Export historic sales data to WAIR based on SLSRPT.';
                        Image = Sales;
                        ApplicationArea = All;

                        trigger OnAction()
                        var
                            ExportMgt: Codeunit "Export Mgt.";
                            ExportHistoricDataHandler: Interface "IExport Historic Data Handler";
                            SplitTransmission: Boolean;
                            ConfirmSplitTransmissionLbl: Label 'Do you want to split the transmission of sales into smaller batches?';
                        begin
                            SplitTransmission := Confirm(ConfirmSplitTransmissionLbl, false);
                            ExportMgt.ExportHistoricDataFactory(ExportHistoricDataHandler);
                            ExportHistoricDataHandler.ExportSalesSLSRPT(SplitTransmission);
                        end;
                    }
                }

                group(StockMutations)
                {
                    Caption = 'Stock Mutations';

                    action(ExportStockMutations)
                    {
                        Caption = 'Export Stock Mutations';
                        ToolTip = 'Export historic stock mutations to WAIR.';
                        Image = Export;
                        ApplicationArea = All;

                        trigger OnAction()
                        var
                            ExportMgt: Codeunit "Export Mgt.";
                            ExportHistoricData: Interface "IExport Historic Data Handler";
                            SplitTransmission: Boolean;
                            ConfirmSplitTransmissionLbl: Label 'Do you want to split the transmission of stock mutations into smaller batches?';
                        begin
                            SplitTransmission := Confirm(ConfirmSplitTransmissionLbl, false);
                            ExportMgt.ExportHistoricDataFactory(ExportHistoricData);
                            ExportHistoricData.ExportStockMutations(SplitTransmission);
                        end;
                    }

                    action(DeleteStockMutations)
                    {
                        Caption = 'Delete Stock Mutations';
                        ToolTip = 'Delete historic stock mutations that have been exported to WAIR. Use this action with caution, as it will permanently delete data.';
                        Image = Delete;
                        ApplicationArea = All;

                        trigger OnAction()
                        var
                            ExportMgt: Codeunit "Export Mgt.";
                            ExportHistoricData: Interface "IExport Historic Data Handler";
                            ConfirmDeleteLbl: Label 'Are you sure you want to delete the historic stock mutations that have been exported to WAIR? This action cannot be undone.';
                        begin
                            if Confirm(ConfirmDeleteLbl, false) then begin
                                ExportMgt.ExportHistoricDataFactory(ExportHistoricData);
                                ExportHistoricData.DeleteStockMutations();
                            end;
                        end;
                    }
                }
            }
            group(OperationalData)
            {
                Caption = 'Operational Data';
                Image = Documents;

                action(ExportTransfers)
                {
                    Caption = 'Export Transfers';
                    ToolTip = 'Export transfer order data to WAIR.';
                    Image = TransferOrder;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportOperationalData: Interface "IExport Operational Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Transfers?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportOperationalDataFactory(ExportOperationalData);
                        ExportOperationalData.ExportTransfers(FullLoad);
                    end;
                }

                action(ExportPurchases)
                {
                    Caption = 'Export Purchases';
                    ToolTip = 'Export purchase order data to WAIR.';
                    Image = Purchase;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportOperationalData: Interface "IExport Operational Data Handler";
                        FullLoad: Boolean;
                        FullLoadLbl: Label 'Do you want to run Full load for Purchases?';
                    begin
                        FullLoad := Confirm(FullLoadLbl, false);
                        ExportMgt.ExportOperationalDataFactory(ExportOperationalData);
                        ExportOperationalData.ExportPurchase(FullLoad);
                    end;
                }

                action(ExportStocks)
                {
                    Caption = 'Export Stocks';
                    ToolTip = 'Export current stock data to WAIR.';
                    Image = UntrackedQuantity;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        ExportMgt: Codeunit "Export Mgt.";
                        ExportOperationalData: Interface "IExport Operational Data Handler";
                    begin
                        ExportMgt.ExportOperationalDataFactory(ExportOperationalData);
                        ExportOperationalData.ExportStocks();
                    end;
                }
            }
            group(Administration)
            {
                Caption = 'Administration';
                Image = Administration;

                action(ResetMasterDataExportStatus)
                {
                    AccessByPermission = tabledata "Fashion-WAIR Setup" = M;
                    Caption = 'Reset Master Data Sync Status';
                    ToolTip = 'Reset synchronization status for master data. This will allow you to re-export master data to WAIR. Use this action with caution, as it may lead to duplicate data in WAIR if used improperly.';
                    Image = ReOpen;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        WAIRMgt: Codeunit "WAIR Management";
                    begin
                        WAIRMgt.ResetMasterDataExportStatus(true);
                    end;
                }

                action(ActivateAdminMode)
                {
                    AccessByPermission = tabledata "Fashion-WAIR Setup" = M;
                    Caption = 'Activate Admin Mode';
                    ToolTip = 'Activate admin mode for WAIR Connector. This will allow the edit-functionality for status fields in setup.';
                    Image = EnableBreakpoint;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        if not AdminMode then
                            AdminMode := true;
                    end;
                }

                action(DeactivateAdminMode)
                {
                    AccessByPermission = tabledata "Fashion-WAIR Setup" = M;
                    Caption = 'Deactivate Admin Mode';
                    ToolTip = 'Deactivate admin mode for WAIR Connector. This will end edit-functionality for status fields in setup and prevent accidental changes to these fields.';
                    Image = DisableBreakpoint;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        if AdminMode then
                            AdminMode := false;
                    end;
                }
            }
        }
        area(Navigation)
        {
            action(FashionWAIRLogs)
            {
                Caption = 'WAIR Event Logs';
                ToolTip = 'View logs of WAIR data export events.';
                RunObject = page "WAIR Event Logs";
                Image = Entries;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
            }
            action(WAIRLogs)
            {
                Caption = 'WAIR Error Logs';
                ToolTip = 'View logs of WAIR communication errors.';
                RunObject = page "Wair Log Entries WRG";
                Image = Error;
                ApplicationArea = All;
            }
        }
    }

    var
        ObsoletLblTok: Label 'Obsolete', Locked = true;
        AdminMode: Boolean;

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert(true);
        end;

        Clear(AdminMode);
    end;

    local procedure GetUserNameFromSecurityId(UserSecurityId: Guid): Code[50]
    var
        User: Record User;
    begin
        User.SetLoadFields("User Name", "User Security ID");
        if User.Get(UserSecurityId) then
            exit(User."User Name");

        exit('');
    end;
}