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
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
    ObsoleteTag = '25.5';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("File created"; Rec."File created")
                {
                }
                field("File Creation Date"; Rec."File Creation Date")
                {
                }
                field("File Name"; Rec."File Name")
                {
                }
                field("Creation Time"; Rec."Creation Time")
                {
                }
                field("File Creation Time"; Rec."File Creation Time")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Message Name"; Rec."Message Name")
                {
                }
                field("Message Version"; Rec."Message Version")
                {
                }
                field("Message Release"; Rec."Message Release")
                {
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                }
                field("ID Sender"; Rec."ID Sender")
                {
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                }
                field("Receipt Advice No."; Rec."Receipt Advice No.")
                {
                }
                field("Receipt Advice Date"; Rec."Receipt Advice Date")
                {
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                }
                field("Despatch Advice Date"; Rec."Despatch Advice Date")
                {
                }
                field("Order No."; Rec."Order No.")
                {
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field("ILN Vendor"; Rec."ILN Vendor")
                {
                }
                field("ILN Customer"; Rec."ILN Customer")
                {
                }
                field("ILN Invoice Recipient"; Rec."ILN Invoice Recipient")
                {
                }
                field("ILN Consignee"; Rec."ILN Consignee")
                {
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                }
                field("Difference in Quantity"; Rec."Difference in Quantity")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079238; Notes)
            {
            }
            systempart(Control5079239; Links)
            {
            }
        }
    }

    actions
    {
    }
}