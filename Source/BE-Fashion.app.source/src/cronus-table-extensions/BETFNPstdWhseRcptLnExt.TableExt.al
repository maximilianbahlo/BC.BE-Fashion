/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407876 "BET FN Pstd Whse Rcpt Ln Ext" extends "Posted Whse. Receipt Line"
{
    // Fashion IC,KONSI
    // 
    // BEDAV LT 26.03.15 Artikel Nr. 2
    // BEDAV SF 27.03.15 new fields 5079307..5079308
    // BEDAV LT 11.08.15 Field 5079309
    // BEDAV LT 28.08.15 "Order No." TableRelation korrigiert
    // BEDAV USC 15.10.15 + 05.11.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 18.05.16 Posted Source Document erw. um Avis
    // BEDAV SF 27.05.16 new fields 5079400..5079401 QS
    // 
    // beterna MTH 15.02.17 Feld 5079214 "Statistic Colour Code"
    // beterna KWE 10.12.2019 - OnDelete um IsWhseRcptDeletionAllowed erweitert

    fields
    {
        field(5079202; "BET FN Purchase Ord Outstd Qty"; Decimal)
        {

            CalcFormula = Sum("Purchase Line"."Outstanding Quantity" WHERE("Document Type" = CONST(Order),
                                                                            "Document No." = FIELD("Source No."),
                                                                            "Line No." = FIELD("Source Line No.")));
            Caption = 'Purch. Order Outst. Qty.';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079214; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN beterna MTH 15.02.17';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = "BET FN EAN".Code WHERE("Item No." = FIELD("Item No."),
                                            "Colour Code" = FIELD("BET FN Colour"),
                                            "Size Run" = FIELD("BET FN Size Run"),
                                            Size = FIELD("BET FN Size"));
        }
        field(5079291; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Description = 'FN';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = true;
        }
        field(5079292; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'FN';
        }
        field(5079293; "BET FN Change Outstanding Qty"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Outstanding Qty';
            Description = 'FN';
        }
        field(5079294; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
        }
        field(5079295; "BET FN Direct Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Direct Unit Cost';
            Description = 'FN';
            Editable = false;
        }
        field(5079296; "BET FN Line Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            MaxValue = 100;
            MinValue = 0;
        }
        field(5079297; "BET FN Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            Description = 'FN';
            Editable = false;
        }
        field(5079298; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079299; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            Editable = false;
            TableRelation = Currency;
        }
        field(5079302; "BET FN Quantity To Rc Part QM"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. to Receive Part QM';
            DecimalPlaces = 0 : 2;
            Description = 'FN';
        }
        field(5079303; "BET FN Quantity To Rcd Part QM"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. to Received Part QM';
            DecimalPlaces = 0 : 2;
            Description = 'FN';
        }
        field(5079306; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN';
            Editable = false;

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then;
            end;
        }
        field(5079307; "BET FN Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No.';
            Description = 'FN';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079308; "BET FN Order Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Line No.';
            Description = 'FN';
        }
        field(5079309; "BET FN Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
            Description = 'FN';
            Editable = false;
        }
        field(5079395; "BET FN Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Description = 'FN USC 05.11.15';
            Editable = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" WHERE("Vendor No." = FIELD("BET FN Vendor No"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5079396; "BET FN Vendor Colour Desc"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            Description = 'FN USC 05.11.15';
        }
        field(5079400; "BET FN Quality Check Doc Crtd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Doc. Created';
            Description = 'BEDAV SF 27.05.16 QS';
        }
        field(5079401; "BET FN Quality Check Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Doc. No.';
            Description = 'BEDAV SF 27.05.16 QS';
            TableRelation = "BET FN Quality Check Header";
        }
        field(5232600; "BET FN Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232601; "BET FN Shipment Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5232602; "BET FN Posted Source Doc FN"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Source Document FN';
            OptionCaption = ' ,Posted Advice';
            OptionMembers = " ","Posted Advice";
        }
        field(5232603; "BET FN Source Document Fashion"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document FN';
            Editable = false;
            OptionCaption = ',Advice';
            OptionMembers = ,Advice;
        }
    }

    trigger OnBeforeDelete()
    var
        PostWhseDelete: Codeunit "BET FN Post Whse Delete";
    begin
        PostWhseDelete.IsWhseRcptDeletionAllowed("Posting Date");
    end;
}
