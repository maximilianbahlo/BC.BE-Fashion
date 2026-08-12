/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
page 5407607 "BET FN Currency Plan Documents"
{
    AccessByPermission = tabledata "BET FN Currency Plan Header" = R;
    Caption = 'Currency Plan Documents';
    CardPageId = "BET FN Currency Plan Document";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Currency Plan Header";
    ApplicationArea = All;
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(DocumentNo; Rec."Document No.")
                {
                }
                field(VendorNo; Rec."Vendor No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(ShipmentMethodCode; Rec."Shipment Method Code")
                {
                }
                field(CurrencyCode; Rec."Currency Code")
                {
                }
                field(PaymentTermsCode; Rec."Payment Terms Code")
                {
                }
                field(RemovalPosition; Rec."Removal Position")
                {
                }
                field(BankAccount; Rec."Bank Account")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field(PlannedAmount; Rec."Planned Amount")
                {
                }
                field(PlannedAmountLCY; Rec."Planned Amount (LCY)")
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control73319; Notes)
            {
            }
            systempart(Control73316; MyNotes)
            {
            }
            systempart(Control73317; Links)
            {
            }
        }
    }

    actions
    {
    }
}

