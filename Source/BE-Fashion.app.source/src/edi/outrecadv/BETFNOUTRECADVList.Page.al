#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232663 "BET FN OUT RECADV List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = "BET FN OUT RECADV Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("File created"; Rec."File created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File created.';
                }
                field("File Creation Date"; Rec."File Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Date.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("File Creation Time"; Rec."File Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Time.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("Message Version"; Rec."Message Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Version.';
                }
                field("Message Release"; Rec."Message Release")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Release.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Receipt Advice No."; Rec."Receipt Advice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Advice No.';
                }
                field("Receipt Advice Date"; Rec."Receipt Advice Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Advice Date.';
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Date.';
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment No.';
                }
                field("Despatch Advice Date"; Rec."Despatch Advice Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Despatch Advice Date.';
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("ILN Vendor"; Rec."ILN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Vendor.';
                }
                field("ILN Customer"; Rec."ILN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Customer.';
                }
                field("ILN Invoice Recipient"; Rec."ILN Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Invoice Recipient.';
                }
                field("ILN Consignee"; Rec."ILN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Consignee.';
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Customer.';
                }
                field("Difference in Quantity"; Rec."Difference in Quantity")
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
#endif