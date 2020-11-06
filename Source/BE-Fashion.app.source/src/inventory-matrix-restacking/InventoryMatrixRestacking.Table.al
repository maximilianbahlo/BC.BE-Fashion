/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
table 5407802 "Inventory Matrix Restacking"
{
    // beterna CLI 02.11.17 Anpassung Fkt. "PrintInventoryMatrix"
    // beterna ROP 12.06.18 - #1141 Field 50..69

    Caption = 'Inventory Matrix Restacking';
    DataCaptionFields = "Item No.";

    fields
    {
        field(1; "Item Category Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; Colour; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(6; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Size,Inventory,Sale,Purch. Order,Transit,Purchase,Sales Order, ,Available,Free Available';
            OptionMembers = Size,Inventory,Sale,"Purch. Order",Transit,Purchase,"Sales Order"," ",Available,"Free Available";
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(8; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(10; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(11; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(12; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(13; "Size Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Line No.';
        }
        field(30; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(31; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(32; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(33; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(34; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(35; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(36; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(37; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(38; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(39; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(40; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(41; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(42; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(43; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(44; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(45; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(46; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(47; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(48; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(49; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
        }
        field(50; "Field 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 21';
        }
        field(51; "Field 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 22';
        }
        field(52; "Field 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 23';
        }
        field(53; "Field 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 24';
        }
        field(54; "Field 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 25';
        }
        field(55; "Field 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 26';
        }
        field(56; "Field 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 27';
        }
        field(57; "Field 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 28';
        }
        field(58; "Field 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 29';
        }
        field(59; "Field 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 30';
        }
        field(60; "Field 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 31';
        }
        field(61; "Field 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 32';
        }
        field(62; "Field 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 33';
        }
        field(63; "Field 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 34';
        }
        field(64; "Field 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 35';
        }
        field(65; "Field 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 36';
        }
        field(66; "Field 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 37';
        }
        field(67; "Field 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 38';
        }
        field(68; "Field 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 39';
        }
        field(69; "Field 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 40';
        }
        field(150; "Restack. Quantity Deliver F1"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 1"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(151; "Restack. Quantity Receive F1"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 1"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(152; "Restack. Quantity Deliver F2"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 2"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(153; "Restack. Quantity Receive F2"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 2"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(154; "Restack. Quantity Deliver F3"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 3"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(155; "Restack. Quantity Receive F3"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 3"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(156; "Restack. Quantity Deliver F4"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 4"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(157; "Restack. Quantity Receive F4"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 4"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(158; "Restack. Quantity Deliver F5"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 5"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(159; "Restack. Quantity Receive F5"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 5"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(160; "Restack. Quantity Deliver F6"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 6"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(161; "Restack. Quantity Receive F6"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 6"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(162; "Restack. Quantity Deliver F7"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 7"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(163; "Restack. Quantity Receive F7"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 7"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(164; "Restack. Quantity Deliver F8"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 8"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(165; "Restack. Quantity Receive F8"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 8"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(166; "Restack. Quantity Deliver F9"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 9"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(167; "Restack. Quantity Receive F9"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 9"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(168; "Restack. Quantity Deliver F10"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 10"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(169; "Restack. Quantity Receive F10"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 10"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(170; "Restack. Quantity Deliver F11"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 11"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(171; "Restack. Quantity Receive F11"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 11"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(172; "Restack. Quantity Deliver F12"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 12"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(173; "Restack. Quantity Receive F12"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 12"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(174; "Restack. Quantity Deliver F13"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 13"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(175; "Restack. Quantity Receive F13"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 13"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(176; "Restack. Quantity Deliver F14"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 14"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(177; "Restack. Quantity Receive F14"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 14"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(178; "Restack. Quantity Deliver F15"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 15"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(179; "Restack. Quantity Receive F15"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 15"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(180; "Restack. Quantity Deliver F16"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 16"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(181; "Restack. Quantity Receive F16"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 16"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(182; "Restack. Quantity Deliver F17"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 17"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(183; "Restack. Quantity Receive F17"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 17"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(184; "Restack. Quantity Deliver F18"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 18"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(185; "Restack. Quantity Receive F18"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 18"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(186; "Restack. Quantity Deliver F19"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 19"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(187; "Restack. Quantity Receive F19"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 19"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(188; "Restack. Quantity Deliver F20"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 20"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(189; "Restack. Quantity Receive F20"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 20"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(190; "Restack. Quantity Deliver F21"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 21"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(191; "Restack. Quantity Receive F21"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 21"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(192; "Restack. Quantity Deliver F22"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 22"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(193; "Restack. Quantity Receive F22"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 22"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(194; "Restack. Quantity Deliver F23"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 23"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(195; "Restack. Quantity Receive F23"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 23"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(196; "Restack. Quantity Deliver F24"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 24"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(197; "Restack. Quantity Receive F24"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 24"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(198; "Restack. Quantity Deliver F25"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 25"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(199; "Restack. Quantity Receive F25"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 25"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "Restack. Quantity Deliver F26"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 26"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(201; "Restack. Quantity Receive F26"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 26"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(202; "Restack. Quantity Deliver F27"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 27"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(203; "Restack. Quantity Receive F27"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 27"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(204; "Restack. Quantity Deliver F28"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 28"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(205; "Restack. Quantity Receive F28"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 28"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(206; "Restack. Quantity Deliver F29"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 29"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(207; "Restack. Quantity Receive F29"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 29"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(208; "Restack. Quantity Deliver F30"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 30"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(209; "Restack. Quantity Receive F30"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 30"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(210; "Restack. Quantity Deliver F31"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 31"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(211; "Restack. Quantity Receive F31"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 31"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(212; "Restack. Quantity Deliver F32"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 32"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(213; "Restack. Quantity Receive F32"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 32"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(214; "Restack. Quantity Deliver F33"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 33"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(215; "Restack. Quantity Receive F33"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 33"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(216; "Restack. Quantity Deliver F34"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 34"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(217; "Restack. Quantity Receive F34"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 34"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(218; "Restack. Quantity Deliver F35"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 35"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(219; "Restack. Quantity Receive F35"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 35"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(220; "Restack. Quantity Deliver F36"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 36"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(221; "Restack. Quantity Receive F36"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 36"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(222; "Restack. Quantity Deliver F37"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 37"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(223; "Restack. Quantity Receive F37"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 37"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(224; "Restack. Quantity Deliver F38"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 38"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(225; "Restack. Quantity Receive F38"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 38"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(226; "Restack. Quantity Deliver F39"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 39"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(227; "Restack. Quantity Receive F39"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 39"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(228; "Restack. Quantity Deliver F40"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 40"),
                                                                           "From Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(229; "Restack. Quantity Receive F40"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Inventory Restacking Lines".Quantity WHERE("Item No." = FIELD("Item No."),
                                                                           "Variant Code" = FIELD("Variant 40"),
                                                                           "To Location" = FIELD("Location Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(330; "Variant 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 1';
        }
        field(331; "Variant 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 2';
        }
        field(332; "Variant 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 3';
        }
        field(333; "Variant 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 4';
        }
        field(334; "Variant 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 5';
        }
        field(335; "Variant 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 6';
        }
        field(336; "Variant 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 7';
        }
        field(337; "Variant 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 8';
        }
        field(338; "Variant 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 9';
        }
        field(339; "Variant 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 10';
        }
        field(340; "Variant 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 11';
        }
        field(341; "Variant 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 12';
        }
        field(342; "Variant 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 13';
        }
        field(343; "Variant 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 14';
        }
        field(344; "Variant 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 15';
        }
        field(345; "Variant 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 16';
        }
        field(346; "Variant 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 17';
        }
        field(347; "Variant 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 18';
        }
        field(348; "Variant 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 19';
        }
        field(349; "Variant 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 20';
        }
        field(350; "Variant 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 21';
        }
        field(351; "Variant 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 22';
        }
        field(352; "Variant 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 23';
        }
        field(353; "Variant 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 24';
        }
        field(354; "Variant 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 25';
        }
        field(355; "Variant 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 26';
        }
        field(356; "Variant 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 27';
        }
        field(357; "Variant 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 28';
        }
        field(358; "Variant 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 29';
        }
        field(359; "Variant 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 30';
        }
        field(360; "Variant 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 31';
        }
        field(361; "Variant 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 32';
        }
        field(362; "Variant 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 33';
        }
        field(363; "Variant 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 34';
        }
        field(364; "Variant 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 35';
        }
        field(365; "Variant 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 36';
        }
        field(366; "Variant 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 37';
        }
        field(367; "Variant 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 38';
        }
        field(368; "Variant 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 39';
        }
        field(369; "Variant 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 40';
        }
        field(3090; Total; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total';
            Editable = false;
        }
        field(3091; "Total Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Quantity';
            Editable = false;
        }
        field(3092; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
            Editable = false;
        }
        field(3093; "Realized Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Realized Gross Sales Price';
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
        }
        key(Key2; "Item No.", Colour, "Size Run", "Line No.")
        {
            Clustered = true;
        }
        key(Key3; "Location Code", "Size Run")
        {
        }
    }

    fieldgroups
    {
    }


    [Scope('OnPrem')]
    procedure PrintInventoryMatrix(PrintAsMail: Boolean)
    var
        InvRestackingLines_LT: Record "Inventory Restacking Lines";
        //     InvRestackingLines2_LT: Record "Inventory Restacking Lines";
        //     PrinterSelection_LT: Record "Printer Selection";
        PrintItemInfomatrix_LR: Report "Print Item Infomatrix Restacki";
    //     LastToLocationCode_L: Code[20];
    //     LastFromLocationCode_L: Code[20];
    //     PDFSetup_LT: Integer;
    //     OldPrinter_L: Text[30];
    //     Window: Dialog;
    //     Count1_L: Integer;
    //     i: Integer;
    //     IsGroupChange_L: Boolean;
    begin
        if not PrintAsMail then begin
            InvRestackingLines_LT.Reset();
            InvRestackingLines_LT.SetRange("User ID", UserId());
            PrintItemInfomatrix_LR.SetTableView(InvRestackingLines_LT);
            PrintItemInfomatrix_LR.RunModal();
        end else
            //beterna CLI 02.11.17 ..
            Message('Ausdruck für PDF-Versand als E-Mail überarbeiten');
        //.. beterna CLI 02.11.17
        /*
          Count1_L := InvRestackingLines_LT.COUNT;
          Window.OPEN(Text50006);
        
          PDFSetup_LT.GET;
        
          if not PrinterSelection_LT.Get(USERID,65500) then begin
            PrinterSelection_LT.Reset();
            PrinterSelection_LT."User ID" := USERID;
            PrinterSelection_LT."Report ID" := 65500;
            PrinterSelection_LT."Printer Name" := PDFSetup_LT."PDF Printer";
            PrinterSelection_LT.Insert();
          end else begin
            OldPrinter_L := PrinterSelection_LT."Printer Name";
            PrinterSelection_LT."Printer Name" := PDFSetup_LT."PDF Printer";
            PrinterSelection_LT.Modify();
          end;
        
          InvRestackingLines_LT.Reset();
          InvRestackingLines_LT.SetCurrentKey("From Location","To Location");
          InvRestackingLines_LT.SetRange("User ID",USERID);
          IF InvRestackingLines_LT.Find('-') then begin
            REPEAT
              i := i + 1;
              Window.Update(2,i);
        
              InvRestackingLines2_LT.Get(InvRestackingLines_LT."Item No.", InvRestackingLines_LT."Orig. Line No.",
                                         InvRestackingLines_LT.Field_No, InvRestackingLines_LT."Line No.");
        
              IF InvRestackingLines2_LT."From Location" <> LastFromLocationCode_L then begin
                Window.Update(1, InvRestackingLines2_LT."From Location");
        
                InvRestackingLines2_LT.SetFilter("From Location", InvRestackingLines_LT."From Location");
        
                Clear(PrintItemInfomatrix_LR);
                PrintItemInfomatrix_LR.SetPDF(TRUE, InvRestackingLines2_LT."From Location");
                PrintItemInfomatrix_LR.SETTABLEVIEW(InvRestackingLines2_LT);
                PrintItemInfomatrix_LR.USEREQUESTFORM(false);
                PrintItemInfomatrix_LR.RunModal();
                Sleep(2000);
                PrintItemInfomatrix_LR.SendAsMail(InvRestackingLines2_LT."From Location", '');
        
                InvRestackingLines2_LT.Reset();
        
                LastFromLocationCode_L := InvRestackingLines2_LT."From Location";
              end;
            until InvRestackingLines_LT.Next() = 0;
          end;
        
          IF OldPrinter_L = '' THEN
            PrinterSelection_LT.Delete()
          ELSE BEGIN
            PrinterSelection_LT."Printer Name" := OldPrinter_L;
            PrinterSelection_LT.Modify();
          end;
          Window.Close();
        end;
        */

    end;

    [Scope('OnPrem')]
    procedure PrintRegInventoryMatrix(PrintAsMail: Boolean; RegistrationNo_P: Code[20]; GroupNo_P: Code[10])
    var
        RegRestackingLine_LT: Record "Reg. Inv. Restacking Lines";
    // RegRestackingLine2_LT: Record "Reg. Inv. Restacking Lines";
    // LastToLocationCode_L: Code[20];
    // LastFromLocationCode_L: Code[20];
    // Window: Dialog;
    // Count1_L: Integer;
    // Count2_L: Integer;
    // i: Integer;
    // IsGroupChange_L: Boolean;
    // PrintRegInvRestLine_LR: Report "Print Reg. Inv. Rest. Line";
    // ProgressLbl: Label '#1##### @2@@@@@@@@@@@@@@@';
    begin
        if not PrintAsMail then begin
            RegRestackingLine_LT.Reset();
            if GroupNo_P <> '' then
                RegRestackingLine_LT.SetRange("Group No.", GroupNo_P)
            else
                RegRestackingLine_LT.SetRange("Registration No.", RegistrationNo_P);
            Report.RunModal(Report::"Print Reg. Inv. Rest. Line", true, false, RegRestackingLine_LT);

        end else begin
            Message('Mailversand überarbeiten');
            exit;

            //     Count1_L := RegRestackingLine_LT.Count();
            //     Count2_L := Count1_L div 100;
            //     if Count2_L = 0 then
            //         Count2_L := 1;
            //     Window.Open(ProgressLbl);

            //     RegRestackingLine_LT.Reset();
            //     RegRestackingLine_LT.SetCurrentKey("Registration No.", "From Location", "To Location");
            //     if GroupNo_P <> '' then
            //         RegRestackingLine_LT.SetRange("Group No.", GroupNo_P)
            //     else
            //         RegRestackingLine_LT.SetRange("Registration No.", RegistrationNo_P);

            //     if RegRestackingLine_LT.Find('-') then
            //         repeat
            //             i := i + 1;
            //             if i mod Count2_L = 0 then
            //                 Window.Update(2, Round(i / Count1_L * 10000, 1));
            //             RegRestackingLine2_LT.Get(RegRestackingLine_LT."Entry No.");
            //             RegRestackingLine2_LT.SetFilter("Registration No.", RegRestackingLine_LT."Registration No.");

            //             if RegRestackingLine2_LT."From Location" <> LastFromLocationCode_L then begin
            //                 Window.Update(1, RegRestackingLine2_LT."From Location");
            //                 RegRestackingLine2_LT.SetFilter("From Location", RegRestackingLine_LT."From Location");
            //                 Clear(PrintRegInvRestLine_LR);
            //                 PrintRegInvRestLine_LR.SetPDF(true, RegRestackingLine2_LT."From Location");
            //                 PrintRegInvRestLine_LR.SetTableView(RegRestackingLine2_LT);
            //                 PrintRegInvRestLine_LR.UseRequestPage(false);
            //                 PrintRegInvRestLine_LR.RunModal();
            //                 PrintRegInvRestLine_LR.SendAsMail(RegRestackingLine2_LT."From Location", '');
            //                 RegRestackingLine2_LT.Reset();
            //                 LastFromLocationCode_L := RegRestackingLine2_LT."From Location";
            //             end;
            //         until RegRestackingLine_LT.Next() = 0;

            //     Window.Close();
        end;
    end;
}

