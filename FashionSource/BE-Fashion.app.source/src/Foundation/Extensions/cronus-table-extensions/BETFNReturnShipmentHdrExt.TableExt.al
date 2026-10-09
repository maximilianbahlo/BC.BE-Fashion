/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232561 "BET FN Return Shipment Hdr Ext" extends "Return Shipment Header"
{
    // [intercompany]
    // CZ 24.05.16 Felder 5079440..5079445

    fields
    {
        field(5079228; "BET FN Vendor Invoice No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Invoice No.';
        }
        field(5079229; "BET FN Warehouse Receipt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            ToolTip = 'Specifies the Whse. Receipt No.';
        }
        field(5079231; "BET FN Direct Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Order';
        }
        field(5079232; "BET FN Attached To Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order No.';
            Editable = false;
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(5079255; "BET FN Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier Condition';
            TableRelation = "BET FN Supplier Condition".Code where("Source No." = field("Buy-from Vendor No."),
                                                             Type = const(Vendor));
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079257; "BET FN Discount Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Type';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
        }
        field(5079258; "BET FN Discount 1 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Discount %';
            DecimalPlaces = 1 : 1;
        }
        field(5079259; "BET FN Discount 2 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Discount %';
            DecimalPlaces = 1 : 1;
        }
        field(5079260; "BET FN Discount 3 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Discount %';
            DecimalPlaces = 1 : 1;
        }
        field(5079261; "BET FN Discount 4 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Discount %';
            DecimalPlaces = 1 : 1;
        }
        field(5079262; "BET FN Discount 5 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Discount %';
            DecimalPlaces = 1 : 1;
        }
        field(5079263; "BET FN Whole Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Whole Discount %';
            DecimalPlaces = 1 : 3;
        }
        field(5079264; "BET FN Value Date Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Days';
            ObsoleteState = Pending;
            ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
            ObsoleteTag = '28.4';
        }
        field(5079265; "BET FN Value Date Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Date';
            ObsoleteState = Pending;
            ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
            ObsoleteTag = '28.4';
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
        }
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ',Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079451; "BET FN Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
        }
        field(5079454; "BET FN Created From Advice No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice No.';
        }
        field(5079483; "BET FN Pick To Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pick To Cr. Memo';
            ToolTip = 'Specifies if document is selected for the Credit Memo.';
        }
        field(5079484; "BET FN Quantity Rcd Not Invd"; Decimal)
        {

            CalcFormula = sum("Purch. Rcpt. Line"."Qty. Rcd. Not Invoiced" where("Document No." = field("No."),
                                                                                  Type = const(Item)));
            Caption = 'Return Qty. Shipped Not Invd.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity that is received but not invoiced.';
            ObsoleteReason = '#35122 Field will be replaced by 5079200; "BET FN Quantity Rcd Not Inv"';
            ObsoleteState = Removed;
            ObsoleteTag = '25.2';
        }
        field(5079485; "BET FN Quantity In Invoice"; Decimal)
        {

            CalcFormula = sum("Purch. Rcpt. Line".Quantity where("Document No." = field("No."),
                                                                  Type = const(Item)));
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity that is alreade contained in an invoice.';
            ObsoleteReason = '#35122 Field will be replaced by 5079201; "BET FN Quantity In Inv"';
            ObsoleteState = Removed;
            ObsoleteTag = '25.2';
        }
        field(5079490; "BET FN Vendor Shipment No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Shipment No.';
            ToolTip = 'Specifies the Vendor Shipment No.';
        }
        field(5079493; "BET FN Source Type"; Integer)
        {
            Caption = 'Source Type';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5079494; "BET FN Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5079495; "BET FN Source No"; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5079200; "BET FN Quantity Rcd Not Inv"; Decimal)
        {
            Caption = 'Quantity Rcd Not Inv';
            CalcFormula = sum("Return Shipment Line"."Return Qty. Shipped Not Invd." where("Document No." = field("No."),
                                                                                  Type = const(Item)));
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity that is shipped but not invoiced.';
        }
        field(5079201; "BET FN Quantity In Inv"; Decimal)
        {
            Caption = 'Quantity In Inv';
            CalcFormula = sum("Return Shipment Line"."BET FN Quantity In Cr Memo" where("Document No." = field("No."),
                                                                  Type = const(Item)));
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity in cr. memo';
        }
        #region [intercompany]
        field(5232600; "BET FN Intercompany Dest Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Dest Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
        }
        field(5232602; "BET FN Intercompany Dest No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
        }
        field(5232603; "BET FN Crtd Frm ICInbx Transac"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from IC Inbox Trans.';
        }
        field(5232609; "BET FN Buying Frm IC Ptnr Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from IC Partner Code';
            Editable = false;
            TableRelation = "IC Partner";
        }
        #endregion [intercompany]
        #region [ic-drop-shipping]
        field(5232606; "BET FN IC Drop Shipping"; Boolean)
        {
            Caption = 'IC Drop Shipping';
            DataClassification = CustomerContent;
        }
        #endregion [ic-drop-shipping]

        field(5079227; "BET FN Comp. Prov. Finished"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Component Providing Finished';
            ToolTip = 'Specifies whether the component providing is finished.';
            Editable = false;
        }
    }
}
