/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
table 5407651 "BET FN Purchase Order Split Ln"
{
    // BEDAV USC 20.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Purchase Order Split Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Purchase Order Spt Hdr";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Possible Quantity for Split Order,Outst. Quantity in Source Purchase Order,Quantity for Split Order,----------';
            OptionMembers = "Possible Quantity for Split Order","Outst. Quantity in Source Purchase Order","Quantity for Split Order",Separator;
        }
        field(4; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(6; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(8; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
        }
        field(9; "Planned Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Planned Shipment Date';

            trigger OnValidate()
            begin
                if ("Planned Shipment Date" <> 0D) then
                    Validate("Expected Receipt Date", CalcDate("Lead Time Calculation", "Planned Shipment Date"));
            end;
        }
        field(10; "Lead Time Calculation"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Lead Time Calculation';

            trigger OnValidate()
            begin
                Validate("Planned Shipment Date");
            end;
        }
        field(13; "Item Descritption"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Realized Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Shipment Date';
        }
        field(16; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(17; "Destination Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Document No.';
        }
        field(18; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';
        }
        field(101; "Variant 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 1';
        }
        field(102; "Variant 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 2';
        }
        field(103; "Variant 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 3';
        }
        field(104; "Variant 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 4';
        }
        field(105; "Variant 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 5';
        }
        field(106; "Variant 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 6';
        }
        field(107; "Variant 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 7';
        }
        field(108; "Variant 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 8';
        }
        field(109; "Variant 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 9';
        }
        field(110; "Variant 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 10';
        }
        field(111; "Variant 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 11';
        }
        field(112; "Variant 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 12';
        }
        field(113; "Variant 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 13';
        }
        field(114; "Variant 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 14';
        }
        field(115; "Variant 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 15';
        }
        field(116; "Variant 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 16';
        }
        field(117; "Variant 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 17';
        }
        field(118; "Variant 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 18';
        }
        field(119; "Variant 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 19';
        }
        field(120; "Variant 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 20';
        }
        field(121; "Variant 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 21';
        }
        field(122; "Variant 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 22';
        }
        field(123; "Variant 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 23';
        }
        field(124; "Variant 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 24';
        }
        field(125; "Variant 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 25';
        }
        field(126; "Variant 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 26';
        }
        field(127; "Variant 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 27';
        }
        field(128; "Variant 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 28';
        }
        field(129; "Variant 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 29';
        }
        field(130; "Variant 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 30';
        }
        field(131; "Variant 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 31';
        }
        field(132; "Variant 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 32';
        }
        field(133; "Variant 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 33';
        }
        field(134; "Variant 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 34';
        }
        field(135; "Variant 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 35';
        }
        field(136; "Variant 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 36';
        }
        field(137; "Variant 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 37';
        }
        field(138; "Variant 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 38';
        }
        field(139; "Variant 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 39';
        }
        field(140; "Variant 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 40';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
    begin
        PurchaseOrderSplitEntry_LT.Reset();
        PurchaseOrderSplitEntry_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
        PurchaseOrderSplitEntry_LT.SetRange("Document No.", "Document No.");
        if not PurchaseOrderSplitEntry_LT.IsEmpty() then
            PurchaseOrderSplitEntry_LT.DeleteAll();
    end;
}

