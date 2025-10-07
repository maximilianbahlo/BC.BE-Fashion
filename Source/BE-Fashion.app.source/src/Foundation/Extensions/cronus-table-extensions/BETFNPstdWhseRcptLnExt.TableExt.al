/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407876 "BET FN Pstd Whse Rcpt Ln Ext" extends "Posted Whse. Receipt Line"
{
    // [intercompany],[consignment]
    // 
    // 

    fields
    {
        field(5079202; "BET FN Purchase Ord Outstd Qty"; Decimal)
        {

            CalcFormula = sum("Purchase Line"."Outstanding Quantity" where("Document Type" = const(Order),
                                                                            "Document No." = field("Source No."),
                                                                            "Line No." = field("Source Line No.")));
            Caption = 'Purch. Order Outst. Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(5079214; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."),
                                            "Colour Code" = field("BET FN Colour"),
                                            "Size Run" = field("BET FN Size Run"),
                                            Size = field("BET FN Size"));
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Item No." = field("Item No."),
                                            "BET FN Colour" = field("BET FN Colour"),
                                            "BET FN Size Run" = field("BET FN Size Run"),
                                            "BET FN Size" = field("BET FN Size"),
                                            "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the EAN Code.';
        }
        field(5079291; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = true;
        }
        field(5079292; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            ObsoleteState = Removed;
            ObsoleteReason = '#29271 Removed - field will be replaced with field BET FN Vendor Item No 50';
            ObsoleteTag = '23.1';
        }
        field(5079310; "BET FN Vendor Item No 50"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(5079293; "BET FN Change Outstanding Qty"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Outstanding Qty';
            ObsoleteState = Removed;
            ObsoleteReason = 'replaced by Cronus over-receipt module';
            ObsoleteTag = '24.0';
        }
        field(5079294; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079295; "BET FN Direct Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Direct Unit Cost';
            Editable = false;
            ToolTip = 'Specifies the Direct Unit Cost.';
        }
        field(5079296; "BET FN Line Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            Editable = false;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the Line Discount %.';
        }
        field(5079297; "BET FN Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            Editable = false;
            ToolTip = 'Specifies the Amount.';
        }
        field(5079298; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(5079299; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;
        }
        field(5079302; "BET FN Quantity To Rc Part QM"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. to Receive Part QM';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the "Qty. to Receive Part QM".';
        }
        field(5079303; "BET FN Quantity To Rcd Part QM"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. to Received Part QM';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the "Qty. to Received Part QM".';
        }
        field(5079306; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Editable = false;
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                Item_LT.Get("Item No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                if Page.RunModal(0, Item_LT) = Action::LookupOK then;
            end;
        }
        field(5079307; "BET FN Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(5079308; "BET FN Order Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Line No.';
        }
        field(5079309; "BET FN Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
            Editable = false;
        }
        field(5079395; "BET FN Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Editable = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" where("Vendor No." = field("BET FN Vendor No"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5079396; "BET FN Vendor Colour Desc"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
        }
        #region [package-preacquisition]
        field(5079397; "BET FN Whse. Rcpt. Freight No."; Code[20])
        {
            Caption = 'Whse. Receipt Freight No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Whse. Rcpt. Freight H.";
        }
        #endregion [package-preacquisition]
        #region [quality-check]
        field(5079400; "BET FN Quality Check Doc Crtd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Doc. Created';
        }
        field(5079401; "BET FN Quality Check Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Doc. No.';
            TableRelation = "BET FN Quality Check Header";
        }
        #endregion [quality-check]
        #region [intercompany]
        field(5232600; "BET FN Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            Editable = false;
        }
        field(5232601; "BET FN Shipment Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Line No.';
            Editable = false;
        }
        #endregion [intercompany]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        #endregion [consignment]
    }

    trigger OnBeforeDelete()
    var
        PostWhseDelete: Codeunit "BET FN Post Whse Delete";
    begin
        PostWhseDelete.IsWhseRcptDeletionAllowed("Posting Date");
    end;
}
