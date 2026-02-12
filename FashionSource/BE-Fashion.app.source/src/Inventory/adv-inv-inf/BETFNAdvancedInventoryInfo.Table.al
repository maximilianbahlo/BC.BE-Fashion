/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
table 5079282 "BET FN Advanced Inventory Info"
{

    Caption = 'Advanced Inventory Information';
    DrillDownPageId = "BET FN Advanced Invt Info";
    LookupPageId = "BET FN Advanced Invt Info";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Item" = r;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = '------------------------,Inventory,Sales Order,Purchase Order,Location,Sales Order Detail,Purchase Order Detail,Assembly Output,Assembly Output Detail,Transfer Shipment,Transfer Shipment Detail,Transfer Receipt,Transfer Receipt Detail,Assembly Cons.,Assembly Cons. Detail,,,Theoretical Inventory,Advice Order,Advice Order Detail,Production Output,Production Output Detail,Production Consumption,Production Consumption Detail';
            OptionMembers = Separator,Inventory,"Sales Order","Purchase Order",Location,"Sales Order Detail","Purchase Order Detail","Assembly Output","Assembly Output Detail","Transfer Shipment","Transfer Shipment Detail","Transfer Receipt","Transfer Receipt Detail","Assembly Cons.","Assembly Cons. Detail",,,TheoreticalInv,"Advice Order","Advice Order Detail","Production Output","Production Output Detail","Production Consumption","Production Consumption Detail";
        }
        field(4; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the Item No.';
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour.';
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            ToolTip = 'Specifies the Size Run.';
        }
        field(8; "Item Layout"; Code[10])
        {
            Caption = 'Item Layout';
        }
        field(9; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the Location Code.';
        }
        field(11; "Calendar Week"; Integer)
        {
            BlankZero = true;
            Caption = 'CW';
            ToolTip = 'Specifies the Calendar Week.';
        }
        field(12; "Calendar Year"; Integer)
        {
            BlankZero = true;
            Caption = 'Year';
            ToolTip = 'Specifies the Calendar Year.';
        }
        field(13; "From Date"; Date)
        {
            Caption = 'CW From Date';
            ToolTip = 'Specifies the Starting Date.';
        }
        field(14; "To Date"; Date)
        {
            Caption = 'CW To Date';
            ToolTip = 'Specifies the Ending Date.';
        }
        field(15; "Text"; Text[150])
        {
            Caption = 'Text';
            ToolTip = 'Specifies the Text.';
        }
        field(16; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            Editable = false;
            ToolTip = 'Specifies the Item Description.';
        }
        field(17; "Colour Text"; Text[50])
        {
            Caption = 'Colour Description';
            Editable = false;
        }
        field(18; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type';
        }
        field(19; "Total Quantity"; Code[20])
        {
            Caption = 'Total';
            ToolTip = 'Specifies the Total Quantity.';
        }
        field(20; "Activity Date"; Date)
        {
            Caption = 'Date';
            ToolTip = 'Specifies the Activity Date.';
        }
        field(21; "Company Name"; Text[30])
        {
            Caption = 'Company Name';
        }
        field(101; "Variant 1"; Code[10])
        {
            Caption = 'Variant 1';
        }
        field(102; "Variant 2"; Code[10])
        {
            Caption = 'Variant 2';
        }
        field(103; "Variant 3"; Code[10])
        {
            Caption = 'Variant 3';
        }
        field(104; "Variant 4"; Code[10])
        {
            Caption = 'Variant 4';
        }
        field(105; "Variant 5"; Code[10])
        {
            Caption = 'Variant 5';
        }
        field(106; "Variant 6"; Code[10])
        {
            Caption = 'Variant 6';
        }
        field(107; "Variant 7"; Code[10])
        {
            Caption = 'Variant 7';
        }
        field(108; "Variant 8"; Code[10])
        {
            Caption = 'Variant 8';
        }
        field(109; "Variant 9"; Code[10])
        {
            Caption = 'Variant 9';
        }
        field(110; "Variant 10"; Code[10])
        {
            Caption = 'Variant 10';
        }
        field(111; "Variant 11"; Code[10])
        {
            Caption = 'Variant 11';
        }
        field(112; "Variant 12"; Code[10])
        {
            Caption = 'Variant 12';
        }
        field(113; "Variant 13"; Code[10])
        {
            Caption = 'Variant 13';
        }
        field(114; "Variant 14"; Code[10])
        {
            Caption = 'Variant 14';
        }
        field(115; "Variant 15"; Code[10])
        {
            Caption = 'Variant 15';
        }
        field(116; "Variant 16"; Code[10])
        {
            Caption = 'Variant 16';
        }
        field(117; "Variant 17"; Code[10])
        {
            Caption = 'Variant 17';
        }
        field(118; "Variant 18"; Code[10])
        {
            Caption = 'Variant 18';
        }
        field(119; "Variant 19"; Code[10])
        {
            Caption = 'Variant 19';
        }
        field(120; "Variant 20"; Code[10])
        {
            Caption = 'Variant 20';
        }
        field(121; "Variant 21"; Code[10])
        {
            Caption = 'Variant 21';
        }
        field(122; "Variant 22"; Code[10])
        {
            Caption = 'Variant 2';
        }
        field(123; "Variant 23"; Code[10])
        {
            Caption = 'Variant 3';
        }
        field(124; "Variant 24"; Code[10])
        {
            Caption = 'Variant 24';
        }
        field(125; "Variant 25"; Code[10])
        {
            Caption = 'Variant 25';
        }
        field(126; "Variant 26"; Code[10])
        {
            Caption = 'Variant 26';
        }
        field(127; "Variant 27"; Code[10])
        {
            Caption = 'Variant 27';
        }
        field(128; "Variant 28"; Code[10])
        {
            Caption = 'Variant 28';
        }
        field(129; "Variant 29"; Code[10])
        {
            Caption = 'Variant 29';
        }
        field(130; "Variant 30"; Code[10])
        {
            Caption = 'Variant 30';
        }
        field(131; "Variant 31"; Code[10])
        {
            Caption = 'Variant 31';
        }
        field(132; "Variant 32"; Code[10])
        {
            Caption = 'Variant 32';
        }
        field(133; "Variant 33"; Code[10])
        {
            Caption = 'Variant 33';
        }
        field(134; "Variant 34"; Code[10])
        {
            Caption = 'Variant 34';
        }
        field(135; "Variant 35"; Code[10])
        {
            Caption = 'Variant 35';
        }
        field(136; "Variant 36"; Code[10])
        {
            Caption = 'Variant 36';
        }
        field(137; "Variant 37"; Code[10])
        {
            Caption = 'Variant 37';
        }
        field(138; "Variant 38"; Code[10])
        {
            Caption = 'Variant 38';
        }
        field(139; "Variant 39"; Code[10])
        {
            Caption = 'Variant 39';
        }
        field(140; "Variant 40"; Code[10])
        {
            Caption = 'Variant 40';
        }
        field(201; "Value 1"; Code[20])
        {
            Caption = 'Value 1';
            ToolTip = 'Specifies the Value 1.';
        }
        field(202; "Value 2"; Code[20])
        {
            Caption = 'Value 2';
            ToolTip = 'Specifies the Value 2.';
        }
        field(203; "Value 3"; Code[20])
        {
            Caption = 'Value 3';
            ToolTip = 'Specifies the Value 3.';
        }
        field(204; "Value 4"; Code[20])
        {
            Caption = 'Value 4';
            ToolTip = 'Specifies the Value 4.';
        }
        field(205; "Value 5"; Code[20])
        {
            Caption = 'Value 5';
            ToolTip = 'Specifies the Value 5.';
        }
        field(206; "Value 6"; Code[20])
        {
            Caption = 'Value 6';
            ToolTip = 'Specifies the Value 6.';
        }
        field(207; "Value 7"; Code[20])
        {
            Caption = 'Value 7';
            ToolTip = 'Specifies the Value 7.';
        }
        field(208; "Value 8"; Code[20])
        {
            Caption = 'Value 8';
            ToolTip = 'Specifies the Value 8.';
        }
        field(209; "Value 9"; Code[20])
        {
            Caption = 'Value 9';
            ToolTip = 'Specifies the Value 9.';
        }
        field(210; "Value 10"; Code[20])
        {
            Caption = 'Value 10';
            ToolTip = 'Specifies the Value 10.';
        }
        field(211; "Value 11"; Code[20])
        {
            Caption = 'Value 11';
            ToolTip = 'Specifies the Value 11.';
        }
        field(212; "Value 12"; Code[20])
        {
            Caption = 'Value 12';
            ToolTip = 'Specifies the Value 12.';
        }
        field(213; "Value 13"; Code[20])
        {
            Caption = 'Value 13';
            ToolTip = 'Specifies the Value 13.';
        }
        field(214; "Value 14"; Code[20])
        {
            Caption = 'Value 14';
            ToolTip = 'Specifies the Value 14.';
        }
        field(215; "Value 15"; Code[20])
        {
            Caption = 'Value 15';
            ToolTip = 'Specifies the Value 15.';
        }
        field(216; "Value 16"; Code[20])
        {
            Caption = 'Value 16';
            ToolTip = 'Specifies the Value 16.';
        }
        field(217; "Value 17"; Code[20])
        {
            Caption = 'Value 17';
            ToolTip = 'Specifies the Value 17.';
        }
        field(218; "Value 18"; Code[20])
        {
            Caption = 'Value 18';
            ToolTip = 'Specifies the Value 18.';
        }
        field(219; "Value 19"; Code[20])
        {
            Caption = 'Value 19';
            ToolTip = 'Specifies the Value 19.';
        }
        field(220; "Value 20"; Code[20])
        {
            Caption = 'Value 20';
            ToolTip = 'Specifies the Value 20.';
        }
        field(221; "Value 21"; Code[20])
        {
            Caption = 'Value 21';
            ToolTip = 'Specifies the Value 21.';
        }
        field(222; "Value 22"; Code[20])
        {
            Caption = 'Value 22';
            ToolTip = 'Specifies the Value 22.';
        }
        field(223; "Value 23"; Code[20])
        {
            Caption = 'Value 23';
            ToolTip = 'Specifies the Value 23.';
        }
        field(224; "Value 24"; Code[20])
        {
            Caption = 'Value 24';
            ToolTip = 'Specifies the Value 24.';
        }
        field(225; "Value 25"; Code[20])
        {
            Caption = 'Value 25';
            ToolTip = 'Specifies the Value 25.';
        }
        field(226; "Value 26"; Code[20])
        {
            Caption = 'Value 26';
            ToolTip = 'Specifies the Value 26.';
        }
        field(227; "Value 27"; Code[20])
        {
            Caption = 'Value 27';
            ToolTip = 'Specifies the Value 27.';
        }
        field(228; "Value 28"; Code[20])
        {
            Caption = 'Value 28';
            ToolTip = 'Specifies the Value 28.';
        }
        field(229; "Value 29"; Code[20])
        {
            Caption = 'Value 29';
            ToolTip = 'Specifies the Value 29.';
        }
        field(230; "Value 30"; Code[20])
        {
            Caption = 'Value 30';
            ToolTip = 'Specifies the Value 30.';
        }
        field(231; "Value 31"; Code[20])
        {
            Caption = 'Value 31';
            ToolTip = 'Specifies the Value 31.';
        }
        field(232; "Value 32"; Code[20])
        {
            Caption = 'Value 32';
            ToolTip = 'Specifies the Value 32.';
        }
        field(233; "Value 33"; Code[20])
        {
            Caption = 'Value 33';
            ToolTip = 'Specifies the Value 33.';
        }
        field(234; "Value 34"; Code[20])
        {
            Caption = 'Value 34';
            ToolTip = 'Specifies the Value 34.';
        }
        field(235; "Value 35"; Code[20])
        {
            Caption = 'Value 35';
            ToolTip = 'Specifies the Value 35.';
        }
        field(236; "Value 36"; Code[20])
        {
            Caption = 'Value 36';
            ToolTip = 'Specifies the Value 36.';
        }
        field(237; "Value 37"; Code[20])
        {
            Caption = 'Value 37';
            ToolTip = 'Specifies the Value 37.';
        }
        field(238; "Value 38"; Code[20])
        {
            Caption = 'Value 38';
            ToolTip = 'Specifies the Value 38.';
        }
        field(239; "Value 39"; Code[20])
        {
            Caption = 'Value 39';
            ToolTip = 'Specifies the Value 39.';
        }
        field(240; "Value 40"; Code[20])
        {
            Caption = 'Value 40';
            ToolTip = 'Specifies the Value 40.';
        }
        field(300; "Calendar Week Sorting"; Integer)
        {
            BlankZero = true;
            Caption = 'CW';
            ToolTip = 'Specifies the Calendar Week Sorting.';
        }
        field(301; "Calendar Year Sorting"; Integer)
        {
            BlankZero = true;
            Caption = 'Year';
            ToolTip = 'Specifies the Calendar Year Sorting.';
        }
        field(302; "Item No. 2"; Code[20])
        {

            CalcFormula = lookup(Item."No. 2" where("No." = field("Item No.")));
            Caption = 'Sales Item / Material No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item: Record Item;
            begin
                Item.Reset();
                Item.Get("Item No.");
                if Page.RunModal(0, Item) = Action::LookupOK then;
            end;
        }
        field(303; "Line Type 2"; Option)
        {
            Caption = 'Line Type 2';
            OptionCaption = '------------------------,Inventory,Location,Total,Detail,Theoretical Inventory';
            OptionMembers = Separator,Inventory,Location,Total,Detail,TheoreticalInv;
        }
        field(304; "Option Order"; Boolean)
        {
            Caption = 'Option Order';
            ToolTip = 'Specifies if the document is an Option Order.';
        }
        field(310; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            NotBlank = false;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(311; "Vendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(3; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the Lot No. of the Item.';
        }
        field(22; "Lot Line"; Boolean)
        {
            Caption = 'Lot Line';
        }
        field(23; "Lot Group"; Boolean)
        {
            Caption = 'Lot Group';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; "Item No.", Colour, "Size Run", "Location Code", "Calendar Year Sorting", "Calendar Week Sorting", "Line Type", "Calendar Year", "Calendar Week")
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "Item No.", Colour, "Size Run", "Calendar Year Sorting", "Calendar Week Sorting", "Line Type", "Calendar Year", "Calendar Week")
        {
        }
    }

    fieldgroups
    {
    }
}
