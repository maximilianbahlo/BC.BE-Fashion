/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
page 5232534 "BET FN Warehouse Doc Stats"
{
    // beterna CLI 30.07.19 Code-Isolierung: Funktionsaufruf in Fkt. "CalculateValues" angepasst

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Whse. Doc. Statistics';
    Editable = false;
    PageType = Card;

    layout
    {
        area(content)
        {
            group(Control1117300001)
            {
                ShowCaption = false;
                label(OutstandingQuantity)
                {
                    ApplicationArea = All;
                    Caption = 'Outstanding Quantity';
                    Visible = OutstandingQuantityVisible;
                }
                label(Quantity)
                {
                    ApplicationArea = All;
                    Caption = 'Quantity';
                    Visible = QuantityVisible;
                }
                field(Quantity_G; VarQuantity_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                    Caption = 'Quantity';
                    DecimalPlaces = 0 : 5;
                }
                field(Amount_G; VarAmount_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                    BlankZero = true;
                    Caption = 'Amount';
                }
                field(CurrencyCode_G; VarCurrencyCode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                    Caption = 'Currency Code';
                }
                field(AmountLCY_G; VarAmountLCY_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                    BlankZero = true;
                    Caption = 'Amount (LCY)';
                }
                field(DelivStatus12; DeliveryStatus_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Status %.';
                    Caption = 'Delivery Status %';
                    Visible = DelivStatus12Visible;
                }
                field(DelivStatus22; TotalOrderAmtLCY_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Order Amount net (LCY).';
                    Caption = 'Outst. Order Amount net (LCY)';
                    Visible = DelivStatus22Visible;
                }
                field(DelivStatus32; TotalOrderAmtWorkdateLCY_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the outstanding net Order Amount (LCY).';
                    Caption = 'Upto today outst. Order Amount net (LCY)';
                    Visible = DelivStatus32Visible;
                }
                field(DelivStatus42; OtherAllocatedAmtLCY_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Already allocated net Order Amount (LCY).';
                    Caption = 'Already allocated Order Amount net (LCY)';
                    Visible = DelivStatus42Visible;
                }
                field(DelivStatus52; NotAllocOrdersDueLCY_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the not allocated, due Order Amount net (LCY).';
                    Caption = 'Not allocated, due Order Amount net (LCY)';
                    Visible = DelivStatus52Visible;
                }
            }
            group(Control1117300000)
            {
                ShowCaption = false;
                label(LabelToShip)
                {
                    ApplicationArea = All;
                    Caption = 'Quantity to ship / to receive';
                    Visible = LabelToShipVisible;
                }
                field(QuantityShip; QuantityShip_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                    Caption = 'Quantity';
                    DecimalPlaces = 0 : 5;
                    Visible = QuantityShipVisible;
                }
                field(AmountShip; AmountShip_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                    BlankZero = true;
                    Caption = 'Amount';
                    Visible = AmountShipVisible;
                }
                field(CurrencyCode; VarCurrencyCode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                    Caption = 'Currency Code';
                    Visible = CurrencyCodeVisible;
                }
                field(AmountLCYShip; AmountLCYShip_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                    BlankZero = true;
                    Caption = 'Amount (LCY)';
                    Visible = AmountLCYShipVisible;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        QuantityVisible := true;
        AmountLCYShipVisible := true;
        CurrencyCodeVisible := true;
        AmountShipVisible := true;
        QuantityShipVisible := true;
        OutstandingQuantityVisible := true;
        LabelToShipVisible := true;
    end;

    trigger OnOpenPage()
    begin
        if IsCalledFromPostedDoc_G then begin
            LabelToShipVisible := false;
            OutstandingQuantityVisible := false;
            QuantityShipVisible := false;
            AmountShipVisible := false;
            CurrencyCodeVisible := false;
            AmountLCYShipVisible := false;
        end else begin
            OutstandingQuantityVisible := true;
            QuantityVisible := false;
        end;
    end;

    var
        VarQuantity_G: Decimal;
        VarAmount_G: Decimal;
        VarCurrencyCode_G: Code[10];
        VarAmountLCY_G: Decimal;
        QuantityShip_G: Decimal;
        AmountShip_G: Decimal;
        AmountLCYShip_G: Decimal;
        IsCalledFromPostedDoc_G: Boolean;
        TotalOrderAmtLCY_G: Decimal;
        TotalOrderAmtWorkdateLCY_G: Decimal;
        OtherAllocatedAmtLCY_G: Decimal;
        NotAllocOrdersDueLCY_G: Decimal;
        DeliveryStatus_G: Decimal;
        [InDataSet]
        LabelToShipVisible: Boolean;
        [InDataSet]
        OutstandingQuantityVisible: Boolean;
        [InDataSet]
        QuantityShipVisible: Boolean;
        [InDataSet]
        AmountShipVisible: Boolean;
        [InDataSet]
        CurrencyCodeVisible: Boolean;
        [InDataSet]
        AmountLCYShipVisible: Boolean;
        [InDataSet]
        QuantityVisible: Boolean;
        [InDataSet]
        DelivStatus11Visible: Boolean;
        [InDataSet]
        DelivStatus12Visible: Boolean;
        [InDataSet]
        DelivStatus21Visible: Boolean;
        [InDataSet]
        DelivStatus22Visible: Boolean;
        [InDataSet]
        DelivStatus31Visible: Boolean;
        [InDataSet]
        DelivStatus32Visible: Boolean;
        [InDataSet]
        DelivStatus41Visible: Boolean;
        [InDataSet]
        DelivStatus42Visible: Boolean;
        [InDataSet]
        DelivStatus51Visible: Boolean;
        [InDataSet]
        DelivStatus52Visible: Boolean;

    [Scope('OnPrem')]
    procedure CalculateValues(DocumentNo_P: Code[20]; TableID_P: Integer; var Quantity_P: Decimal; var Amount_P: Decimal; var CurrencyCode_P: Code[10]; var AmountLCY_P: Decimal)
    var
        WhseShpmtLineTotal_LT: Record "Warehouse Shipment Line";
        PostedWhseShpmtLineTotal_LT: Record "Posted Whse. Shipment Line";
        WhseShpmtHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShpmtHeader_LT: Record "Posted Whse. Shipment Header";
        WhseRcptLineTotal_LT: Record "Warehouse Receipt Line";
        PostedWhseRcptLineTotal_LT: Record "Posted Whse. Receipt Line";
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
        PostedWhseRcptHeader_LT: Record "Posted Whse. Receipt Header";
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        Quantity_P := 0;
        Amount_P := 0;
        CurrencyCode_P := '';
        AmountLCY_P := 0;

        TotalOrderAmtLCY_G := 0;
        TotalOrderAmtWorkdateLCY_G := 0;
        OtherAllocatedAmtLCY_G := 0;
        NotAllocOrdersDueLCY_G := 0;

        case TableID_P of
            Database::"Warehouse Shipment Header":
                begin
                    WhseShpmtHeader_LT.Get(DocumentNo_P);

                    WhseShpmtLineTotal_LT.Reset();
                    WhseShpmtLineTotal_LT.SetRange("No.", DocumentNo_P);
                    WhseShpmtLineTotal_LT.CalcSums("Qty. Outstanding", "BET FN Amount", "BET FN Amount LCY", "Qty. to Ship", "BET FN Amount Quantity To Ship",
                                                   "BET FN Amount LCY Qty To Shp");

                    Quantity_P := WhseShpmtLineTotal_LT."Qty. Outstanding";
                    Amount_P := WhseShpmtLineTotal_LT."BET FN Amount";
                    CurrencyCode_P := WhseShpmtHeader_LT."BET FN Currency Code";
                    AmountLCY_P := WhseShpmtLineTotal_LT."BET FN Amount LCY";

                    QuantityShip_G := WhseShpmtLineTotal_LT."Qty. to Ship";
                    AmountShip_G := WhseShpmtLineTotal_LT."BET FN Amount Quantity To Ship";
                    AmountLCYShip_G := WhseShpmtLineTotal_LT."BET FN Amount LCY Qty To Shp";

                    // beterna CLI 30.07.19...
                    // DeliveryStatus_G := WhseShpmtHeader_LT.CalcDeliveryStatus_FN(WhseShpmtHeader_LT,TotalOrderAmtLCY_G,TotalOrderAmtWorkdateLCY_G,
                    //                     OtherAllocatedAmtLCY_G,NotAllocOrdersDueLCY_G) * 100;
                    DeliveryStatus_G := WhseShpmtHeaderFunctions_LC.CalcDeliveryStatus_FN(WhseShpmtHeader_LT, TotalOrderAmtLCY_G, TotalOrderAmtWorkdateLCY_G,
                                        OtherAllocatedAmtLCY_G, NotAllocOrdersDueLCY_G) * 100;
                    // ...beterna CLI 30.07.19
                    DelivStatus11Visible := true;
                    DelivStatus12Visible := true;
                    DelivStatus21Visible := true;
                    DelivStatus22Visible := true;
                    DelivStatus31Visible := true;
                    DelivStatus32Visible := true;
                    DelivStatus41Visible := true;
                    DelivStatus42Visible := true;
                    DelivStatus51Visible := true;
                    DelivStatus52Visible := true;

                end;
            Database::"Posted Whse. Shipment Header":
                begin
                    PostedWhseShpmtHeader_LT.Get(DocumentNo_P);

                    PostedWhseShpmtLineTotal_LT.Reset();
                    PostedWhseShpmtLineTotal_LT.SetRange("No.", DocumentNo_P);
                    PostedWhseShpmtLineTotal_LT.CalcSums(Quantity, "BET FN Amount", "BET FN Amount LCY");

                    Quantity_P := PostedWhseShpmtLineTotal_LT.Quantity;
                    Amount_P := PostedWhseShpmtLineTotal_LT."BET FN Amount";
                    CurrencyCode_P := PostedWhseShpmtHeader_LT."BET FN Currency Code";
                    AmountLCY_P := PostedWhseShpmtLineTotal_LT."BET FN Amount LCY";
                end;
            Database::"Warehouse Receipt Header":
                begin
                    WhseRcptHeader_LT.Get(DocumentNo_P);

                    WhseRcptLineTotal_LT.Reset();
                    WhseRcptLineTotal_LT.SetRange("No.", DocumentNo_P);
                    WhseRcptLineTotal_LT.CalcSums("Qty. Outstanding", "BET FN Amount", "BET FN Amount LCY", "Qty. to Receive",
                                                  "BET FN Amount Quantity To Rc", "BET FN Amount LCY Qty To Rc");

                    Quantity_P := WhseRcptLineTotal_LT."Qty. Outstanding";
                    Amount_P := WhseRcptLineTotal_LT."BET FN Amount";
                    CurrencyCode_P := WhseRcptHeader_LT."BET FN Currency Code";
                    AmountLCY_P := WhseRcptLineTotal_LT."BET FN Amount LCY";

                    QuantityShip_G := WhseRcptLineTotal_LT."Qty. to Receive";
                    AmountShip_G := WhseRcptLineTotal_LT."BET FN Amount Quantity To Rc";
                    AmountLCYShip_G := WhseRcptLineTotal_LT."BET FN Amount LCY Qty To Rc";
                end;
            Database::"Posted Whse. Receipt Header":
                begin
                    PostedWhseRcptHeader_LT.Get(DocumentNo_P);

                    PostedWhseRcptLineTotal_LT.Reset();
                    PostedWhseRcptLineTotal_LT.SetRange("No.", DocumentNo_P);
                    PostedWhseRcptLineTotal_LT.CalcSums(Quantity, "BET FN Amount", "BET FN Amount LCY");

                    Quantity_P := PostedWhseRcptLineTotal_LT.Quantity;
                    Amount_P := PostedWhseRcptLineTotal_LT."BET FN Amount";
                    CurrencyCode_P := PostedWhseRcptHeader_LT."BET FN Currency Code";
                    AmountLCY_P := PostedWhseRcptLineTotal_LT."BET FN Amount LCY";
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CallCalculateValues(DocumentNo_P: Code[20]; TableID_P: Integer)
    begin
        CalculateValues(DocumentNo_P, TableID_P, VarQuantity_G, VarAmount_G, VarCurrencyCode_G, VarAmountLCY_G);
    end;

    [Scope('OnPrem')]
    procedure SetIsCalledFromPostedDoc(IsCalledFromPostedDoc_P: Boolean)
    begin
        IsCalledFromPostedDoc_G := IsCalledFromPostedDoc_P;
    end;
}

