namespace BeTerna.Fashion.WAIRConnector;
using Microsoft.Foundation.NoSeries;
table 5241082 "Fashion-WAIR Setup"
{
    Access = Public;
    Extensible = true;
    Caption = 'Fashion-WAIR Connector Setup';
    DataPerCompany = true;
    DataClassification = CustomerContent;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Key"; Code[10])
        {
            Caption = 'Key';
            ToolTip = 'Specifies the key field for the WAIR Setup record.';
            NotBlank = false;
        }
        field(2; "Last ILE No. Historic Sales"; Integer)
        {
            Caption = 'Last ILE No. Historic Sales';
            ToolTip = 'Specifies the last Item Ledger Entry (ILE) number for which the historic sales were exported. This is used to determine the next set of sales to export.';
        }
        field(3; "Last SlsRpt Stat Historic Sls"; Integer)
        {
            Caption = 'Last SlsRpt Stat Historic Sales';
            ToolTip = 'Specifies the last sales report status for which the historic sales were exported. This is used to determine the next set of sales to export.';
        }
        field(4; "Last ILE No. Stock Mutations"; Integer)
        {
            Caption = 'Last ILE No. Stock Mutations';
            ToolTip = 'Specifies the last ILE number for which the stock mutations were exported. This is used to determine the next set of stock mutations to export.';
        }
        field(5; "Master Export Implementation"; Enum "Export Master Data Type Hndl")
        {
            Caption = 'Master Data Export Implementation';
            ToolTip = 'Specifies the implementation type for exporting master data to the WAIR system. This determines how master data such as items, customers, and vendors are exported.';
        }
        field(6; "Historic Export Implementation"; Enum "Export Historic Data Type Hndl")
        {
            Caption = 'Historic Data Export Implementation';
            ToolTip = 'Specifies the implementation type for exporting historic data to the WAIR system. This determines how historic data such as past sales and stock mutations are exported.';
        }
        field(7; "Op. Export Implementation"; Enum "Export Operat. Data Type Hndl")
        {
            Caption = 'Operational Data Export Implementation';
            ToolTip = 'Specifies the implementation type for exporting operational data to the WAIR system. This determines how operational data such as current sales and stock levels are exported.';
        }
        field(8; "Chunk Size Stock Mutations"; Integer)
        {
            Caption = 'Chunk Size Stock Mutations';
            ToolTip = 'Specifies the chunk size for exporting stock mutations to the WAIR system. This determines how many stock mutation records are processed in each batch.';
            MinValue = 1;
        }
        field(9; "Chunk Size Sales"; Integer)
        {
            Caption = 'Chunk Size Sales';
            ToolTip = 'Specifies the chunk size for exporting sales to the WAIR system. This determines how many sales records are processed in each batch.';
            MinValue = 1;
        }
        field(10; "Send Sales Retail (ILE)"; Boolean)
        {
            Caption = 'Send Sales Retail (Item Ledger Entries)';
            ToolTip = 'Specifies whether sales data from Item Ledger Entries should be sent to the WAIR system. If true, sales data will be exported based on ILE records.';
        }
        field(11; "Send Sales Retail (SLSRPT)"; Boolean)
        {
            Caption = 'Send Sales Retail (Sales Report)';
            ToolTip = 'Specifies whether sales data from SLSRPTs should be sent to the WAIR system. If true, sales data will be exported based on Sales Report records.';
        }
        field(12; "WR Transfer Last Confirmed DT"; DateTime)
        {
            Caption = 'WR Transfer Last Confirmed DateTime';
            ToolTip = 'Specifies the last date and time when the transfer recommendations were confirmed. This is used to determine which transfer recommendations are new and need to be processed.';
            Editable = false;
        }
        field(13; "Stock Target Import Impl."; Enum "Retrieve WRStockTarg Type Hndl")
        {
            Caption = 'Stock Target Import Implementation';
            ToolTip = 'Specifies the implementation type for importing stock target data from the WAIR system. This determines how stock target data is imported.';
        }
        field(14; "Transfer Import Impl."; Enum "Retrieve WRTransfers Type Hndl")
        {
            Caption = 'Transfer Import Implementation';
            ToolTip = 'Specifies the implementation type for importing transfer data from the WAIR system. This determines how transfer data is imported.';
        }
        field(15; "WR Stock Target Nos."; Code[20])
        {
            Caption = 'WR Stock Target Numbers';
            ToolTip = 'Specifies the No. Series that is used to create internal documents for received stock target recommendations from the WAIR system.';
            TableRelation = "No. Series";
        }
        field(16; "WR Transfer Nos."; Code[20])
        {
            Caption = 'WR Transfer Numbers';
            ToolTip = 'Specifies the No. Series that is used to create internal documents for received transfer recommendations from the WAIR system.';
            TableRelation = "No. Series";
        }
        field(17; "WR Stock Target Processing"; Boolean)
        {
            Caption = 'WR Stock Target Processing';
            ToolTip = 'Specifies whether the automatic processing of WR Stock Target recommendations is enabled. If true, the system will process incoming stock target recommendations from the WAIR system.';
        }
        field(18; "WR Transfer Processing"; Boolean)
        {
            Caption = 'WR Transfer Processing';
            ToolTip = 'Specifies whether the automatic processing of WR Transfer recommendations is enabled. If true, the system will process incoming transfer recommendations from the WAIR system.';
        }
        field(19; "WR Repl. Status Nos."; Code[20])
        {
            Caption = 'WR Replenishment Status Numbers';
            ToolTip = 'Specifies the No. Series that is used to create internal documents for received replenishment status updates from the WAIR system.';
            TableRelation = "No. Series";
        }
        field(20; "WR Repl. Status Processing"; Boolean)
        {
            Caption = 'WR Replenishment Status Processing';
            ToolTip = 'Specifies whether the automatic processing of WR Replenishment Status updates is enabled. If true, the system will process incoming replenishment status updates from the WAIR system.';
        }
        field(21; "Last Retrieval Repl. Status"; DateTime)
        {
            Caption = 'Last Retrieval Replenishment Status';
            ToolTip = 'Specifies the last date and time when the replenishment status was retrieved from the WAIR system. This is used to determine which replenishment status updates are new and need to be processed.';
        }
        field(22; "Repl. Status Update Impl."; Enum "Retrieve WR ReplActStatus Hndl")
        {
            Caption = 'Repl. Status Update Import Implementation';
            ToolTip = 'Specifies the implementation type for importing replenishment status update data from the WAIR system. This determines how replenishment status update data is imported.';
        }
        field(23; "Dummy Guid for Themes"; Guid)
        {
            Caption = 'Dummy Guid for Themes';
            ToolTip = 'Specifies the GUID used as a placeholder Theme Id when exporting items to WAIR, because themes are no longer exported.';
        }
    }

    keys
    {
        key(Key1; "Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {

    }
}