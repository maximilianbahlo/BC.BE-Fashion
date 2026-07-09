namespace BeTerna.Fashion.WAIRConnector;

table 5241088 "WAIR Event Log"
{
    DataClassification = SystemMetadata;
    DataPerCompany = true;
    Access = Public;
    Extensible = true;
    Caption = 'WAIR Event Log';
    LookupPageId = "WAIR Event Logs";
    DrillDownPageId = "WAIR Event Logs";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number of the WAIR event.', Comment = '%';
        }
        field(2; "Interface Type"; Enum "WAIR Interface Type")
        {
            Caption = 'Interface Type';
            ToolTip = 'Specifies the type of interface involved in the WAIR event.', Comment = '%';
        }
        field(3; "Event Type"; Enum "WAIR Event Type")
        {
            Caption = 'Event Type';
            ToolTip = 'Specifies the type of event involved in the WAIR event.', Comment = '%';
        }
        field(4; "Data Type"; Enum "WAIR Data Type")
        {
            Caption = 'Data Type';
            ToolTip = 'Specifies the type of data involved in the WAIR event.', Comment = '%';
        }
        field(5; "Started at"; DateTime)
        {
            Caption = 'Started at';
            ToolTip = 'Specifies the start time of the WAIR event.', Comment = '%';
        }
        field(6; "Ended at"; DateTime)
        {
            Caption = 'Ended at';
            ToolTip = 'Specifies the end time of the WAIR event.', Comment = '%';
        }
        field(7; "No. of Records"; Integer)
        {
            Caption = 'No. of Records';
            ToolTip = 'Specifies the number of records transmitted.', Comment = '%';
        }
        field(8; "WAIR Result"; Enum "WAIR Result")
        {
            Caption = 'WAIR Result';
            ToolTip = 'Specifies the result of the WAIR event.', Comment = '%';
        }
        field(9; "Transaction Type"; Enum "WAIR Transaction Type")
        {
            Caption = 'Transaction Type';
            ToolTip = 'Specifies the transaction type of the WAIR event.', Comment = '%';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}