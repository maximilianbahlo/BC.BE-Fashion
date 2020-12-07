/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232663 "BET FN OUT RECADV List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    PageType = List;
    SourceTable = "BET FN OUT RECADV Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. Series"; "No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("File created"; "File created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File created.';
                }
                field("File Creation Date"; "File Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Date.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Creation Time"; "Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("File Creation Time"; "File Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Time.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; "Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("Message Version"; "Message Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Version.';
                }
                field("Message Release"; "Message Release")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Release.';
                }
                field("ID Receiver"; "ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; "ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; "Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Receipt Advice No."; "Receipt Advice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Advice No.';
                }
                field("Receipt Advice Date"; "Receipt Advice Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Advice Date.';
                }
                field("Receipt Date"; "Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Date.';
                }
                field("Shipment No."; "Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment No.';
                }
                field("Despatch Advice Date"; "Despatch Advice Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Despatch Advice Date.';
                }
                field("Order No."; "Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("ILN Vendor"; "ILN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Vendor.';
                }
                field("ILN Customer"; "ILN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Customer.';
                }
                field("ILN Invoice Recipient"; "ILN Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Invoice Recipient.';
                }
                field("ILN Consignee"; "ILN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Consignee.';
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                }
                field("Contact Customer"; "Contact Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Customer.';
                }
                field("Difference in Quantity"; "Difference in Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference in Quantity.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079238; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079239; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

