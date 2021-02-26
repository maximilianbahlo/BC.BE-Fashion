/// <summary>
/// 
/// 
/// Modules: [helper]
/// </summary>
page 5232533 "BET FN Print Container Setup"
{
    // BEDAV NKD LOS 11.09.12 Show "Purch. Order Lot Compr."

    ApplicationArea = All;
    Caption = 'Print Container Setup';
    PageType = Card;
    SourceTable = "BET FN Print Container Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group("Sales Orderconfirmation")
            {
                Caption = 'Sales Orderconfirmation';
                field("Sales Order Item No. Compr."; Rec."Sales Order Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Item No. Compr.';
                }
                field("Sales Order Colour Compr."; Rec."Sales Order Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Colour Compr.';
                }
                field("Sales Order Size Run Compr."; Rec."Sales Order Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Size Run Compr.';
                }
                field("Sales Order Date Compr."; Rec."Sales Order Date Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Date Compr.';
                }
                field("Sales Order Price Compr."; Rec."Sales Order Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Price Compr.';
                }
                field("Sales Order Line Disc.% Compr."; Rec."Sales Order Line Disc.% Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Line Disc.% Compr.';
                }
                field("Sales Order Location Compr."; Rec."Sales Order Location Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Location Compr.';
                }
                field("Sales Order Sug. Price Compr."; Rec."Sales Order Sug. Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Sug. Price Compr.';
                }
                field("Sales Order Lot Compr."; Rec."Sales Order Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Lot Compr.';
                }
            }
            group("Sales Invoice")
            {
                Caption = 'Sales Invoice';
                field("Sales Invoice Item No. Compr."; Rec."Sales Invoice Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice Item No. Compr.';
                }
                field("Sales Invoice Colour Compr."; Rec."Sales Invoice Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice Colour Compr.';
                }
                field("Sales Invoice Size Run Compr."; Rec."Sales Invoice Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice Size Run Compr.';
                }
                field("Sales Invoice Price Compr."; Rec."Sales Invoice Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice Price Compr.';
                }
                field("Sales Invoice Orderno. Compr."; Rec."Sales Invoice Orderno. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice Orderno. Compr.';
                }
                field("Sales Invoice Shipm.no. Compr."; Rec."Sales Invoice Shipm.no. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice Shipm.no. Compr.';
                }
                field("Sales Invoice LineDisc.%Compr."; Rec."Sales Invoice LineDisc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice LineDisc.%Compr.';
                }
                field("Sales Invoice Lot Compr."; Rec."Sales Invoice Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Invoice Lot Compr.';
                }
            }
            group("Sales Credit Memo")
            {
                Caption = 'Sales Credit Memo';
                field("Sales Cr.Memo Item No. Compr."; Rec."Sales Cr.Memo Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Cr.Memo Item No. Compr.';
                }
                field("Sales Cr.Memo Colour Compr."; Rec."Sales Cr.Memo Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Cr.Memo Colour Compr.';
                }
                field("Sales Cr.Memo Size Run Compr."; Rec."Sales Cr.Memo Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Cr.Memo Size Run Compr.';
                }
                field("Sales Cr.Memo Price Compr."; Rec."Sales Cr.Memo Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Cr.Memo Price Compr.';
                }
                field("Sales Cr.Memo LineDisc.%Compr."; Rec."Sales Cr.Memo LineDisc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Cr.Memo LineDisc.%Compr.';
                }
                field("Sales Cr.Memo Return Reason"; Rec."Sales Cr.Memo Return Reason")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Cr.Memo Return Reason.';
                }
                field("Sales Cr.Memo Ret. Receipt No."; Rec."Sales Cr.Memo Ret. Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Cr.Memo Ret. Receipt No.';
                }
                field("Sales Cr. Memo Lot Compr."; Rec."Sales Cr. Memo Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Cr. Memo Lot Compr.';
                }
            }
            group("Purchase Order")
            {
                Caption = 'Purchase Order';
                field("Purch. Order Item No. Compr."; Rec."Purch. Order Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Item No. Compr.';
                }
                field("Purch. Order Colour Compr."; Rec."Purch. Order Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Colour Compr.';
                }
                field("Purch. Order Size Run Compr."; Rec."Purch. Order Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Size Run Compr.';
                }
                field("Purch. Order Date Compr."; Rec."Purch. Order Date Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Date Compr.';
                }
                field("Purch. Order Price Compr."; Rec."Purch. Order Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Price Compr.';
                }
                field("Purch. Order Line Disc.%Compr."; Rec."Purch. Order Line Disc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Line Disc.%Compr.';
                }
                field("Purch. Order Location Compr."; Rec."Purch. Order Location Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Location Compr.';
                }
                field("Purch. Unit of Measure"; Rec."Purch. Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure of purchases.';
                }
                field("Purch. Order Lot Compr."; Rec."Purch. Order Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Lot Compr.';
                }
            }
            group("Sales Register Return Order")
            {
                Caption = 'Sales Register Return Order';
                field("Sales RetOrd Item No. Compr."; Rec."Sales RetOrd Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales RetOrd Item No. Compr.';
                }
                field("Sales RetOrd Colour Compr."; Rec."Sales RetOrd Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales RetOrd Colour Compr.';
                }
                field("Sales RetOrd Size Run Compr."; Rec."Sales RetOrd Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales RetOrd Size Run Compr.';
                }
                field("Sales RetOrd Price Compr."; Rec."Sales RetOrd Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales RetOrd Price Compr.';
                }
                field("Sales RetOrd Line Disc.% Com"; Rec."Sales RetOrd Line Disc.% Com")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales RetOrd Line Disc.% Com.';
                }
                field("Sales RetOrd Location Compr."; Rec."Sales RetOrd Location Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales RetOrd Location Compr.';
                }
                field("Sales RetOrd Return Reason Com"; Rec."Sales RetOrd Return Reason Com")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales RetOrd Return Reason Com.';
                }
                field("Sales RetOrd Lot Compr."; Rec."Sales RetOrd Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales RetOrd Lot Compr.';
                }
            }
            group("Purchase Return Order")
            {
                Caption = 'Purchase Return Order';
                field("PurchRetOrd Item No. Compr."; Rec."PurchRetOrd Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetOrd Item No. Compr.';
                }
                field("PurchRetOrd Colour Compr."; Rec."PurchRetOrd Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetOrd Colour Compr.';
                }
                field("PurchRetOrd Size Run Compr."; Rec."PurchRetOrd Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetOrd Size Run Compr.';
                }
                field("PurchRetOrd Price Compr."; Rec."PurchRetOrd Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetOrd Price Compr.';
                }
                field("PurchRetOrd Line Disc.%Compr."; Rec."PurchRetOrd Line Disc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetOrd Line Disc.%Compr.';
                }
                field("PurchRetOrd Location Compr."; Rec."PurchRetOrd Location Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetOrd Location Compr.';
                }
                field("PurchRetOrd RetReason Compr."; Rec."PurchRetOrd RetReason Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetOrd RetReason Compr.';
                }
                field("PurchRetOrd Lot Compr."; Rec."PurchRetOrd Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetOrd Lot Compr.';
                }
            }
            group("Purchase Invoice")
            {
                Caption = 'Purchase Invoice';
                field("Purch Invoice Item No. Compr."; Rec."Purch Invoice Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch Invoice Item No. Compr.';
                }
                field("Purch Invoice Colour Compr."; Rec."Purch Invoice Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch Invoice Colour Compr.';
                }
                field("Purch Invoice Size Run Compr."; Rec."Purch Invoice Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch Invoice Size Run Compr.';
                }
                field("Purch Invoice Price Compr."; Rec."Purch Invoice Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch Invoice Price Compr.';
                }
                field("Purch Invoice Order Compr."; Rec."Purch Invoice Order Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch Invoice Order Compr.';
                }
                field("Purch Invoice LineDisc.%Compr."; Rec."Purch Invoice LineDisc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch Invoice LineDisc.%Compr.';
                }
                field("Purch Invoice Lot Compr."; Rec."Purch Invoice Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch Invoice Lot Compr.';
                }
            }
            group("Purchase Cr.Memo")
            {
                Caption = 'Purchase Cr.Memo';
                field("PurchCr.Memo Item No. Compr."; Rec."PurchCr.Memo Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchCr.Memo Item No. Compr.';
                }
                field("PurchCr.Memo Colour Compr."; Rec."PurchCr.Memo Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchCr.Memo Colour Compr.';
                }
                field("PurchCr.Memo Size Run Compr."; Rec."PurchCr.Memo Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchCr.Memo Size Run Compr.';
                }
                field("PurchCr.Memo Price Compr."; Rec."PurchCr.Memo Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchCr.Memo Price Compr.';
                }
                field("PurchCr.Memo RetShipmNo Compr."; Rec."PurchCr.Memo RetShipmNo Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchCr.Memo RetShipmNo Compr.';
                }
                field("PurchCr.Memo LineDisc.%Compr."; Rec."PurchCr.Memo LineDisc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchCr.Memo LineDisc.%Compr.';
                }
                field("PurchCr.Memo RetReason Compr."; Rec."PurchCr.Memo RetReason Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchCr.Memo RetReason Compr.';
                }
                field("PurchCr.Memo Lot Compr."; Rec."PurchCr.Memo Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchCr.Memo Lot Compr.';
                }
            }
            group("Sales Shipment")
            {
                Caption = 'Sales Shipment';
                field("Sales Shipm. Item No. Compr."; Rec."Sales Shipm. Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Shipm. Item No. Compr.';
                }
                field("Sales Shipm. Colour Compr."; Rec."Sales Shipm. Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Shipm. Colour Compr.';
                }
                field("Sales Shipm. Size Run Compr."; Rec."Sales Shipm. Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Shipm. Size Run Compr.';
                }
                field("Sales Shipm. Date Compr."; Rec."Sales Shipm. Date Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Shipm. Date Compr.';
                }
                field("Sales Shipm. Location Compr."; Rec."Sales Shipm. Location Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Shipm. Location Compr.';
                }
                field("Sales Shipm. Price Compr."; Rec."Sales Shipm. Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Shipm. Price Compr.';
                }
                field("Sales Shipm. LineDisc.%Compr."; Rec."Sales Shipm. LineDisc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Shipm. LineDisc.%Compr.';
                }
                field("Sales Shipm. Lot Compr."; Rec."Sales Shipm. Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Shipm. Lot Compr.';
                }
            }
            group("Purchase Return Shipment")
            {
                Caption = 'Purchase Return Shipment';
                field("PurchRetShip Item No. Compr."; Rec."PurchRetShip Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetShip Item No. Compr.';
                }
                field("PurchRetShip Colour Compr."; Rec."PurchRetShip Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetShip Colour Compr.';
                }
                field("PurchRetShip Size Run Compr."; Rec."PurchRetShip Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetShip Size Run Compr.';
                }
                field("PurchRetShip Price Compr."; Rec."PurchRetShip Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetShip Price Compr.';
                }
                field("PurchRetShip Line Disc.%Compr."; Rec."PurchRetShip Line Disc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetShip Line Disc.%Compr.';
                }
                field("PurchRetShip Location Compr."; Rec."PurchRetShip Location Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetShip Location Compr.';
                }
                field("PurchRetShip RetReason Compr."; Rec."PurchRetShip RetReason Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetShip RetReason Compr.';
                }
                field("PurchRetShip Lot Compr."; Rec."PurchRetShip Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PurchRetShip Lot Compr.';
                }
            }
            group(Deliveryinformation)
            {
                Caption = 'Deliveryinformation';
                field("Deliv.Info Item No. Compr."; Rec."Deliv.Info Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Deliv.Info Item No. Compr.';
                }
                field("Deliv.Info Colour Compr."; Rec."Deliv.Info Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Deliv.Info Colour Compr.';
                }
                field("Deliv.Info Size Run Compr."; Rec."Deliv.Info Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Deliv.Info Size Run Compr.';
                }
                field("Deliv.Info Price Compr."; Rec."Deliv.Info Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Deliv.Info Price Compr.';
                }
                field("Deliv.Info Line Disc.%Compr."; Rec."Deliv.Info Line Disc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Deliv.Info Line Disc.%Compr.';
                }
                field("Deliv.Info Location Compr."; Rec."Deliv.Info Location Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Deliv.Info Location Compr.';
                }
                field("Deliv.Info Lot Compr."; Rec."Deliv.Info Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Deliv.Info Lot Compr.';
                }
            }
            group("Picking Document")
            {
                Caption = 'Picking Document';
                field("Picking Doc. Item No. Compr."; Rec."Picking Doc. Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picking Doc. Item No. Compr.';
                }
                field("Picking Doc. Colour Compr."; Rec."Picking Doc. Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picking Doc. Colour Compr.';
                }
                field("Picking Doc. Size Run Compr."; Rec."Picking Doc. Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picking Doc. Size Run Compr.';
                }
                field("Picking Doc. Location Compr."; Rec."Picking Doc. Location Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picking Doc. Location Compr.';
                }
                field("Picking Doc. Lot Compr."; Rec."Picking Doc. Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picking Doc. Lot Compr.';
                }
            }
            group("Post.Whs.Ship. Delivery Note")
            {
                Caption = 'Post.Whs.Ship. Delivery Note';
                field("PostWhs. Item No. Compr."; Rec."PostWhs. Item No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Item No. Compr.';
                }
                field("PostWhs. Info Colour Compr."; Rec."PostWhs. Info Colour Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Receipt Info Colour Compr.';
                }
                field("PostWhs. Info Size Run Compr."; Rec."PostWhs. Info Size Run Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Info Size Run Compr.';
                }
                field("PostWhs. Info Price Compr."; Rec."PostWhs. Info Price Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Info Price Compr.';
                }
                field("PostWhs. Info LineDisc.%Compr."; Rec."PostWhs. Info LineDisc.%Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Info LineDisc.%Compr.';
                }
                field("PostWhs. Info Location Compr."; Rec."PostWhs. Info Location Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Info Location Compr.';
                }
                field("PostWhs. Source No. Compr."; Rec."PostWhs. Source No. Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Source No. Compr.';
                }
                field("PostWhs. Lot Compr."; Rec."PostWhs. Lot Compr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Warehouse Lot Compr.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        // beterna CLI 07.11.19 #1365...
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
        // ...beterna CLI 07.11.19
    end;
}

