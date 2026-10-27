/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232715 "BET FN Picking Proposal Line"
{
    //                      OnValidate-Trigger Quantity
    //                      Ursprung der Erweiteung Huber

    Caption = 'Picking Proposal Line';
    DrillDownPageId = "BET FN Picking Proposal Lines";
    LookupPageId = "BET FN Picking Proposal Lines";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Picking Proposal Header" = r,
        tabledata "Item" = r,
        tabledata "Sales Line" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Picking Proposal Header"."No.";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(6; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity.';
            trigger OnValidate()
            var
                PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
                SalesLine_LT: Record "Sales Line";
                PickingPropMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                DecimalBuffer_L: Decimal;
                Diff_L: Decimal;
                QtyToAllocate_L: Decimal;
                ChangeOnlyWithSalesLineErr: Label 'Change is only possible for %1 Sales Lines.', Comment = '%1';
                QuantityInsufficientErr: Label 'Quantity to allocate is insufficent (Remaining qty. = %1).', Comment = '%1';
                YouCannotAssignMoreErr: Label 'You cannot allocate more than %1 pieces.', Comment = '%1';
            begin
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
                        "Quantity man. updated from" := BETFNHelpersGeneral.ReturnUserId();
                        "Quantity man. updated Date" := WorkDate();
                        "Quantity man. updated Time" := Time();
                        "Quantity man. updated OrigQty" := xRec.Quantity;
                    end;
                    PickingPropMgt_LC.UpdatePreselectionSumFieldsFromPickingProposalLine(Rec);
                end;
            end;
        }
        field(7; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteReason = '#38558: replaced by "BET FN GTIN Code", switch to the new field immediately.';
            ObsoleteState = Removed;
            ObsoleteTag = '26.3';
        }
        field(8; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference" where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(16; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(17; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run Code.';
        }
        field(19; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run Code"));
            ToolTip = 'Specifies the Size.';
        }
        field(20; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(21; "Source Subtype"; Enum "Sales Document Type")
        {
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(22; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        field(23; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
            ToolTip = 'Specifies the Source Line No.';
        }
        field(24; "Source Document"; Option)
        {
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
            ToolTip = 'Specifies the Source Document.';
        }
        field(25; "Source Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Source Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Source Quantity.';
        }
        field(26; "Outst. Qty. in Whse. Shipment"; Decimal)
        {
            BlankZero = true;
            Caption = 'Outst. Qty. in Whse. Shipment';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Outstanding Quantity in Warehouse Shipment.';
        }
        field(27; "Qty. not allocated"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. not allocated';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity that is not allocated.';
        }
        field(28; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
        }
        field(29; "Ship-to Country/Region Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Ship-to Country/Region Code.';
        }
        field(30; "Sell-to Customer Name"; Text[50])
        {
            Caption = 'Sell-to Customer Name';
            ToolTip = 'Specifies the Sell-to Customer Name.';
        }
        field(31; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(34; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the shipment date of the sales line.';
        }
        field(32; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
                PageManagement: Codeunit "Page Management";
            begin
                Item_LT.Get("Item No.");
                PageManagement.PageRunModal(Item_LT);
            end;
        }
        field(33; Finished; Boolean)
        {
            Caption = 'Finished';
            Editable = false;
            ToolTip = 'Specifies if the process is finished.';
        }
        field(35; "Order Date"; Date)
        {
            Caption = 'Sales Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(36; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Order Type (variable).';
        }
        field(40; "Amount (LCY)"; Decimal)
        {
            Caption = 'Amount (LCY)';
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(50; "Amount (LCY) not allocated"; Decimal)
        {
            Caption = 'Amount (LCY) not allocated';
            ToolTip = 'Specifies the Amount (LCY) that is not allocated.';
        }
        field(60; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
        }
        field(70; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(80; "Item Category Description"; Text[100])
        {

            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the Item Category Description.';
        }
        field(81; "Whs. Shipment No."; Code[20])
        {
            Caption = 'Whs. Shipmentno.';
            TableRelation = "Warehouse Shipment Header";
            ToolTip = 'Specifies the Warehouse Shipment No.';
        }
        field(82; "Whs. Shipment Line No."; Integer)
        {
            Caption = 'Whs. Shipment Line No.';
            ToolTip = 'Specifies the Warehouse Shipment Line No.';
        }
        field(90; "Quantity man. updated"; Boolean)
        {
            Caption = 'Quantity man. updated';
            ToolTip = 'Specifies if the quantity was manually updated.';
        }
        field(91; "Quantity man. updated from"; Code[50])
        {
            Caption = 'Quantity man. updated from';
            ToolTip = 'Specifies the user that has manually updated the quantity.';
        }
        field(92; "Quantity man. updated Date"; Date)
        {
            Caption = 'Quantity man. updated Date';
            ToolTip = 'Specifies when the quantity was manually updated.';
        }
        field(93; "Quantity man. updated Time"; Time)
        {
            Caption = 'Quantity man. updated Time';
            ToolTip = 'Specifies when the quantity was manually updated.';
        }
        field(94; "Quantity man. updated OrigQty"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity man. updated orig. Qty';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies "Quantity man. updated orig. Qty".';
        }
        field(100; "Customer Block Reason Code"; Code[10])
        {
            Caption = 'Customer Block Reason Code';
            TableRelation = "BET FN Customer Block Reason";
        }
        field(110; "Delivery Accuracy Item/Colour"; Decimal)
        {
            Caption = 'Delivery Accuracy Item/Colour/SR';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Delivery Accuracy Item/Colour/SR.';
            MinValue = 0;
            MaxValue = 100;
        }
        field(1000; "To Delete"; Boolean)
        {
            Caption = 'To Delete';
        }
        field(1001; "To Show"; Boolean)
        {
            Caption = 'To Show';
        }
        field(1002; "To Process"; Boolean)
        {
            Caption = 'To Process';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code", "Location Code", Finished, "To Delete")
        {
            IncludedFields = Quantity;
        }
        key(Key3; "Source No.", "Source Line No.", "Source Type", "Source Subtype")
        {
            IncludedFields = Quantity;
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
            Enabled = false;
            SumIndexFields = Quantity, "Amount (LCY)", "Qty. not allocated", "Amount (LCY) not allocated";
            ObsoleteState = Removed;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "Key8" instead.';
            ObsoleteTag = '25.1';
        }
        key(Key8; "Document No.", "Source Document", "Source No.", "Sell-to Customer No.", "To Delete")
        {
            IncludedFields = Quantity, "Amount (LCY)", "Qty. not allocated", "Amount (LCY) not allocated";
        }
        key(Key9; "Source No.", "Source Type", "Source Subtype", Finished, "Source Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
}

