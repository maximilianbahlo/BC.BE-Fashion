namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.EServices.EDocument;
using System.Environment;
using System.Environment.Configuration;
using Wair.Connector.Logging;
using Wair.Connector.Setup;

page 5241094 "Fashion-Wair Role Center"
{
    PageType = RoleCenter;
    Caption = 'Fashion-WAIR Connector Role Center';
    Extensible = true;
    ApplicationArea = All;

    layout
    {
        area(RoleCenter)
        {
            part(Activities; "Fashion-WAIR Activities")
            {

            }
            part("Help And Chart Wrapper"; "Help And Chart Wrapper")
            {

            }
            part("Report Inbox Part"; "Report Inbox Part")
            {

            }
        }
    }

    actions
    {
        area(Creation)
        {

        }
        area(Processing)
        {

        }
        area(Reporting)
        {

        }
        area(Embedding)
        {

        }
        area(Sections)
        {
            group(Setup)
            {
                Caption = 'Setup';
                ToolTip = 'Overview and change system and application settings, and manage extensions and services';
                Image = Setup;

                action("Wair Connector Setup")
                {
                    Caption = 'Wair Connector Setup';
                    ToolTip = 'Opens the Wair Connector Setup. Here you can set up the connection between your Dynamics 365 Business Central and WAIR systems.';
                    RunObject = page "Wair Connector Setup WRG";
                }

                action("Fashion-WAIR Setup")
                {
                    Caption = 'Fashion-WAIR Setup';
                    ToolTip = 'Opens the Fashion-WAIR Setup. Here you can configure the settings for the Fashion-WAIR integration in Business Central.';
                    RunObject = page "Fashion-WAIR Setup";
                }

                action("Assisted Setup")
                {
                    Caption = 'Assisted Setup';
                    ToolTip = 'Set up core functionality such as sales tax, sending documents as email, and approval workflow by running through a few pages that guide you through the information.';
                    RunObject = page "Assisted Setup";
                }
            }

            group(Documents)
            {
                Caption = 'Documents';
                ToolTip = 'Manage documents related to the Fashion-WAIR Connector.';
                Image = Transactions;

                action("Stock Target Recommendations")
                {
                    Caption = 'Stock Target Recommendations';
                    ToolTip = 'Opens the Stock Target Recommendations page.';
                    RunObject = page "WR Stock Targets List";
                }

                action("Replenishment Status Updates")
                {
                    Caption = 'Replenishment Status Updates';
                    ToolTip = 'Opens the Replenishment Status Updates page.';
                    RunObject = page "WR Repl. Status Updates List";
                }

                action("Transfer Recommendations")
                {
                    Caption = 'Transfer Recommendations';
                    ToolTip = 'Opens the Transfer Recommendations page.';
                    RunObject = page "WR Transfers List";
                }
            }

            group(History)
            {
                Caption = 'History';
                ToolTip = 'View historical data and logs for the Fashion-WAIR Connector.';
                Image = History;

                action("Fashion-WAIR Event Log")
                {
                    Caption = 'Fashion-WAIR Event Log';
                    ToolTip = 'Opens the Fashion-WAIR Event Log to display logged data transmissions.';
                    RunObject = page "WAIR Event Logs";
                }

                action("Wair Event Logs")
                {
                    Caption = 'Wair Event Logs';
                    ToolTip = 'Opens the WAIR Event Logs to display API call details.';
                    RunObject = page "Wair Log Entries WRG";
                }
            }
        }
    }
}