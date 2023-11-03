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
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            NotBlank = true;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(3; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            Numeric = true;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(101; "Size 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(102; "Size 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(103; "Size 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(104; "Size 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(105; "Size 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(106; "Size 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(107; "Size 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(108; "Size 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(109; "Size 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(110; "Size 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(111; "Size 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(112; "Size 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(113; "Size 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(114; "Size 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(115; "Size 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(116; "Size 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(117; "Size 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(118; "Size 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(119; "Size 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(120; "Size 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
        }
        field(121; "Size 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 21';
        }
        field(122; "Size 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 22';
        }
        field(123; "Size 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 23';
        }
        field(124; "Size 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 24';
        }
        field(125; "Size 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 25';
        }
        field(126; "Size 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 26';
        }
        field(127; "Size 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 27';
        }
        field(128; "Size 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 28';
        }
        field(129; "Size 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 29';
        }
        field(130; "Size 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 30';
        }
        field(131; "Size 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 31';
        }
        field(132; "Size 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 32';
        }
        field(133; "Size 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 33';
        }
        field(134; "Size 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 34';
        }
        field(135; "Size 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 35';
        }
        field(136; "Size 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 36';
        }
        field(137; "Size 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 37';
        }
        field(138; "Size 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 38';
        }
        field(139; "Size 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 39';
        }
        field(140; "Size 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 40';
        }
        field(201; "Create Variant Size 1"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 1';
        }
        field(202; "Create Variant Size 2"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 2';
        }
        field(203; "Create Variant Size 3"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 3';
        }
        field(204; "Create Variant Size 4"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 4';
        }
        field(205; "Create Variant Size 5"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 5';
        }
        field(206; "Create Variant Size 6"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 6';
        }
        field(207; "Create Variant Size 7"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 7';
        }
        field(208; "Create Variant Size 8"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 8';
        }
        field(209; "Create Variant Size 9"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 9';
        }
        field(210; "Create Variant Size 10"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 10';
        }
        field(211; "Create Variant Size 11"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 11';
        }
        field(212; "Create Variant Size 12"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 12';
        }
        field(213; "Create Variant Size 13"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 13';
        }
        field(214; "Create Variant Size 14"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 14';
        }
        field(215; "Create Variant Size 15"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 15';
        }
        field(216; "Create Variant Size 16"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 16';
        }
        field(217; "Create Variant Size 17"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 17';
        }
        field(218; "Create Variant Size 18"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 18';
        }
        field(219; "Create Variant Size 19"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 19';
        }
        field(220; "Create Variant Size 20"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 20';
        }
        field(221; "Create Variant Size 21"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 21';
        }
        field(222; "Create Variant Size 22"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 22';
        }
        field(223; "Create Variant Size 23"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 23';
        }
        field(224; "Create Variant Size 24"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 24';
        }
        field(225; "Create Variant Size 25"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 25';
        }
        field(226; "Create Variant Size 26"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 26';
        }
        field(227; "Create Variant Size 27"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 27';
        }
        field(228; "Create Variant Size 28"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 28';
        }
        field(229; "Create Variant Size 29"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 29';
        }
        field(230; "Create Variant Size 30"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 30';
        }
        field(231; "Create Variant Size 31"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 31';
        }
        field(232; "Create Variant Size 32"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 32';
        }
        field(233; "Create Variant Size 33"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 33';
        }
        field(234; "Create Variant Size 34"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 34';
        }
        field(235; "Create Variant Size 35"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 35';
        }
        field(236; "Create Variant Size 36"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 36';
        }
        field(237; "Create Variant Size 37"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 37';
        }
        field(238; "Create Variant Size 38"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 38';
        }
        field(239; "Create Variant Size 39"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 39';
        }
        field(240; "Create Variant Size 40"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Variant Size 40';
        }
        field(300; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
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

