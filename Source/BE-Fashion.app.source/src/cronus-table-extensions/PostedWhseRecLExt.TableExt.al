/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407876 "Posted Whse. Rec. L. Ext" extends "Posted Whse. Receipt Line"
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
        field(5079202; "Purch. Order Outst. Qty."; Decimal)
        {

            CalcFormula = Sum ("Purchase Line"."Outstanding Quantity" WHERE("Document Type" = CONST(Order),
                                                                            "Document No." = FIELD("Source No."),
                                                                            "Line No." = FIELD("Source Line No.")));
            Caption = 'Purch. Order Outst. Qty.';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5079214; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN beterna MTH 15.02.17';
            TableRelation = "Statistic Colour";
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = EAN.Code WHERE("Item No." = FIELD("Item No."),
                                            "Colour Code" = FIELD(Colour),
                                            "Size Run" = FIELD("Size Run"),
                                            Size = FIELD(Size));
        }
        field(5079291; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Description = 'FN';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = true;
        }
        field(5079292; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'FN';
        }
        field(5079293; "Change Outstanding Qty"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Outstanding Qty';
            Description = 'FN';
        }
        field(5079294; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
        }
        field(5079295; "Direct Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Direct Unit Cost';
            Description = 'FN';
            Editable = false;
        }
        field(5079296; "Line Discount %"; Decimal)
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
        field(5079297; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            Description = 'FN';
            Editable = false;
        }
        field(5079298; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079299; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            Editable = false;
            TableRelation = Currency;
        }
        field(5079302; "Qty. to Receive Part QM"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. to Receive Part QM';
            DecimalPlaces = 0 : 2;
            Description = 'FN';
        }
        field(5079303; "Qty. to Received Part QM"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. to Received Part QM';
            DecimalPlaces = 0 : 2;
            Description = 'FN';
        }
        field(5079306; "Item No. 2"; Code[20])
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
        field(5079307; "Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No.';
            Description = 'FN';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079308; "Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Line No.';
            Description = 'FN';
        }
        field(5079309; "Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
            Description = 'FN';
            Editable = false;
        }
        field(5079395; "Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Description = 'FN USC 05.11.15';
            Editable = true;
            TableRelation = "Vendor Colour"."Vendor Colour Code" WHERE("Vendor No." = FIELD("Vendor No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5079396; "Vendor Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            Description = 'FN USC 05.11.15';
        }
        field(5079400; "Quality Check Doc. Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Doc. Created';
            Description = 'BEDAV SF 27.05.16 QS';
        }
        field(5079401; "Quality Check Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Doc. No.';
            Description = 'BEDAV SF 27.05.16 QS';
            TableRelation = "Quality Check Header";
        }
        field(5232600; "Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232601; "Shipment Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5232602; "Posted Source Document FN"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Source Document FN';
            OptionCaption = ' ,Posted Advice';
            OptionMembers = " ","Posted Advice";
        }
        field(5232603; "Source Document FN"; Option)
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
        PostWhseDelete: Codeunit "PostWhse-Delete";
    begin
        PostWhseDelete.IsWhseRcptDeletionAllowed("Posting Date");
    end;
}
