/// <summary>
/// [core-data-creation]
/// Modules: 
/// </summary>
table 5079203 "BET FN Create Variants"
{
    // BEDAV   USC 13.05.14 Colour Text => Colour Description
    // BEDAV   USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna ROP 11.06.18 #1141, FieldNo.(44-->300),Field 4..23-->101..120, Field 24..43-->201..220, New Fields:121..140,221..241

    Caption = 'Create Variants';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            NotBlank = true;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(3; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            Numeric = true;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(101; "Size 1"; Code[10])
        {
            Caption = 'Size 1';
        }
        field(102; "Size 2"; Code[10])
        {
            Caption = 'Size 2';
        }
        field(103; "Size 3"; Code[10])
        {
            Caption = 'Size 3';
        }
        field(104; "Size 4"; Code[10])
        {
            Caption = 'Size 4';
        }
        field(105; "Size 5"; Code[10])
        {
            Caption = 'Size 5';
        }
        field(106; "Size 6"; Code[10])
        {
            Caption = 'Size 6';
        }
        field(107; "Size 7"; Code[10])
        {
            Caption = 'Size 7';
        }
        field(108; "Size 8"; Code[10])
        {
            Caption = 'Size 8';
        }
        field(109; "Size 9"; Code[10])
        {
            Caption = 'Size 9';
        }
        field(110; "Size 10"; Code[10])
        {
            Caption = 'Size 10';
        }
        field(111; "Size 11"; Code[10])
        {
            Caption = 'Size 11';
        }
        field(112; "Size 12"; Code[10])
        {
            Caption = 'Size 12';
        }
        field(113; "Size 13"; Code[10])
        {
            Caption = 'Size 13';
        }
        field(114; "Size 14"; Code[10])
        {
            Caption = 'Size 14';
        }
        field(115; "Size 15"; Code[10])
        {
            Caption = 'Size 15';
        }
        field(116; "Size 16"; Code[10])
        {
            Caption = 'Size 16';
        }
        field(117; "Size 17"; Code[10])
        {
            Caption = 'Size 17';
        }
        field(118; "Size 18"; Code[10])
        {
            Caption = 'Size 18';
        }
        field(119; "Size 19"; Code[10])
        {
            Caption = 'Size 19';
        }
        field(120; "Size 20"; Code[10])
        {
            Caption = 'Size 20';
        }
        field(121; "Size 21"; Code[10])
        {
            Caption = 'Size 21';
        }
        field(122; "Size 22"; Code[10])
        {
            Caption = 'Size 22';
        }
        field(123; "Size 23"; Code[10])
        {
            Caption = 'Size 23';
        }
        field(124; "Size 24"; Code[10])
        {
            Caption = 'Size 24';
        }
        field(125; "Size 25"; Code[10])
        {
            Caption = 'Size 25';
        }
        field(126; "Size 26"; Code[10])
        {
            Caption = 'Size 26';
        }
        field(127; "Size 27"; Code[10])
        {
            Caption = 'Size 27';
        }
        field(128; "Size 28"; Code[10])
        {
            Caption = 'Size 28';
        }
        field(129; "Size 29"; Code[10])
        {
            Caption = 'Size 29';
        }
        field(130; "Size 30"; Code[10])
        {
            Caption = 'Size 30';
        }
        field(131; "Size 31"; Code[10])
        {
            Caption = 'Size 31';
        }
        field(132; "Size 32"; Code[10])
        {
            Caption = 'Size 32';
        }
        field(133; "Size 33"; Code[10])
        {
            Caption = 'Size 33';
        }
        field(134; "Size 34"; Code[10])
        {
            Caption = 'Size 34';
        }
        field(135; "Size 35"; Code[10])
        {
            Caption = 'Size 35';
        }
        field(136; "Size 36"; Code[10])
        {
            Caption = 'Size 36';
        }
        field(137; "Size 37"; Code[10])
        {
            Caption = 'Size 37';
        }
        field(138; "Size 38"; Code[10])
        {
            Caption = 'Size 38';
        }
        field(139; "Size 39"; Code[10])
        {
            Caption = 'Size 39';
        }
        field(140; "Size 40"; Code[10])
        {
            Caption = 'Size 40';
        }
        field(201; "Create Variant Size 1"; Boolean)
        {
            Caption = 'Create Variant Size 1';
            ToolTip = 'Specifies the Size 1.';
        }
        field(202; "Create Variant Size 2"; Boolean)
        {
            Caption = 'Create Variant Size 2';
            ToolTip = 'Specifies the Size 2.';
        }
        field(203; "Create Variant Size 3"; Boolean)
        {
            Caption = 'Create Variant Size 3';
            ToolTip = 'Specifies the Size 3.';
        }
        field(204; "Create Variant Size 4"; Boolean)
        {
            Caption = 'Create Variant Size 4';
            ToolTip = 'Specifies the Size 4.';
        }
        field(205; "Create Variant Size 5"; Boolean)
        {
            Caption = 'Create Variant Size 5';
            ToolTip = 'Specifies the Size 5.';
        }
        field(206; "Create Variant Size 6"; Boolean)
        {
            Caption = 'Create Variant Size 6';
            ToolTip = 'Specifies the Size 6.';
        }
        field(207; "Create Variant Size 7"; Boolean)
        {
            Caption = 'Create Variant Size 7';
            ToolTip = 'Specifies the Size 7.';
        }
        field(208; "Create Variant Size 8"; Boolean)
        {
            Caption = 'Create Variant Size 8';
            ToolTip = 'Specifies the Size 8.';
        }
        field(209; "Create Variant Size 9"; Boolean)
        {
            Caption = 'Create Variant Size 9';
            ToolTip = 'Specifies the Size 9.';
        }
        field(210; "Create Variant Size 10"; Boolean)
        {
            Caption = 'Create Variant Size 10';
            ToolTip = 'Specifies the Size 10.';
        }
        field(211; "Create Variant Size 11"; Boolean)
        {
            Caption = 'Create Variant Size 11';
            ToolTip = 'Specifies the Size 11.';
        }
        field(212; "Create Variant Size 12"; Boolean)
        {
            Caption = 'Create Variant Size 12';
            ToolTip = 'Specifies the Size 12.';
        }
        field(213; "Create Variant Size 13"; Boolean)
        {
            Caption = 'Create Variant Size 13';
            ToolTip = 'Specifies the Size 13.';
        }
        field(214; "Create Variant Size 14"; Boolean)
        {
            Caption = 'Create Variant Size 14';
            ToolTip = 'Specifies the Size 14.';
        }
        field(215; "Create Variant Size 15"; Boolean)
        {
            Caption = 'Create Variant Size 15';
            ToolTip = 'Specifies the Size 15.';
        }
        field(216; "Create Variant Size 16"; Boolean)
        {
            Caption = 'Create Variant Size 16';
            ToolTip = 'Specifies the Size 16.';
        }
        field(217; "Create Variant Size 17"; Boolean)
        {
            Caption = 'Create Variant Size 17';
            ToolTip = 'Specifies the Size 17.';
        }
        field(218; "Create Variant Size 18"; Boolean)
        {
            Caption = 'Create Variant Size 18';
            ToolTip = 'Specifies the Size 18.';
        }
        field(219; "Create Variant Size 19"; Boolean)
        {
            Caption = 'Create Variant Size 19';
            ToolTip = 'Specifies the Size 19.';
        }
        field(220; "Create Variant Size 20"; Boolean)
        {
            Caption = 'Create Variant Size 20';
            ToolTip = 'Specifies the Size 20.';
        }
        field(221; "Create Variant Size 21"; Boolean)
        {
            Caption = 'Create Variant Size 21';
            ToolTip = 'Specifies the Size 21.';
        }
        field(222; "Create Variant Size 22"; Boolean)
        {
            Caption = 'Create Variant Size 22';
            ToolTip = 'Specifies the Size 22.';
        }
        field(223; "Create Variant Size 23"; Boolean)
        {
            Caption = 'Create Variant Size 23';
            ToolTip = 'Specifies the Size 23.';
        }
        field(224; "Create Variant Size 24"; Boolean)
        {
            Caption = 'Create Variant Size 24';
            ToolTip = 'Specifies the Size 24.';
        }
        field(225; "Create Variant Size 25"; Boolean)
        {
            Caption = 'Create Variant Size 25';
            ToolTip = 'Specifies the Size 25.';
        }
        field(226; "Create Variant Size 26"; Boolean)
        {
            Caption = 'Create Variant Size 26';
            ToolTip = 'Specifies the Size 26.';
        }
        field(227; "Create Variant Size 27"; Boolean)
        {
            Caption = 'Create Variant Size 27';
            ToolTip = 'Specifies the Size 27.';
        }
        field(228; "Create Variant Size 28"; Boolean)
        {
            Caption = 'Create Variant Size 28';
            ToolTip = 'Specifies the Size 28.';
        }
        field(229; "Create Variant Size 29"; Boolean)
        {
            Caption = 'Create Variant Size 29';
            ToolTip = 'Specifies the Size 29.';
        }
        field(230; "Create Variant Size 30"; Boolean)
        {
            Caption = 'Create Variant Size 30';
            ToolTip = 'Specifies the Size 30.';
        }
        field(231; "Create Variant Size 31"; Boolean)
        {
            Caption = 'Create Variant Size 31';
            ToolTip = 'Specifies the Size 31.';
        }
        field(232; "Create Variant Size 32"; Boolean)
        {
            Caption = 'Create Variant Size 32';
            ToolTip = 'Specifies the Size 32.';
        }
        field(233; "Create Variant Size 33"; Boolean)
        {
            Caption = 'Create Variant Size 33';
            ToolTip = 'Specifies the Size 33.';
        }
        field(234; "Create Variant Size 34"; Boolean)
        {
            Caption = 'Create Variant Size 34';
            ToolTip = 'Specifies the Size 34.';
        }
        field(235; "Create Variant Size 35"; Boolean)
        {
            Caption = 'Create Variant Size 35';
            ToolTip = 'Specifies the Size 35.';
        }
        field(236; "Create Variant Size 36"; Boolean)
        {
            Caption = 'Create Variant Size 36';
            ToolTip = 'Specifies the Size 36.';
        }
        field(237; "Create Variant Size 37"; Boolean)
        {
            Caption = 'Create Variant Size 37';
            ToolTip = 'Specifies the Size 37.';
        }
        field(238; "Create Variant Size 38"; Boolean)
        {
            Caption = 'Create Variant Size 38';
            ToolTip = 'Specifies the Size 38.';
        }
        field(239; "Create Variant Size 39"; Boolean)
        {
            Caption = 'Create Variant Size 39';
            ToolTip = 'Specifies the Size 39.';
        }
        field(240; "Create Variant Size 40"; Boolean)
        {
            Caption = 'Create Variant Size 40';
            ToolTip = 'Specifies the Size 40.';
        }
        field(300; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            ToolTip = 'Specifies the Colour Description.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Size Run", Colour)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

