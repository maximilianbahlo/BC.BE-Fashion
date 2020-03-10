page 5232533 "Print Container Setup"
{
    // BEDAV NKD LOS 11.09.12 Show "Purch. Order Lot Compr."

    Caption = 'Print Container Setup';
    PageType = Card;
    SourceTable = "Print Container Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group("Sales Orderconfirmation")
            {
                Caption = 'Sales Orderconfirmation';
                field("Sales Order Item No. Compr."; "Sales Order Item No. Compr.")
                {
                }
                field("Sales Order Colour Compr."; "Sales Order Colour Compr.")
                {
                }
                field("Sales Order Size Run Compr."; "Sales Order Size Run Compr.")
                {
                }
                field("Sales Order Date Compr."; "Sales Order Date Compr.")
                {
                }
                field("Sales Order Price Compr."; "Sales Order Price Compr.")
                {
                }
                field("Sales Order Line Disc.% Compr."; "Sales Order Line Disc.% Compr.")
                {
                }
                field("Sales Order Location Compr."; "Sales Order Location Compr.")
                {
                }
                field("Sales Order Sug. Price Compr."; "Sales Order Sug. Price Compr.")
                {
                }
                field("Sales Order Lot Compr."; "Sales Order Lot Compr.")
                {
                }
            }
            group("Sales Invoice")
            {
                Caption = 'Sales Invoice';
                field("Sales Invoice Item No. Compr."; "Sales Invoice Item No. Compr.")
                {
                }
                field("Sales Invoice Colour Compr."; "Sales Invoice Colour Compr.")
                {
                }
                field("Sales Invoice Size Run Compr."; "Sales Invoice Size Run Compr.")
                {
                }
                field("Sales Invoice Price Compr."; "Sales Invoice Price Compr.")
                {
                }
                field("Sales Invoice Orderno. Compr."; "Sales Invoice Orderno. Compr.")
                {
                }
                field("Sales Invoice Shipm.no. Compr."; "Sales Invoice Shipm.no. Compr.")
                {
                }
                field("Sales Invoice LineDisc.%Compr."; "Sales Invoice LineDisc.%Compr.")
                {
                }
                field("Sales Invoice Lot Compr."; "Sales Invoice Lot Compr.")
                {
                }
            }
            group("Sales Credit Memo")
            {
                Caption = 'Sales Credit Memo';
                field("Sales Cr.Memo Item No. Compr."; "Sales Cr.Memo Item No. Compr.")
                {
                }
                field("Sales Cr.Memo Colour Compr."; "Sales Cr.Memo Colour Compr.")
                {
                }
                field("Sales Cr.Memo Size Run Compr."; "Sales Cr.Memo Size Run Compr.")
                {
                }
                field("Sales Cr.Memo Price Compr."; "Sales Cr.Memo Price Compr.")
                {
                }
                field("Sales Cr.Memo LineDisc.%Compr."; "Sales Cr.Memo LineDisc.%Compr.")
                {
                }
                field("Sales Cr.Memo Return Reason"; "Sales Cr.Memo Return Reason")
                {
                }
                field("Sales Cr.Memo Ret. Receipt No."; "Sales Cr.Memo Ret. Receipt No.")
                {
                }
                field("Sales Cr. Memo Lot Compr."; "Sales Cr. Memo Lot Compr.")
                {
                }
            }
            group("Purchase Order")
            {
                Caption = 'Purchase Order';
                field("Purch. Order Item No. Compr."; "Purch. Order Item No. Compr.")
                {
                }
                field("Purch. Order Colour Compr."; "Purch. Order Colour Compr.")
                {
                }
                field("Purch. Order Size Run Compr."; "Purch. Order Size Run Compr.")
                {
                }
                field("Purch. Order Date Compr."; "Purch. Order Date Compr.")
                {
                }
                field("Purch. Order Price Compr."; "Purch. Order Price Compr.")
                {
                }
                field("Purch. Order Line Disc.%Compr."; "Purch. Order Line Disc.%Compr.")
                {
                }
                field("Purch. Order Location Compr."; "Purch. Order Location Compr.")
                {
                }
                field("Purch. Unit of Measure"; "Purch. Unit of Measure")
                {
                }
                field("Purch. Order Lot Compr."; "Purch. Order Lot Compr.")
                {
                }
            }
            group("Sales Register Return Order")
            {
                Caption = 'Sales Register Return Order';
                field("Sales RetOrd Item No. Compr."; "Sales RetOrd Item No. Compr.")
                {
                }
                field("Sales RetOrd Colour Compr."; "Sales RetOrd Colour Compr.")
                {
                }
                field("Sales RetOrd Size Run Compr."; "Sales RetOrd Size Run Compr.")
                {
                }
                field("Sales RetOrd Price Compr."; "Sales RetOrd Price Compr.")
                {
                }
                field("Sales RetOrd Line Disc.% Com"; "Sales RetOrd Line Disc.% Com")
                {
                }
                field("Sales RetOrd Location Compr."; "Sales RetOrd Location Compr.")
                {
                }
                field("Sales RetOrd Return Reason Com"; "Sales RetOrd Return Reason Com")
                {
                }
                field("Sales RetOrd Lot Compr."; "Sales RetOrd Lot Compr.")
                {
                }
            }
            group("Purchase Return Order")
            {
                Caption = 'Purchase Return Order';
                field("PurchRetOrd Item No. Compr."; "PurchRetOrd Item No. Compr.")
                {
                }
                field("PurchRetOrd Colour Compr."; "PurchRetOrd Colour Compr.")
                {
                }
                field("PurchRetOrd Size Run Compr."; "PurchRetOrd Size Run Compr.")
                {
                }
                field("PurchRetOrd Price Compr."; "PurchRetOrd Price Compr.")
                {
                }
                field("PurchRetOrd Line Disc.%Compr."; "PurchRetOrd Line Disc.%Compr.")
                {
                }
                field("PurchRetOrd Location Compr."; "PurchRetOrd Location Compr.")
                {
                }
                field("PurchRetOrd RetReason Compr."; "PurchRetOrd RetReason Compr.")
                {
                }
                field("PurchRetOrd Lot Compr."; "PurchRetOrd Lot Compr.")
                {
                }
            }
            group("Purchase Invoice")
            {
                Caption = 'Purchase Invoice';
                field("Purch Invoice Item No. Compr."; "Purch Invoice Item No. Compr.")
                {
                }
                field("Purch Invoice Colour Compr."; "Purch Invoice Colour Compr.")
                {
                }
                field("Purch Invoice Size Run Compr."; "Purch Invoice Size Run Compr.")
                {
                }
                field("Purch Invoice Price Compr."; "Purch Invoice Price Compr.")
                {
                }
                field("Purch Invoice Order Compr."; "Purch Invoice Order Compr.")
                {
                }
                field("Purch Invoice LineDisc.%Compr."; "Purch Invoice LineDisc.%Compr.")
                {
                }
                field("Purch Invoice Lot Compr."; "Purch Invoice Lot Compr.")
                {
                }
            }
            group("Purchase Cr.Memo")
            {
                Caption = 'Purchase Cr.Memo';
                field("PurchCr.Memo Item No. Compr."; "PurchCr.Memo Item No. Compr.")
                {
                }
                field("PurchCr.Memo Colour Compr."; "PurchCr.Memo Colour Compr.")
                {
                }
                field("PurchCr.Memo Size Run Compr."; "PurchCr.Memo Size Run Compr.")
                {
                }
                field("PurchCr.Memo Price Compr."; "PurchCr.Memo Price Compr.")
                {
                }
                field("PurchCr.Memo RetShipmNo Compr."; "PurchCr.Memo RetShipmNo Compr.")
                {
                }
                field("PurchCr.Memo LineDisc.%Compr."; "PurchCr.Memo LineDisc.%Compr.")
                {
                }
                field("PurchCr.Memo RetReason Compr."; "PurchCr.Memo RetReason Compr.")
                {
                }
                field("PurchCr.Memo Lot Compr."; "PurchCr.Memo Lot Compr.")
                {
                }
            }
            group("Sales Shipment")
            {
                Caption = 'Sales Shipment';
                field("Sales Shipm. Item No. Compr."; "Sales Shipm. Item No. Compr.")
                {
                }
                field("Sales Shipm. Colour Compr."; "Sales Shipm. Colour Compr.")
                {
                }
                field("Sales Shipm. Size Run Compr."; "Sales Shipm. Size Run Compr.")
                {
                }
                field("Sales Shipm. Date Compr."; "Sales Shipm. Date Compr.")
                {
                }
                field("Sales Shipm. Location Compr."; "Sales Shipm. Location Compr.")
                {
                }
                field("Sales Shipm. Price Compr."; "Sales Shipm. Price Compr.")
                {
                }
                field("Sales Shipm. LineDisc.%Compr."; "Sales Shipm. LineDisc.%Compr.")
                {
                }
                field("Sales Shipm. Lot Compr."; "Sales Shipm. Lot Compr.")
                {
                }
            }
            group("Purchase Return Shipment")
            {
                Caption = 'Purchase Return Shipment';
                field("PurchRetShip Item No. Compr."; "PurchRetShip Item No. Compr.")
                {
                }
                field("PurchRetShip Colour Compr."; "PurchRetShip Colour Compr.")
                {
                }
                field("PurchRetShip Size Run Compr."; "PurchRetShip Size Run Compr.")
                {
                }
                field("PurchRetShip Price Compr."; "PurchRetShip Price Compr.")
                {
                }
                field("PurchRetShip Line Disc.%Compr."; "PurchRetShip Line Disc.%Compr.")
                {
                }
                field("PurchRetShip Location Compr."; "PurchRetShip Location Compr.")
                {
                }
                field("PurchRetShip RetReason Compr."; "PurchRetShip RetReason Compr.")
                {
                }
                field("PurchRetShip Lot Compr."; "PurchRetShip Lot Compr.")
                {
                }
            }
            group(Deliveryinformation)
            {
                Caption = 'Deliveryinformation';
                field("Deliv.Info Item No. Compr."; "Deliv.Info Item No. Compr.")
                {
                }
                field("Deliv.Info Colour Compr."; "Deliv.Info Colour Compr.")
                {
                }
                field("Deliv.Info Size Run Compr."; "Deliv.Info Size Run Compr.")
                {
                }
                field("Deliv.Info Price Compr."; "Deliv.Info Price Compr.")
                {
                }
                field("Deliv.Info Line Disc.%Compr."; "Deliv.Info Line Disc.%Compr.")
                {
                }
                field("Deliv.Info Location Compr."; "Deliv.Info Location Compr.")
                {
                }
                field("Deliv.Info Lot Compr."; "Deliv.Info Lot Compr.")
                {
                }
            }
            group("Picking Document")
            {
                Caption = 'Picking Document';
                field("Picking Doc. Item No. Compr."; "Picking Doc. Item No. Compr.")
                {
                }
                field("Picking Doc. Colour Compr."; "Picking Doc. Colour Compr.")
                {
                }
                field("Picking Doc. Size Run Compr."; "Picking Doc. Size Run Compr.")
                {
                }
                field("Picking Doc. Location Compr."; "Picking Doc. Location Compr.")
                {
                }
                field("Picking Doc. Lot Compr."; "Picking Doc. Lot Compr.")
                {
                }
            }
            group("Post.Whs.Ship. Delivery Note")
            {
                Caption = 'Post.Whs.Ship. Delivery Note';
                field("PostWhs. Item No. Compr."; "PostWhs. Item No. Compr.")
                {
                }
                field("PostWhs. Info Colour Compr."; "PostWhs. Info Colour Compr.")
                {
                }
                field("PostWhs. Info Size Run Compr."; "PostWhs. Info Size Run Compr.")
                {
                }
                field("PostWhs. Info Price Compr."; "PostWhs. Info Price Compr.")
                {
                }
                field("PostWhs. Info LineDisc.%Compr."; "PostWhs. Info LineDisc.%Compr.")
                {
                }
                field("PostWhs. Info Location Compr."; "PostWhs. Info Location Compr.")
                {
                }
                field("PostWhs. Source No. Compr."; "PostWhs. Source No. Compr.")
                {
                }
                field("PostWhs. Lot Compr."; "PostWhs. Lot Compr.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

