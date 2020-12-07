/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407868 "BET FN Phys Invt Ledg Ent Ext" extends "Phys. Inventory Ledger Entry"
{
    // Fashion Keys:  Item Category Code,Location Code,Posting Date
    //                Item No.,Phys Invt Counting Period Type,Posting Date
    // 
    // Fashion KONSI
    // 
    // BEDAV USC 17.10.14 - Key "Posting Date,Item Category Code,Location Code" geändert in "Item Category Code,Location Code,Posting Date"
    //                      neuer Key "Item No.,Phys Invt Counting Period Type,Posting Date"
    // BEDAV USC 15.10.15 - Anpassungen an neues Farbdatenmodell
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // beterna USC 28.02.2018 - #1074 Code10 => Code20 bei Item Category Code

    // Alte FN-Keys
    // key(Key5; "Item No.", "Phys Invt Counting Period Type", "Posting Date")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key6; "Item Category Code", "Location Code", "Posting Date")
    // {
    //     MaintainSIFTIndex = false;
    // }

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(5079225; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'FN';
        }
        field(5079226; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Description = 'FN';
            TableRelation = Vendor;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = "BET FN Season";
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            Description = 'FN';
            TableRelation = "BET FN Brand";
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            Description = 'FN';
        }
        field(5079316; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN, beterna USC 28.02.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 10".Code;
        }
        field(5079361; "BET FN Workdate"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Workdate';
            Description = 'FN';
        }
        field(5079362; "BET FN Worktime"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Worktime';
            Description = 'FN';
        }
        field(5079364; "BET FN Journal Template Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Journal Template Name';
            Description = 'FN';
            TableRelation = "Item Journal Template";
        }
        field(5079365; "BET FN Journal Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            Description = 'FN';
        }
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
    }

}
