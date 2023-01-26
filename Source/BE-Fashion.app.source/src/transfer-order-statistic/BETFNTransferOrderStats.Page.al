/// <summary>
/// [transfer-order-statistic]
/// Modules: 
/// </summary>
page 5407540 "BET FN Transfer Order Stats"
{
    // BEDAV OL FL 10.11.14 Objekt NEU

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Transfer Order Statistic';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Transfer Order Stats";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from Code.';
                }
                field("Transfer-from Name"; Rec."Transfer-from Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from Name.';
                    Visible = false;
                }
                field("Transfer-from Name 2"; Rec."Transfer-from Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from Name 2.';
                    Visible = false;
                }
                field("Transfer-from Address"; Rec."Transfer-from Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from Address.';
                    Visible = false;
                }
                field("Transfer-from Address 2"; Rec."Transfer-from Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from Address 2.';
                    Visible = false;
                }
                field("Transfer-from Post Code"; Rec."Transfer-from Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from Post Code.';
                    Visible = false;
                }
                field("Transfer-from City"; Rec."Transfer-from City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from City.';
                }
                field("Trsf.-from Country/Region Code"; Rec."Trsf.-from Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from Country/Region Code.';
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to Code.';
                }
                field("Transfer-to Name"; Rec."Transfer-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to Name.';
                    Visible = false;
                }
                field("Transfer-to Name 2"; Rec."Transfer-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to Name 2.';
                    Visible = false;
                }
                field("Transfer-to Address"; Rec."Transfer-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to Address.';
                    Visible = false;
                }
                field("Transfer-to Address 2"; Rec."Transfer-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to Address 2.';
                    Visible = false;
                }
                field("Transfer-to Post Code"; Rec."Transfer-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to Post Code.';
                    Visible = false;
                }
                field("Transfer-to City"; Rec."Transfer-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to City.';
                }
                field("Trsf.-to Country/Region Code"; Rec."Trsf.-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to Country/Region Code.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Visible = false;
                }
                field("Order Season"; Rec."Order Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Item Description 2"; Rec."Item Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description 2.';
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Date.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Quantity Shipped Col"; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipped Quantity.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received quantity.';
                }
                field("Quantity in Whs. Shipment"; Rec."Quantity in Whs. Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Warehouse Shipment.';
                }
                field("Quantity in Whs. Receipt"; Rec."Quantity in Whs. Receipt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Warehouse Receipts.';
                }
            }
            group(Total)
            {
                Caption = 'Total';
                fixed(Control5079212)
                {
                    ShowCaption = false;
                    group(Control5079211)
                    {
                        Caption = 'Total';
                        field("Quantity Total"; QuantityTotal_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the total quantity.';
                            BlankZero = true;
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field(TempValue1; TempValue_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the TempValue1.';
                            BlankZero = true;
                            Caption = 'Betrag';
                            Editable = false;
                        }
                    }
                    group("Outst. Transfer Order")
                    {
                        Caption = 'Outst. Transfer Order';
                        field("Quantity Outstanding"; QuantityOutstanding_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Quantity Outstanding.';
                            BlankZero = true;
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field(TempValue2; TempValue_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the TempValue2.';
                            BlankZero = true;
                            Caption = 'Betrag';
                            Editable = false;
                        }
                    }
                    group("Posted Transfer Shipment")
                    {
                        Caption = 'Posted Transfer Shipment';
                        field("Quantity Shipped"; QuantityShipped_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Shipped Quantity.';
                            BlankZero = true;
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field(TempValue3; TempValue_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the TempValue3.';
                            BlankZero = true;
                            Caption = 'Betrag';
                            Editable = false;
                        }
                    }
                    group("geb. Umlagerungseingang")
                    {
                        Caption = 'geb. Umlagerungseingang';
                        field("Quantity Received Col"; QuantityReceived_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Quantity Received Col.';
                            BlankZero = true;
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field(TempValue4; TempValue_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the TempValue4.';
                            BlankZero = true;
                            Caption = 'Betrag';
                            Editable = false;
                        }
                    }
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Purchase Order Statistic")
            {
                Caption = '&Purchase Order Statistic';
                action("Transfer Order")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Order';
                    Tooltip = 'Transfer Order';
                    Image = Document;
                    ShortCutKey = 'Shift+F7';

                    trigger OnAction()
                    begin
                        Rec.OpenReleatedTransferDocument(Rec);
                    end;
                }
                action("Transfer Order Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Order Lines';
                    Tooltip = 'Transfer Order Lines';
                    Image = SourceDocLine;

                    trigger OnAction()
                    begin
                        Rec.OpenReleatedTransferLines(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Transfer Order_Promoted"; "Transfer Order")
                {
                }
                actionref("Transfer Order Lines_Promoted"; "Transfer Order Lines")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcValues();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        TempTransferOrderStatistic_GTT.Copy(Rec);
        Found_L := TempTransferOrderStatistic_GTT.Find(Which);
        Rec := TempTransferOrderStatistic_GTT;
        exit(Found_L);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        TempTransferOrderStatistic_GTT.Copy(Rec);
        ResultSteps_L := TempTransferOrderStatistic_GTT.Next(Steps);
        Rec := TempTransferOrderStatistic_GTT;
        exit(ResultSteps_L);
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
    end;

    var
        TempTransferOrderStatistic_GTT: Record "BET FN Transfer Order Stats" temporary;
        QuantityTotal_G: Decimal;
        QuantityOutstanding_G: Decimal;
        QuantityShipped_G: Decimal;
        QuantityReceived_G: Decimal;
        TempValue_G: Decimal;

    procedure CopyTempRec(var TransferOrderStatistic_PT: Record "BET FN Transfer Order Stats")
    begin
        TempTransferOrderStatistic_GTT.Copy(TransferOrderStatistic_PT, true);
    end;

    procedure CalcValues()
    begin
        TempTransferOrderStatistic_GTT.CalcSums(Quantity, "Outstanding Quantity", "Quantity Shipped", "Quantity Received");

        QuantityTotal_G := Rec.Quantity;
        QuantityOutstanding_G := Rec."Outstanding Quantity";
        QuantityShipped_G := Rec."Quantity Shipped";
        QuantityReceived_G := Rec."Quantity Received";
    end;
}

