table 5079356 "Fashion Reporting Setup"
{
    Caption = 'Fashion Reporting Setup';

    fields
    {
        field(1; "User ID"; Code[50])
        {
            Caption = 'User ID';
        }
        field(10; "Filter Text"; Text[30])
        {
            Caption = 'Filter Text';
            Description = 'Dynamische KER';
        }
        field(11; "Filter Text 2"; Text[30])
        {
            Caption = 'Filter Text 2';
            Description = 'Dynamische KER';
        }
        field(12; "Filter Location"; Text[30])
        {
            Caption = 'Filter Location';
            Description = 'Dynamische KER';
        }
        field(13; "Filter Vendor"; Text[30])
        {
            Caption = 'Filter Vendor';
            Description = 'Dynamische KER';
        }
        field(14; "Filter Inv.-Posting Group"; Text[30])
        {
            Caption = 'Filter Inv.-Posting Group';
            Description = 'Dynamische KER';
        }
        field(15; "Filter Division"; Text[30])
        {
            Caption = 'Filter Division';
            Description = 'Dynamische KER';
        }
        field(16; "Filter Main Waregroup"; Text[30])
        {
            Caption = 'Filter Main Waregroup';
            Description = 'Dynamische KER';
        }
        field(17; "Filter Waregroup"; Text[30])
        {
            Caption = 'Filter Waregroup';
            Description = 'Dynamische KER';
        }
        field(18; "Filter Item"; Text[30])
        {
            Caption = 'Filter Item';
            Description = 'Dynamische KER';
        }
        field(19; "Filter Colour"; Text[30])
        {
            Caption = 'Filter Colour';
            Description = 'Dynamische KER';
        }
        field(20; "Filter SizeRun"; Text[30])
        {
            Caption = 'Filter SizeRun';
            Description = 'Dynamische KER';
        }
        field(21; "Filter Size"; Text[30])
        {
            Caption = 'Filter Size';
            Description = 'Dynamische KER';
        }
        field(22; "Filter Season"; Text[150])
        {
            Caption = 'Filter Season';
            Description = 'Dynamische KER';
        }
        field(23; "Filter Price"; Text[30])
        {
            Caption = 'Filter Price';
            Description = 'Dynamische KER';
        }
        field(24; "Filter Purchaser"; Text[30])
        {
            Caption = 'Filter Purchaser';
            Description = 'Dynamische KER';
        }
        field(25; "From Date"; Date)
        {
            Caption = 'From Date';
            Description = 'Dynamische KER';
        }
        field(26; "To Date"; Date)
        {
            Caption = 'To Date';
            Description = 'Dynamische KER';
        }
        field(27; "Print By"; Option)
        {
            Caption = 'Print By';
            Description = 'Dynamische KER';
            OptionCaption = ' ,Location,Vendor,Area,Division,Main Waregroup,Waregroup,Season,Month';
            OptionMembers = " ",Location,Vendor,"Area",Division,"Main Waregroup",Waregroup,Season,Month;
        }
        field(28; Dataitem; Option)
        {
            Caption = 'Dataitem';
            Description = 'Dynamische KER';
            OptionCaption = ' ,Location,Vendor,Area,Division,Main Waregroup,Waregroup,Season,Month';
            OptionMembers = " ",Location,Vendor,"Area",Division,"Main Waregroup",Waregroup,Season,Month;
        }
        field(29; "Print Main Waregroup"; Boolean)
        {
            Caption = 'Print Main Waregroup';
            Description = 'Dynamische KER';
        }
        field(30; "Print Waregroup"; Boolean)
        {
            Caption = 'Print Waregroup';
            Description = 'Dynamische KER';
        }
        field(31; "Print Item Category"; Boolean)
        {
            Caption = 'Print Item Category';
            Description = 'Dynamische KER';
        }
        field(32; "Print VP"; Boolean)
        {
            Caption = 'Print VP';
            Description = 'Dynamische KER';
        }
        field(33; "Print Year"; Boolean)
        {
            Caption = 'Print Year';
            Description = 'Dynamische KER';
        }
        field(34; "Print PreviousYear"; Boolean)
        {
            Caption = 'Print PreviousYear';
            Description = 'Dynamische KER';
        }
        field(35; "Skip Empty"; Boolean)
        {
            Caption = 'Skip Empty';
            Description = 'Dynamische KER';
        }
        field(36; "Data Entry Type"; Option)
        {
            Caption = 'Data Entry Type';
            Description = 'Dynamische KER';
            InitValue = "Entry-Table";
            OptionCaption = 'KER-Table,Entry-Table';
            OptionMembers = "KER-Table","Entry-Table";
        }
        field(37; "Print LUG"; Boolean)
        {
            Caption = 'Print LUG';
            Description = 'Dynamische KER';
        }
        field(38; "Pos. Adjustm. as Purchase"; Boolean)
        {
            Caption = 'Pos. Adjustm. as Purchase';
            Description = 'Dynamische KER';
        }
        field(39; "From Date VP"; Date)
        {
            Caption = 'From Date VP';
            Description = 'Dynamische KER';
        }
        field(40; "To Date VP"; Date)
        {
            Caption = 'To Date VP';
            Description = 'Dynamische KER';
        }
        field(41; "Dataitem 2"; Option)
        {
            Caption = 'Dataitem 2';
            Description = 'Dynamische KER';
            OptionCaption = ' ,Location,Vendor,Area,Division,Main Waregroup,Waregroup,Season,Month';
            OptionMembers = " ",Location,Vendor,"Area",Division,"Main Waregroup",Waregroup,Season,Month;
        }
        field(42; "Filter Text 3"; Text[30])
        {
            Caption = 'Filter Text 3';
            Description = 'Dynamische KER';
        }
        field(43; "Vendor Own Brand"; Option)
        {
            Caption = 'Vendor Own Brand';
            Description = 'Dynamische KER';
            OptionCaption = 'Yes,No,All';
            OptionMembers = Yes,No,All;
        }
        field(44; "Show Part of Total"; Boolean)
        {
            Caption = 'Show Part of Total';
            Description = 'Dynamische KER';
        }
        field(45; "Calculation Type"; Option)
        {
            Caption = 'Calculation Type';
            OptionCaption = 'Bottom Up,Top Down';
            OptionMembers = "Bottom Up","Top Down";
        }
        field(50; "Option Type"; Option)
        {
            Caption = 'Option Type';
            Description = 'Tagesstatistik';
            OptionCaption = 'Division,Main Waregroup';
            OptionMembers = Division,"Main Waregroup";
        }
        field(51; "Option Type 2"; Option)
        {
            Caption = 'Option Type 2';
            Description = 'Tagesstatistik';
            OptionCaption = 'Values,Quantities';
            OptionMembers = Values,Quantities;
        }
        field(52; "Option Type 3"; Option)
        {
            Caption = 'Option Type 3';
            Description = 'Tagesstatistik';
            OptionCaption = 'Day,Period,Calender Week';
            OptionMembers = Day,Period,"Calender Week";
        }
        field(53; "Date Filter From"; Date)
        {
            Caption = 'Date Filter From';
            Description = 'Tagesstatistik';
        }
        field(54; "Date Filter To"; Date)
        {
            Caption = 'Date Filter To';
            Description = 'Tagesstatistik';
        }
        field(55; "Date Filter From Pre.-Year"; Date)
        {
            Caption = 'Date Filter From Pre.-Year';
            Description = 'Tagesstatistik';
        }
        field(56; "Date Filter To Pre.-Year"; Date)
        {
            Caption = 'Date Filter To Pre.-Year';
            Description = 'Tagesstatistik';
        }
        field(57; "Current Week No."; Integer)
        {
            Caption = 'Current Week No.';
            Description = 'Tagesstatistik';
        }
        field(58; "Year (No.)"; Integer)
        {
            Caption = 'Year (No.)';
            Description = 'Tagesstatistik';
        }
        field(59; "Print Percents"; Boolean)
        {
            Caption = 'Print Percents';
            Description = 'Tagesstatistik';
        }
        field(60; "Show Ressources"; Boolean)
        {
            Caption = 'Show Ressources';
            Description = 'Tagesstatistik';
        }
        field(70; "Filter Text (Season List)"; Text[150])
        {
            Caption = 'Filter Text (Season List)';
            Description = 'Saisonabverkaufsliste';
        }
        field(71; "From Date (Season List)"; Date)
        {
            Caption = 'From Date (Season List)';
            Description = 'Saisonabverkaufsliste';
        }
        field(72; "To Date (Season List)"; Date)
        {
            Caption = 'To Date (Season List)';
            Description = 'Saisonabverkaufsliste';
        }
        field(73; "Season Filter (Season List)"; Code[150])
        {
            Caption = 'Season Filter (Season List)';
            Description = 'Saisonabverkaufsliste';
        }
        field(74; "Dataitem (Season List)"; Option)
        {
            Caption = 'Dataitem (Season List)';
            Description = 'Saisonabverkaufsliste';
            OptionCaption = ' ,Area,Division,Main Waregroup,Waregroup';
            OptionMembers = " ","Area",Division,"Main Waregroup",Waregroup;
        }
        field(75; "Pos. Adjustm. as Purchase (SL)"; Boolean)
        {
            Caption = 'Pos. Adjustm. as Purchase (SL)';
            Description = 'Saisonabverkaufsliste';
        }
        field(76; "Vendor Filter (Season List)"; Text[150])
        {
            Caption = 'Vendor Filter (Season List)';
            Description = 'Saisonabverkaufsliste';
        }
        field(77; "Location Filter (Season List)"; Text[150])
        {
            Caption = 'Location Filter (Season List)';
            Description = 'Saisonabverkaufsliste';
        }
        field(78; "Dataitem 2 (Season List)"; Option)
        {
            Caption = 'Dataitem2 (Season List)';
            Description = 'Saisonabverkaufsliste';
            OptionCaption = ' ,Item';
            OptionMembers = " ",Item;
        }
        field(79; "Filter Text2 (Season List)"; Text[150])
        {
            Caption = 'Filter Text2 (Season List)';
            Description = 'Saisonabverkaufsliste';
        }
        field(80; "Hits/Flops Sorting"; Option)
        {
            Caption = 'Hits/Flops Sorting';
            Description = 'Saisonabverkaufsliste';
            OptionCaption = 'Vendor,Sale Quantity,Sale realized,Inventory,Season Inventory,Season Receipt Qty.,Season Receipt Cost,Season Sale Qty.,Season Sale realized';
            OptionMembers = Vendor,"Sale Quantity","Sale realized",Inventory,"Season Inventory","Season Receipt Qty.","Season Receipt Cost","Season Sale Qty.","Season Sale realized";
        }
        field(81; "Hits/Flops Sorting 2"; Option)
        {
            Caption = 'Hits/Flops Sorting 2';
            Description = 'Saisonabverkaufsliste';
            OptionCaption = 'Item,Sale Quantity,Sale realized,Inventory,Season Inventory,Season Receipt Qty.,Season Receipt Cost,Season Sale Qty.,Season Sale realized';
            OptionMembers = Item,"Sale Quantity","Sale realized",Inventory,"Season Inventory","Season Receipt Qty.","Season Receipt Cost","Season Sale Qty.","Season Sale realized";
        }
        field(82; "Hits/Flops"; Option)
        {
            Caption = 'Hits/Flops';
            Description = 'Saisonabverkaufsliste';
            OptionCaption = 'Hits,Flops';
            OptionMembers = Hits,Flops;
        }
        field(83; "Maximum Nos. (Season List)"; Integer)
        {
            Caption = 'Maximum Nos. (Season List)';
            Description = 'Saisonabverkaufsliste';
        }
        field(90; "Filter Text (Age Stat.)"; Text[150])
        {
            Caption = 'Filter Text (Age Stat.)';
            Description = 'Altersgruppenstatistik';
        }
        field(91; "ADate AGS"; Date)
        {
            Caption = 'ADate AGS';
            Description = 'Altersgruppenstatistik';
        }
        field(92; "VDate AGS"; Date)
        {
            Caption = 'VDate AGS';
            Description = 'Altersgruppenstatistik';
        }
        field(93; "ASeason AGS"; Code[150])
        {
            Caption = 'ASeason AGS';
            Description = 'Altersgruppenstatistik';
        }
        field(94; "Dataitem  (Age Stat.)"; Option)
        {
            Caption = 'Dataitem  (Age Stat.)';
            Description = 'Altersgruppenstatistik';
            OptionCaption = ' ,Area,Division,Main Waregroup,Waregroupe,Vendor,Location';
            OptionMembers = " ","Area",Division,"Main Waregroup",Waregroupe,Vendor,Location;
        }
        field(95; "Print By (Age Stat.)"; Option)
        {
            Caption = 'Print By (Age Stat.)';
            Description = 'Altersgruppenstatistik';
            OptionCaption = ' ,Location';
            OptionMembers = " ",Location;
        }
        field(96; "Filter Text2 (Age Stat.)"; Text[150])
        {
            Caption = 'Filter Text2 (Age Stat.)';
            Description = 'Altersgruppenstatistik';
        }
        field(97; "Location Filter (Age Stat.)"; Text[150])
        {
            Caption = 'Location Filter (Age Stat.)';
            Description = 'Altersgruppenstatistik';
        }
        field(110; "Filter Text (Size Stat.)"; Text[150])
        {
            Caption = 'Filter Text (Size Stat.)';
            Description = 'Größenstatistik';
        }
        field(111; "Dataitem (Size Stat.)"; Option)
        {
            Caption = 'Dataitem (Size Stat.)';
            Description = 'Größenstatistik';
            OptionCaption = 'Company,Area,Division,Main Waregroup,Waregroupe,Item';
            OptionMembers = Company,"Area",Division,"Main Waregroup",Waregroupe,Item;
        }
        field(112; "From Date  (Size Stat.)"; Date)
        {
            Caption = 'From Date  (Size Stat.)';
            Description = 'Größenstatistik';
        }
        field(113; "To Date  (Size Stat.)"; Date)
        {
            Caption = 'To Date  (Size Stat.)';
            Description = 'Größenstatistik';
        }
        field(114; "Location Filter (Size Stat.)"; Text[150])
        {
            Caption = 'Location Filter (Size Stat.)';
            Description = 'Größenstatistik';
        }
        field(115; "Season Filter (Size Stat.)"; Text[150])
        {
            Caption = 'Season Filter (Size Stat.)';
            Description = 'Größenstatistik';
        }
        field(120; "Flops  (Size Stat.)"; Boolean)
        {
            Caption = 'Flops  (Size Stat.)';
            Description = 'Artikel-Renner-Penner';
        }
        field(121; "Sorting Way (Size Stat.)"; Option)
        {
            Caption = 'Sorting Way (Size Stat.)';
            Description = 'Artikel-Renner-Penner';
            OptionCaption = 'Item,Quote,Sale(LCY),Sale(Quantity),Inventory,LUG';
            OptionMembers = Item,Quote,"Sale(LCY)","Sale(Quantity)",Inventory,LUG;
        }
        field(122; "Maximun Nos. (Size Stat.)"; Integer)
        {
            Caption = 'Maximun Nos. (Size Stat.)';
            Description = 'Artikel-Renner-Penner';
        }
        field(130; "Filter Text (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Text (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(131; "Filter Text2 (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Text2 (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(132; "Filter Location (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Location (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(133; "Filter Vendor (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Vendor (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(134; "Filter Inv.-Post.-Group (OS)"; Text[30])
        {
            Caption = 'Filter Inv.-Post.-Group (OS)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(135; "Filter Division (OS)"; Text[30])
        {
            Caption = 'Filter Division (OS)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(136; "Filter Main Waregroup (OS)"; Text[30])
        {
            Caption = 'Filter Main Waregroup (OS)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(137; "Filter Waregroup (OS)"; Text[30])
        {
            Caption = 'Filter Waregroup (OS)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(138; "Filter Item (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Item (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(139; "Filter Colour (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Colour (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(140; "Filter Size Run (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Size Run (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(141; "Filter Size (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Size (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(142; "Filter Season (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Season (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(143; "Filter Price (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Price (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(144; "Filter Purchaser (Order Stat.)"; Text[30])
        {
            Caption = 'Filter Purchaser (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(145; "Start Date (Order Stat.)"; Date)
        {
            Caption = 'Start Date (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
        }
        field(146; "Print By (Order Stat.)"; Option)
        {
            Caption = 'Print By (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
            OptionCaption = ' ,Location,Vendor,Area,Division,Main Waregroup,Waregroup';
            OptionMembers = " ",Location,Vendor,"Area",Division,"Main Waregroup",Waregroup;
        }
        field(147; "Dataitem  (Order Stat.)"; Option)
        {
            Caption = 'Dataitem  (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
            OptionCaption = ' ,Location,Vendor,Area,Division,Main Waregroup,Waregroup';
            OptionMembers = " ",Location,Vendor,"Area",Division,"Main Waregroup",Waregroup;
        }
        field(148; "Periods (Order Stat.)"; Option)
        {
            Caption = 'Periods (Order Stat.)';
            Description = 'Dynamische Orderrückstandsliste';
            OptionCaption = 'Day,Week,Month,Quarter,Year';
            OptionMembers = Day,Week,Month,Quarter,Year;
        }
        field(150; "Dataitem WB"; Option)
        {
            Caption = 'Dataitem WB';
            OptionCaption = ' ,Division,Main Waregroupe,Waregroupe,Sub Waregroupe';
            OptionMembers = " ",Division,"Main Waregroupe",Waregroupe,"Sub Waregroupe";
        }
        field(151; "Filter Evaluation Level WB"; Text[30])
        {
            Caption = 'Filter Evaluation Level WB';
        }
        field(152; "Filter Date WB"; Date)
        {
            Caption = 'Filter Date WB';
        }
        field(153; "Filter Season WB"; Text[30])
        {
            Caption = 'Filter Season WB';
        }
        field(154; "Filter Location WB"; Text[30])
        {
            Caption = 'Filter Location WB';
        }
    }

    keys
    {
        key(Key1; "User ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

