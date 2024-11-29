/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232566 "BET FN Purchase Rcpt Hdr Ext" extends "Purch. Rcpt. Header"
{
    // Fashion [edi],[intercompany],KBS,[nos],OV
    // 
    // BEDAV USC 30.07.14 - neue Felder 5079490..5079492
    // BEDAV USC 18.11.14 - Feld "Quantity in Invoice" CalcFormula korrigiert
    // BEDAV SF 22.02.16 - new fields 5079202..5079203
    // BEDAV CZ 24.05.16 - EDI Felder 5079440..5079445 entfernt
    // BEDAV USC 29.12.16 - Feld "Vendor Invoice No." Code20=>Code35 (#798)
    // FN beterna FD 09.03.17  - #867 Agentur-/Werkverwaltung
    //                         - Neue Felder 5407710..5407720
    // FN beterna FD 23.05.17  - Felder aus Agentur-/Werkverwaltung ausgelagert und hier auf FlowField umgestellt
    // beterna MTH 25.07.18 KBS Feld 5407832"Comp. Prov. Document No."
    // beterna TK 13.06.19 #970 Discount % Felder auf 1:2 und Gesamtrabatt % auf 1:5 geändert
    // beterna CLI 09.07.2019 #1310 Felder 5079493..5079495 eingefügt
    // beterna KWE 10.12.2019 - OnDelete um IsDocumentDeletionAllowed erweitert

    fields
    {
        field(5079202; "BET FN Amount LCY"; Decimal)
        {

            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = sum("Purch. Rcpt. Line"."BET FN Amount LCY" where("Document No." = field("No.")));
            Caption = 'Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(5079203; "BET FN Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = sum("Purch. Rcpt. Line"."BET FN Amount" where("Document No." = field("No.")));
            Caption = 'Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Amount.';
        }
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
            Caption = 'Attached to Order';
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
            DecimalPlaces = 1 : 2;
        }
        field(5079259; "BET FN Discount 2 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Discount %';
            DecimalPlaces = 1 : 2;
        }
        field(5079260; "BET FN Discount 3 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Discount %';
            DecimalPlaces = 1 : 2;
        }
        field(5079261; "BET FN Discount 4 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Discount %';
            DecimalPlaces = 1 : 2;
        }
        field(5079262; "BET FN Discount 5 Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Discount %';
            DecimalPlaces = 1 : 2;
        }
        field(5079263; "BET FN Total Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Disount %';
            DecimalPlaces = 1 : 5;
        }
        field(5079264; "BET FN Value Date Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Value Date Days';
        }
        field(5079265; "BET FN Value Date Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Value Date';
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
        }
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ',Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
            ObsoleteState = Pending;
            ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
            ObsoleteTag = '22.4';
        }
        #region [nos]
        field(5079367; "BET FN Replenishment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment No.';
            Editable = false;
        }
        field(5079368; "BET FN No Of Order"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Order';
            Editable = false;
        }
        field(5079369; "BET FN NOS Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Order';
            Editable = false;
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        #endregion [nos]
        #region [edi]
        field(5079445; "BET FN EDI Order No Vendor"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Order No. Vendor';
        }
        field(5079446; "BET FN EDI Number Order Vfyn"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Number Order Verification';
        }
        #endregion [edi]
        field(5079449; "BET FN Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(5079450; "BET FN Shipping Agt Serv Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("BET FN Shipping Agent Code"));
        }
        field(5079451; "BET FN Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
        }
        field(5079482; "BET FN Received Not Invoiced"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Not Invoiced';
            Editable = false;
            ToolTip = 'Specifies if the line is received but not invoiced.';
        }
        field(5079483; "BET FN Pick To Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pick To Invoice';
            ToolTip = 'Specifies if document is selected for the invoice.';
        }
        field(5079484; "BET FN Quantity Rcd Not Invd"; Decimal)
        {

            CalcFormula = sum("Purch. Rcpt. Line"."Qty. Rcd. Not Invoiced" where("Document No." = field("No."),
                                                                                  Type = const(Item)));
            Caption = 'Qty. Rcd. Not Invoiced';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity that is received but not invoiced.';
        }
        field(5079485; "BET FN Quantity In Invoice"; Decimal)
        {

            CalcFormula = sum("Purch. Rcpt. Line"."BET FN Quantity In Invoice" where("Document No." = field("No."),
                                                                               Type = const(Item)));
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity that is alreade contained in an invoice.';
        }
        field(5079490; "BET FN Payment Terms Desc"; Text[100])
        {

            CalcFormula = lookup("Payment Terms".Description where(Code = field("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Payment Terms Description.';
        }
        field(5079491; "BET FN Shipment Method Desc"; Text[100])
        {
            CalcFormula = lookup("Shipment Method".Description where(Code = field("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Shipment Method Description.';
        }
        field(5079492; "BET FN Payment Method Desc"; Text[100])
        {

            CalcFormula = lookup("Payment Method".Description where(Code = field("Payment Method Code")));
            Caption = 'Payment Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Payment Method Description.';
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
        #region [intercompany]
        field(5232600; "BET FN Intercompany Dest Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            Editable = false;
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Dest Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            Editable = false;
        }
        field(5232602; "BET FN Intercompany Dest No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            Editable = false;
        }
        #endregion [intercompany]
        #region [ic-drop-shipping]
        field(5232606; "BET FN IC Drop Shipping"; Boolean)
        {
            Caption = 'IC Drop Shipping';
            DataClassification = CustomerContent;
        }
        #endregion [ic-drop-shipping]
        field(5232711; "BET FN Order Proposal No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Editable = false;
            TableRelation = "BET FN Order Proposal Header"."No.";
        }
        field(5407710; "BET FN Agency No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency No.';
            TableRelation = "BET FN Agencies Assigned"."Agency No." where("Vendor No." = field("Buy-from Vendor No."));
        }
        field(5407719; "BET FN Factory No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory No.';
            TableRelation = "BET FN Factories Assigned"."Factory No." where("Vendor No." = field("Buy-from Vendor No."));
        }
        #region FN KBS 
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {
            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        #endregion FN KBS
        field(5407711; "BET FN Agency Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Name';
        }
        field(5407712; "BET FN Agency Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Name 2';
        }
        field(5407713; "BET FN Agency Address"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Address';
        }
        field(5407714; "BET FN Agency Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Address 2';
        }
        field(5407715; "BET FN Agency City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency City';
            TableRelation = if ("BET FN Agency Country Rgn Code" = const('')) "Post Code".City
            else
            if ("BET FN Agency Country Rgn Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("BET FN Agency Country Rgn Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407716; "BET FN Agency Posting Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Post Code';
            TableRelation = if ("BET FN Agency Country Rgn Code" = const('')) "Post Code"
            else
            if ("BET FN Agency Country Rgn Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("BET FN Agency Country Rgn Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407717; "BET FN Agency County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency County';
        }
        field(5407718; "BET FN Agency Country Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Country Region Code';
        }
        field(5407720; "BET FN Factory Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory Name';
        }
    }

    trigger OnBeforeDelete()
    var
        PostPurchDelete: Codeunit "PostPurch-Delete";
    begin
        PostPurchDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
