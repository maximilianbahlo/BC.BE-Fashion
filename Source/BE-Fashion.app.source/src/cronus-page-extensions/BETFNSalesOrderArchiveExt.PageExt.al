/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407903 "BET FN Sales Order Archive Ext" extends "Sales Order Archive"
{
    layout
    {
        addafter("Sell-to")
        {
            field("BET FN Deleted Manually"; Rec."BET FN Deleted Manually")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document was manually deleted.';
                Editable = false;
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addlast(General)
        {
            field("BET FN Sales Channel Code"; Rec."BET FN Sales Channel Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sales Channel Code.';
            }
        }

        addafter("Ship-to")
        {
            group("BET FN Receiver Address")
            {
                Caption = 'Receiving';

                field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Location Code';
                }
                field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Name.';
                }
                field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Name 2.';
                }
                field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Address.';
                }
                field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Address 2.';
                }
                field("BET FN Receiving City"; Rec."BET FN Receiving City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving City.';
                }
                field("BET FN Receiving County"; Rec."BET FN Receiving County")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving County.';
                }
                field("BET FN Receiving Post Code"; Rec."BET FN Receiving Post Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Post Code.';
                }
                field("BET FN Receiving Country/Region Code"; Rec."BET FN Rec. Country/Region")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Country/Region.';
                }
                field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Contact.';
                }
            }
        }
    }
}
