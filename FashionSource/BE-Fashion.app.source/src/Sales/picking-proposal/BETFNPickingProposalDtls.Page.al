/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232721 "BET FN Picking Proposal Dtls"
{
    Caption = 'Details - Picking Proposal';
    PageType = CardPart;
    SourceTable = "BET FN Picking Proposal Header";
    ApplicationArea = All;
    Extensible = true;


    layout
    {
        area(Content)
        {
            field("Allocable Amount (LCY)"; Rec."Allocable Amount (LCY)")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Allocable Quantity"; Rec."Allocable Quantity")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Not Allocable Amount (LCY)"; Rec."Not Allocable Amount (LCY)")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Not Allocable Quantity"; Rec."Not Allocable Quantity")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Whs.Ship.Created Amount (LCY)"; Rec."Whs.Ship.Created Amount (LCY)")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Whs.Ship.Created Quantity"; Rec."Whs.Ship.Created Quantity")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Qty. Allocate 100%"; Rec."Qty. Allocate 100%")
            {
                ToolTip = 'Specifies the value of the Qty. Allocate 100% field.', Comment = '%';
            }
            field("Qty. Allocate Threshold Value"; Rec."Qty. Allocate Threshold Value")
            {
                ToolTip = 'Specifies the value of the Qty. Allocate Threshold Value field.', Comment = '%';
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.SetFilter("Threshold Value Filter", '>=%1', Rec."Threshold Value");
    end;

    trigger OnAfterGetRecord()
    begin
        Rec.SetFilter("Threshold Value Filter", '>=%1', Rec."Threshold Value");
    end;

    trigger OnAfterGetCurrRecord()
    begin
        Rec.CalcFields("Qty. Allocate Threshold Value", "Qty. Allocate 100%");
    end;
}

