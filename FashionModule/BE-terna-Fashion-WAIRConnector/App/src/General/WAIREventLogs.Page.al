namespace BeTerna.Fashion.WAIRConnector;
using Wair.Connector.Logging;

page 5241090 "WAIR Event Logs"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = History;
    SourceTable = "WAIR Event Log";
    SourceTableView = sorting("Entry No.") order(descending);
    Extensible = true;
    Editable = false;
    Caption = 'WAIR Event Logs';

    layout
    {
        area(Content)
        {
            repeater(Entries)
            {

                field("Entry No."; Rec."Entry No.")
                {

                }
                field("Started at"; Rec."Started at")
                {

                }
                field("Ended at"; Rec."Ended at")
                {

                }
                field("Interface Type"; Rec."Interface Type")
                {

                }
                field("Event Type"; Rec."Event Type")
                {

                }
                field("Data Type"; Rec."Data Type")
                {

                }
                field("Transaction Type"; Rec."Transaction Type")
                {

                }
                field("No. of Records"; Rec."No. of Records")
                {

                }
                field("WAIR Result"; Rec."WAIR Result")
                {

                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("WAIR Logs")
            {
                Caption = 'WAIR Logs';
                RunObject = page "Wair Log Entries WRG";
                ToolTip = 'Opens the WAIR Logs page.';
                Image = Log;
            }
        }
    }
}