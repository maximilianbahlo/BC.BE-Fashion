/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407563 "BET FN WS Document Line Arch"
{
    // [be-commerce]
    // BEDAV SF 07.09.15 new fields 115,116,1015,1016
    // BEDAV SF 16.02.16 new field 1017, 117

    Caption = 'Webshop Document Line Arch.';
    DrillDownPageID = "BET FN WS Documents Lines Arch";
    LookupPageID = "BET FN WS Documents Lines Arch";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN WS Document Header Arch"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(4; "Error Text"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
        }
        field(6; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
        }
        field(17; Warning; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Warning';
        }
        field(20; "Sales Location Code Webshop"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Location Code Webshop';
            Description = 'BEDAV SF 16.02.16';
            TableRelation = Location;
        }
        field(101; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(102; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(103; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Einzelpreis';
        }
        field(104; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
        }
        field(106; "Line Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
        }
        field(107; "Voucher No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(109; "Line Discount Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Line Discount Amount';
        }
        field(110; "Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No.';
        }
        field(111; "Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Line No.';
        }
        field(112; "Return Reason"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Reason';
            TableRelation = "Return Reason";
        }
        field(113; "Reservation/Request Location"; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(115; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'BEDAV SF 07.09.15';
        }
        field(116; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            Description = 'BEDAV SF 07.09.15';
        }
        field(117; "Warhouse Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Warhouse Shipment Date';
            Description = 'BEDAV SF 16.02.16';
        }
        field(201; "Total Line Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Line Amount';
            Editable = false;
        }
        field(202; "Availability Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Availability Quantity';
            Editable = false;
        }
        field(203; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(1001; itemNumber; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1002; variant; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1003; singlePrice; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1004; amount; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1006; type; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1007; voucherCode; Text[30])
        {
            DataClassification = CustomerContent;
            Description = 'TableRelation auf Voucher."Voucher No." setzen im Projekt';
            //This property is currently not supported
            //TestTableRelation = false;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
        }
        field(1009; discountAmount; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1010; orderNo; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1011; orderLineNo; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1012; returnReason; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1013; "reservation/requestLocation"; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1015; lineDescription; Text[250])
        {
            DataClassification = CustomerContent;
            Description = 'BEDAV SF 07.09.15';
        }
        field(1016; lineDescription2; Text[250])
        {
            DataClassification = CustomerContent;
            Description = 'BEDAV SF 07.09.15';
        }
        field(1017; warhouseShipmentDate; Text[20])
        {
            DataClassification = CustomerContent;
            Description = 'BEDAV SF 16.02.16';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = "Total Line Amount";
        }
    }

    fieldgroups
    {
    }
}

