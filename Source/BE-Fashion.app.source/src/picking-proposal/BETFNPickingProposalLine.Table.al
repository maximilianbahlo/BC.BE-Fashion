/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232715 "BET FN Picking Proposal Line"
{
    // BEDAV USC 29.10.14 - Felder 90..94
    //                      OnValidate-Trigger Quantity
    //                      Ursprung der Erweiteung Huber
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 26.01.17 Field 100 "Customer Block Reason Code"

    Caption = 'Picking Proposal Line';
    DrillDownPageID = "BET FN Picking Proposal Lines";
    LookupPageID = "BET FN Picking Proposal Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Picking Proposal Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(5; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(6; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            var
                PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
                SalesLine_LT: Record "Sales Line";
                PickingPropMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                Diff_L: Decimal;
                QtyToAllocate_L: Decimal;
                DecimalBuffer_L: Decimal;
                ChangeOnlyWithSalesLineErr: Label 'Change is only possible for %1 Sales Lines.', Comment = '%1';
                QuantityInsufficientErr: Label 'Quantity to allocate is insufficent (Remaining qty. = %1).', Comment = '%1';
                YouCannotAssignMoreErr: Label 'You cannot allocate more than %1 pieces.', Comment = '%1';
            begin
                // BEDAV USC 29.10.14...
                if not SalesLine_LT.Get("Source Subtype", "Source No.", "Source Line No.") then
                    Error(ChangeOnlyWithSalesLineErr, FieldCaption("Source Type"));

                if (CurrFieldNo = FieldNo(Quantity)) and
                   (Quantity <> xRec.Quantity)
                then begin
                    PickingProposalHeader_LT.Get("Document No.");
                    PickingProposalHeader_LT.TestField(Status, PickingProposalHeader_LT.Status::Allocated);   // Status muss zugeteilt sein
                    TestField("Whs. Shipment No.", '');   // WA darf noch nicht erstellt sein

                    if Quantity > "Source Quantity" then
                        Error(YouCannotAssignMoreErr, "Source Quantity");

                    Diff_L := Quantity - xRec.Quantity;

                    if Diff_L < 0 then  // Verringert
                        "Qty. not allocated" := "Qty. not allocated" + (-Diff_L)
                    else begin
                        QtyToAllocate_L := PickingPropMgt_LC.GetQuantityToAllocate(SalesLine_LT);  // Fkt. beachtet bereits Menge in WA
                        if QtyToAllocate_L < Diff_L then
                            Error(QuantityInsufficientErr, QtyToAllocate_L)
                        else begin
                            "Qty. not allocated" := "Qty. not allocated" - Diff_L;
                            if "Qty. not allocated" < 0 then
                                "Qty. not allocated" := 0;
                        end;
                    end;

                    if SalesLine_LT.Quantity <> 0 then begin
                        DecimalBuffer_L := Round(SalesLine_LT."BET FN Amount LCY" / SalesLine_LT.Quantity);

                        "Amount (LCY)" := Quantity * DecimalBuffer_L;
                        "Amount (LCY) not allocated" := "Qty. not allocated" * DecimalBuffer_L;
                    end;

                    if not "Quantity man. updated" then begin
                        "Quantity man. updated" := true;
                        "Quantity man. updated from" := UserId();
                        "Quantity man. updated Date" := WorkDate();
                        "Quantity man. updated Time" := Time();
                        "Quantity man. updated OrigQty" := xRec.Quantity;
                    end;
                end;
                // ...BEDAV USC 29.10.14
            end;
        }
        field(7; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(10; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(16; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(17; "Size Run Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(19; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run Code"));
        }
        field(20; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(21; "Source Subtype"; Enum "Sales Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(22; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(23; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(24; "Source Document"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
        }
        field(25; "Source Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(26; "Outst. Qty. in Whse. Shipment"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Outst. Qty. in Whse. Shipment';
            DecimalPlaces = 0 : 5;
        }
        field(27; "Qty. not allocated"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. not allocated';
            DecimalPlaces = 0 : 5;
        }
        field(28; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
        }
        field(29; "Ship-to Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(30; "Sell-to Customer Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer Name';
        }
        field(31; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'BEDAV USC 21.10.15 Text30 => Text50';
            Editable = false;
        }
        field(32; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Get("Item No.");
                Page.RunModal(0, Item_LT);
            end;
        }
        field(33; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';
            Editable = false;
        }
        field(35; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Date';
        }
        field(36; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(40; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY)';
        }
        field(50; "Amount (LCY) not allocated"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount (LCY) not allocated';
        }
        field(60; "Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
        }
        field(70; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
        }
        field(80; "Item Category Description"; Text[100])
        {

            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = true;
            FieldClass = FlowField;
        }
        field(81; "Whs. Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whs. Shipmentno.';
            TableRelation = "Warehouse Shipment Header";
        }
        field(82; "Whs. Shipment Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Whs. Shipment Line No.';
        }
        field(90; "Quantity man. updated"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity man. updated';
            Description = 'BEDAV USC 29.10.14';
        }
        field(91; "Quantity man. updated from"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity man. updated from';
            Description = 'BEDAV USC 29.10.14';
        }
        field(92; "Quantity man. updated Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity man. updated Date';
            Description = 'BEDAV USC 29.10.14';
        }
        field(93; "Quantity man. updated Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity man. updated Time';
            Description = 'BEDAV USC 29.10.14';
        }
        field(94; "Quantity man. updated OrigQty"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity man. updated orig. Qty';
            DecimalPlaces = 0 : 2;
            Description = 'BEDAV USC 29.10.14';
            MinValue = 0;
        }
        field(100; "Customer Block Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Block Reason Code';
            Description = 'BEDAV FD 26.01.17';
            TableRelation = "BET FN Customer Block Reason";
        }
        field(1000; "To Delete"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'To Delete';
        }
        field(1001; "To Show"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'To Show';
        }
        field(1002; "To Process"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'To Process';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity, "Source Quantity", "Outst. Qty. in Whse. Shipment", "Qty. not allocated";
        }
        key(Key2; "Item No.", "Variant Code", "Location Code", Finished, "To Delete")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity;
        }
        key(Key3; "Source No.", "Source Line No.", "Source Type", "Source Subtype")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity;
        }
        key(Key4; "Document No.", "To Process", "Item No.")
        {
        }
        key(Key5; "Document No.", "To Delete")
        {
        }
        key(Key6; "Item No.", Finished)
        {
        }
        key(Key7; "Document No.", "Amount (LCY)", "Source Document", "Source No.", "Sell-to Customer No.", "To Delete")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity, "Amount (LCY)", "Qty. not allocated", "Amount (LCY) not allocated";
        }
    }

    fieldgroups
    {
    }
}

