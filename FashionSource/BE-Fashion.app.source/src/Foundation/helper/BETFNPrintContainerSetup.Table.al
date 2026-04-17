/// <summary>
/// [helper]
/// Modules: 
/// </summary>
table 5079400 "BET FN Print Container Setup"
{
    Access = Public;

    Caption = 'Print Container Setup';
    DataClassification = CustomerContent;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }
        field(14; "Sales Order Item No. Compr."; Boolean)
        {
            Caption = 'Sales Order Item No. Compr.';
            ToolTip = 'Specifies the Sales Order Item No. Compr.';
        }
        field(15; "Sales Order Colour Compr."; Boolean)
        {
            Caption = 'Sales Order Colour Compr.';
            ToolTip = 'Specifies the Sales Order Colour Compr.';
        }
        field(16; "Sales Order Size Run Compr."; Boolean)
        {
            Caption = 'Sales Order Size Run Compr.';
            ToolTip = 'Specifies the Sales Order Size Run Compr.';
        }
        field(17; "Sales Order Date Compr."; Boolean)
        {
            Caption = 'Sales Order Date Compr.';
            ToolTip = 'Specifies the Sales Order Date Compr.';
        }
        field(18; "Sales Order Price Compr."; Boolean)
        {
            Caption = 'Sales Order Price Compr.';
            ToolTip = 'Specifies the Sales Order Price Compr.';
        }
        field(19; "Sales Order Line Disc.% Compr."; Boolean)
        {
            Caption = 'Sales Order Line Disc.% Compr.';
            ToolTip = 'Specifies the Sales Order Line Disc.% Compr.';
        }
        field(20; "Sales Order Location Compr."; Boolean)
        {
            Caption = 'Sales Order Location Compr.';
            ToolTip = 'Specifies the Sales Order Location Compr.';
        }
        field(21; "Sales Invoice Item No. Compr."; Boolean)
        {
            Caption = 'Sales Invoice Item No. Compr.';
            ToolTip = 'Specifies the Sales Invoice Item No. Compr.';
        }
        field(22; "Sales Invoice Colour Compr."; Boolean)
        {
            Caption = 'Sales Invoice Colour Compr.';
            ToolTip = 'Specifies the Sales Invoice Colour Compr.';
        }
        field(23; "Sales Invoice Size Run Compr."; Boolean)
        {
            Caption = 'Sales Invoice Size Run Compr.';
            ToolTip = 'Specifies the Sales Invoice Size Run Compr.';
        }
        field(24; "Sales Invoice Price Compr."; Boolean)
        {
            Caption = 'Sales Invoice Price Compr.';
            ToolTip = 'Specifies the Sales Invoice Price Compr.';
        }
        field(25; "Sales Invoice Orderno. Compr."; Boolean)
        {
            Caption = 'Sales Invoice Orderno. Compr.';
            ToolTip = 'Specifies the Sales Invoice Orderno. Compr.';
        }
        field(26; "Sales Invoice Shipm.no. Compr."; Boolean)
        {
            Caption = 'Sales Invoice Shipm.no. Compr.';
            ToolTip = 'Specifies the Sales Invoice Shipm.no. Compr.';
        }
        field(27; "Sales Invoice LineDisc.%Compr."; Boolean)
        {
            Caption = 'Sales Invoice LineDisc.%Compr.';
            ToolTip = 'Specifies the Sales Invoice LineDisc.%Compr.';
        }
        field(28; "Sales Cr.Memo Item No. Compr."; Boolean)
        {
            Caption = 'Sales Cr.Memo Item No. Compr.';
            ToolTip = 'Specifies the Sales Cr.Memo Item No. Compr.';
        }
        field(29; "Sales Cr.Memo Colour Compr."; Boolean)
        {
            Caption = 'Sales Cr.Memo Colour Compr.';
            ToolTip = 'Specifies the Sales Cr.Memo Colour Compr.';
        }
        field(30; "Sales Cr.Memo Size Run Compr."; Boolean)
        {
            Caption = 'Sales Cr.Memo Size Run Compr.';
            ToolTip = 'Specifies the Sales Cr.Memo Size Run Compr.';
        }
        field(31; "Sales Cr.Memo Price Compr."; Boolean)
        {
            Caption = 'Sales Cr.Memo Price Compr.';
            ToolTip = 'Specifies the Sales Cr.Memo Price Compr.';
        }
        field(34; "Sales Cr.Memo LineDisc.%Compr."; Boolean)
        {
            Caption = 'Sales Cr.Memo LineDisc.%Compr.';
            ToolTip = 'Specifies the Sales Cr.Memo LineDisc.%Compr.';
        }
        field(35; "Sales Cr.Memo Return Reason"; Boolean)
        {
            Caption = 'Sales Cr.Memo Return Reason';
            ToolTip = 'Specifies the Sales Cr.Memo Return Reason.';
        }
        field(36; "Sales Cr.Memo Ret. Receipt No."; Boolean)
        {
            Caption = 'Sales Cr.Memo Ret. Receipt No.';
            ToolTip = 'Specifies the Sales Cr.Memo Ret. Receipt No.';
        }
        field(37; "Purch. Order Item No. Compr."; Boolean)
        {
            Caption = 'Purch. Order Item No. Compr.';
            ToolTip = 'Specifies the Purch. Order Item No. Compr.';
        }
        field(38; "Purch. Order Colour Compr."; Boolean)
        {
            Caption = 'Purch. Order Colour Compr.';
            ToolTip = 'Specifies the Purch. Order Colour Compr.';
        }
        field(39; "Purch. Order Size Run Compr."; Boolean)
        {
            Caption = 'Purch. Order Size Run Compr.';
            ToolTip = 'Specifies the Purch. Order Size Run Compr.';
        }
        field(40; "Purch. Order Date Compr."; Boolean)
        {
            Caption = 'Purch. Order Date Compr.';
            ToolTip = 'Specifies the Purch. Order Date Compr.';
        }
        field(41; "Purch. Order Price Compr."; Boolean)
        {
            Caption = 'Purch. Order Price Compr.';
            ToolTip = 'Specifies the Purch. Order Price Compr.';
        }
        field(42; "Purch. Order Line Disc.%Compr."; Boolean)
        {
            Caption = 'Purch. Order Line Disc.%Compr.';
            ToolTip = 'Specifies the Purch. Order Line Disc.%Compr.';
        }
        field(43; "Purch. Order Location Compr."; Boolean)
        {
            Caption = 'Purch. Order Location Compr.';
            ToolTip = 'Specifies the Purch. Order Location Compr.';
        }
        field(44; "Purch. Unit of Measure"; Boolean)
        {
            Caption = 'Purch. Unit of Measure';
            ToolTip = 'Specifies the Unit of Measure of purchases.';
        }
        field(45; "Sales Order Sug. Price Compr."; Boolean)
        {
            Caption = 'Sales Order Sug. Price Compr.';
            ToolTip = 'Specifies the Sales Order Sug. Price Compr.';
        }
        field(46; "Sales RetOrd Item No. Compr."; Boolean)
        {
            Caption = 'Sales RetOrd Item No. Compr.';
            ToolTip = 'Specifies the Sales RetOrd Item No. Compr.';
        }
        field(47; "Sales RetOrd Colour Compr."; Boolean)
        {
            Caption = 'Sales RetOrd Colour Compr.';
            ToolTip = 'Specifies the Sales RetOrd Colour Compr.';
        }
        field(48; "Sales RetOrd Size Run Compr."; Boolean)
        {
            Caption = 'Sales RetOrd Size Run Compr.';
            ToolTip = 'Specifies the Sales RetOrd Size Run Compr.';
        }
        field(50; "Sales RetOrd Price Compr."; Boolean)
        {
            Caption = 'Sales RetOrd Price Compr.';
            ToolTip = 'Specifies the Sales RetOrd Price Compr.';
        }
        field(51; "Sales RetOrd Line Disc.% Com"; Boolean)
        {
            Caption = 'Sales RetOrd Line Disc.% Com';
            ToolTip = 'Specifies the Sales RetOrd Line Disc.% Com.';
        }
        field(52; "Sales RetOrd Location Compr."; Boolean)
        {
            Caption = 'Sales RetOrd Location Compr.';
            ToolTip = 'Specifies the Sales RetOrd Location Compr.';
        }
        field(53; "Sales RetOrd Return Reason Com"; Boolean)
        {
            Caption = 'Sales RetOrd Return Reason Com';
            ToolTip = 'Specifies the Sales RetOrd Return Reason Com.';
        }
        field(54; "PurchRetOrd Item No. Compr."; Boolean)
        {
            Caption = 'PurchRetOrd Item No. Compr.';
            ToolTip = 'Specifies the PurchRetOrd Item No. Compr.';
        }
        field(55; "PurchRetOrd Colour Compr."; Boolean)
        {
            Caption = 'PurchRetOrd Colour Compr.';
            ToolTip = 'Specifies the PurchRetOrd Colour Compr.';
        }
        field(56; "PurchRetOrd Size Run Compr."; Boolean)
        {
            Caption = 'PurchRetOrd Size Run Compr.';
            ToolTip = 'Specifies the PurchRetOrd Size Run Compr.';
        }
        field(58; "PurchRetOrd Price Compr."; Boolean)
        {
            Caption = 'PurchRetOrd Price Compr.';
            ToolTip = 'Specifies the PurchRetOrd Price Compr.';
        }
        field(59; "PurchRetOrd Line Disc.%Compr."; Boolean)
        {
            Caption = 'PurchRetOrd Line Disc.%Compr.';
            ToolTip = 'Specifies the PurchRetOrd Line Disc.%Compr.';
        }
        field(60; "PurchRetOrd Location Compr."; Boolean)
        {
            Caption = 'PurchRetOrd Location Compr.';
            ToolTip = 'Specifies the PurchRetOrd Location Compr.';
        }
        field(61; "PurchRetOrd RetReason Compr."; Boolean)
        {
            Caption = 'PurchRetOrd RetReason Compr.';
            ToolTip = 'Specifies the PurchRetOrd RetReason Compr.';
        }
        field(62; "Purch Invoice Item No. Compr."; Boolean)
        {
            Caption = 'Purch Invoice Item No. Compr.';
            ToolTip = 'Specifies the Purch Invoice Item No. Compr.';
        }
        field(63; "Purch Invoice Colour Compr."; Boolean)
        {
            Caption = 'Purch Invoice Colour Compr.';
            ToolTip = 'Specifies the Purch Invoice Colour Compr.';
        }
        field(64; "Purch Invoice Size Run Compr."; Boolean)
        {
            Caption = 'Purch Invoice Size Run Compr.';
            ToolTip = 'Specifies the Purch Invoice Size Run Compr.';
        }
        field(65; "Purch Invoice Price Compr."; Boolean)
        {
            Caption = 'Purch Invoice Price Compr.';
            ToolTip = 'Specifies the Purch Invoice Price Compr.';
        }
        field(66; "Purch Invoice Order Compr."; Boolean)
        {
            Caption = 'Purch Invoice Order Compr.';
            ToolTip = 'Specifies the Purch Invoice Order Compr.';
        }
        field(67; "Purch Invoice LineDisc.%Compr."; Boolean)
        {
            Caption = 'Purch Invoice LineDisc.%Compr.';
            ToolTip = 'Specifies the Purch Invoice LineDisc.%Compr.';
        }
        field(68; "PurchCr.Memo Item No. Compr."; Boolean)
        {
            Caption = 'PurchCr.Memo Item No. Compr.';
            ToolTip = 'Specifies the PurchCr.Memo Item No. Compr.';
        }
        field(69; "PurchCr.Memo Colour Compr."; Boolean)
        {
            Caption = 'PurchCr.Memo Colour Compr.';
            ToolTip = 'Specifies the PurchCr.Memo Colour Compr.';
        }
        field(70; "PurchCr.Memo Size Run Compr."; Boolean)
        {
            Caption = 'PurchCr.Memo Size Run Compr.';
            ToolTip = 'Specifies the PurchCr.Memo Size Run Compr.';
        }
        field(71; "PurchCr.Memo Price Compr."; Boolean)
        {
            Caption = 'PurchCr.Memo Price Compr.';
            ToolTip = 'Specifies the PurchCr.Memo Price Compr.';
        }
        field(72; "PurchCr.Memo RetShipmNo Compr."; Boolean)
        {
            Caption = 'PurchCr.Memo RetShipmNo Compr.';
            ToolTip = 'Specifies the PurchCr.Memo RetShipmNo Compr.';
        }
        field(73; "PurchCr.Memo LineDisc.%Compr."; Boolean)
        {
            Caption = 'PurchCr.Memo LineDisc.%Compr.';
            ToolTip = 'Specifies the PurchCr.Memo LineDisc.%Compr.';
        }
        field(74; "PurchCr.Memo RetReason Compr."; Boolean)
        {
            Caption = 'PurchCr.Memo RetReason Compr.';
            ToolTip = 'Specifies the PurchCr.Memo RetReason Compr.';
        }
        field(75; "Sales Shipm. Item No. Compr."; Boolean)
        {
            Caption = 'Sales Shipm. Item No. Compr.';
            ToolTip = 'Specifies the Sales Shipm. Item No. Compr.';
        }
        field(76; "Sales Shipm. Colour Compr."; Boolean)
        {
            Caption = 'Sales Shipm. Colour Compr.';
            ToolTip = 'Specifies the Sales Shipm. Colour Compr.';
        }
        field(77; "Sales Shipm. Size Run Compr."; Boolean)
        {
            Caption = 'Sales Shipm. Size Run Compr.';
            ToolTip = 'Specifies the Sales Shipm. Size Run Compr.';
        }
        field(78; "Sales Shipm. Date Compr."; Boolean)
        {
            Caption = 'Sales Shipm. Date Compr.';
            ToolTip = 'Specifies the Sales Shipm. Date Compr.';
        }
        field(79; "Sales Shipm. Location Compr."; Boolean)
        {
            Caption = 'Sales Shipm. Location Compr.';
            ToolTip = 'Specifies the Sales Shipm. Location Compr.';
        }
        field(80; "Sales Shipm. Price Compr."; Boolean)
        {
            Caption = 'Sales Shipm. Price Compr.';
            ToolTip = 'Specifies the Sales Shipm. Price Compr.';
        }
        field(81; "Sales Shipm. LineDisc.%Compr."; Boolean)
        {
            Caption = 'Sales Shipm. LineDisc.%Compr.';
            ToolTip = 'Specifies the Sales Shipm. LineDisc.%Compr.';
        }
        field(82; "PurchRetShip Item No. Compr."; Boolean)
        {
            Caption = 'PurchRetShip Item No. Compr.';
            ToolTip = 'Specifies the PurchRetShip Item No. Compr.';
        }
        field(83; "PurchRetShip Colour Compr."; Boolean)
        {
            Caption = 'PurchRetShip Colour Compr.';
            ToolTip = 'Specifies the PurchRetShip Colour Compr.';
        }
        field(84; "PurchRetShip Size Run Compr."; Boolean)
        {
            Caption = 'PurchRetShip Size Run Compr.';
            ToolTip = 'Specifies the PurchRetShip Size Run Compr.';
        }
        field(85; "PurchRetShip Price Compr."; Boolean)
        {
            Caption = 'PurchRetShip Price Compr.';
            ToolTip = 'Specifies the PurchRetShip Price Compr.';
        }
        field(86; "PurchRetShip Line Disc.%Compr."; Boolean)
        {
            Caption = 'PurchRetShip Line Disc.%Compr.';
            ToolTip = 'Specifies the PurchRetShip Line Disc.%Compr.';
        }
        field(87; "PurchRetShip Location Compr."; Boolean)
        {
            Caption = 'PurchRetShip Location Compr.';
            ToolTip = 'Specifies the PurchRetShip Location Compr.';
        }
        field(88; "PurchRetShip RetReason Compr."; Boolean)
        {
            Caption = 'PurchRetShip RetReason Compr.';
            ToolTip = 'Specifies the PurchRetShip RetReason Compr.';
        }
        field(89; "Deliv.Info Item No. Compr."; Boolean)
        {
            Caption = 'Deliv.Info Item No. Compr.';
            ToolTip = 'Specifies the Deliv.Info Item No. Compr.';
        }
        field(90; "Deliv.Info Colour Compr."; Boolean)
        {
            Caption = 'Deliv.Info Colour Compr.';
            ToolTip = 'Specifies the Deliv.Info Colour Compr.';
        }
        field(91; "Deliv.Info Size Run Compr."; Boolean)
        {
            Caption = 'Deliv.Info Size Run Compr.';
            ToolTip = 'Specifies the Deliv.Info Size Run Compr.';
        }
        field(92; "Deliv.Info Price Compr."; Boolean)
        {
            Caption = 'Deliv.Info Price Compr.';
            ToolTip = 'Specifies the Deliv.Info Price Compr.';
        }
        field(93; "Deliv.Info Line Disc.%Compr."; Boolean)
        {
            Caption = 'Deliv.Info Line Disc.%Compr.';
            ToolTip = 'Specifies the Deliv.Info Line Disc.%Compr.';
        }
        field(94; "Deliv.Info Location Compr."; Boolean)
        {
            Caption = 'Deliv.Info Location Compr.';
            ToolTip = 'Specifies the Deliv.Info Location Compr.';
        }
        field(95; "Picking Doc. Item No. Compr."; Boolean)
        {
            Caption = 'Picking Doc. Item No. Compr.';
            ToolTip = 'Specifies the Picking Doc. Item No. Compr.';
        }
        field(96; "Picking Doc. Colour Compr."; Boolean)
        {
            Caption = 'Picking Doc. Colour Compr.';
            ToolTip = 'Specifies the Picking Doc. Colour Compr.';
        }
        field(97; "Picking Doc. Size Run Compr."; Boolean)
        {
            Caption = 'Picking Doc. Size Run Compr.';
            ToolTip = 'Specifies the Picking Doc. Size Run Compr.';
        }
        field(98; "Picking Doc. Location Compr."; Boolean)
        {
            Caption = 'Picking Doc. Location Compr.';
            ToolTip = 'Specifies the Picking Doc. Location Compr.';
        }
        field(99; "PostWhs. Item No. Compr."; Boolean)
        {
            Caption = 'PostWhs. Item No. Compr.';
            ToolTip = 'Specifies the Posted Warehouse Item No. Compr.';
        }
        field(100; "PostWhs. Info Colour Compr."; Boolean)
        {
            Caption = 'PostWhs. Info Colour Compr.';
            ToolTip = 'Specifies the Posted Warehouse Receipt Info Colour Compr.';
        }
        field(101; "PostWhs. Info Size Run Compr."; Boolean)
        {
            Caption = 'PostWhs. Info Size Run Compr.';
            ToolTip = 'Specifies the Posted Warehouse Info Size Run Compr.';
        }
        field(102; "PostWhs. Info Price Compr."; Boolean)
        {
            Caption = 'PostWhs. Info Price Compr.';
            ToolTip = 'Specifies the Posted Warehouse Info Price Compr.';
        }
        field(103; "PostWhs. Info LineDisc.%Compr."; Boolean)
        {
            Caption = 'PostWhs. Info LineDisc.%Compr.';
            ToolTip = 'Specifies the Posted Warehouse Info LineDisc.%Compr.';
        }
        field(104; "PostWhs. Info Location Compr."; Boolean)
        {
            Caption = 'PostWhs. Info Location Compr.';
            ToolTip = 'Specifies the Posted Warehouse Info Location Compr.';
        }
        field(105; "PostWhs. Source No. Compr."; Boolean)
        {
            Caption = 'PostWhs. Source No. Compr.';
            ToolTip = 'Specifies the Posted Warehouse Source No. Compr.';
        }
        field(106; "Purch. Order Lot Compr."; Boolean)
        {
            Caption = 'Purch. Order Lot Compr.';
            ToolTip = 'Specifies the Purch. Order Lot Compr.';
        }
        field(107; "Sales Order Lot Compr."; Boolean)
        {
            Caption = 'Sales Order Lot Compr.';
            ToolTip = 'Specifies the Sales Order Lot Compr.';
        }
        field(108; "Sales Invoice Lot Compr."; Boolean)
        {
            Caption = 'Sales Invoice Lot Compr.';
            ToolTip = 'Specifies the Sales Invoice Lot Compr.';
        }
        field(109; "Sales Cr. Memo Lot Compr."; Boolean)
        {
            Caption = 'Sales Credit Memo Lot Compr.';
            ToolTip = 'Specifies the Sales Cr. Memo Lot Compr.';
        }
        field(110; "Sales RetOrd Lot Compr."; Boolean)
        {
            Caption = 'Sales RetOrd Lot Compr.';
            ToolTip = 'Specifies the Sales RetOrd Lot Compr.';
        }
        field(111; "PurchRetOrd Lot Compr."; Boolean)
        {
            Caption = 'PurchRetOrd Lot Compr.';
            ToolTip = 'Specifies the PurchRetOrd Lot Compr.';
        }
        field(112; "Purch Invoice Lot Compr."; Boolean)
        {
            Caption = 'Purch Invoice Lot Compr.';
            ToolTip = 'Specifies the Purch Invoice Lot Compr.';
        }
        field(113; "PurchCr.Memo Lot Compr."; Boolean)
        {
            Caption = 'PurchCr.Memo Lot Compr.';
            ToolTip = 'Specifies the PurchCr.Memo Lot Compr.';
        }
        field(114; "Sales Shipm. Lot Compr."; Boolean)
        {
            Caption = 'Sales Shipm. Lot Compr.';
            ToolTip = 'Specifies the Sales Shipm. Lot Compr.';
        }
        field(115; "PurchRetShip Lot Compr."; Boolean)
        {
            Caption = 'PurchRetShip Lot Compr.';
            ToolTip = 'Specifies the PurchRetShip Lot Compr.';
        }
        field(116; "Deliv.Info Lot Compr."; Boolean)
        {
            Caption = 'Deliv.Info Lot Compr.';
            ToolTip = 'Specifies the Deliv.Info Lot Compr.';
        }
        field(117; "Picking Doc. Lot Compr."; Boolean)
        {
            Caption = 'Picking Doc. Lot Compr.';
            ToolTip = 'Specifies the Picking Doc. Lot Compr.';
        }
        field(118; "PostWhs. Lot Compr."; Boolean)
        {
            Caption = 'PostWhs. Lot Compr.';
            ToolTip = 'Specifies the Posted Warehouse Lot Compr.';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

