/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407859 "Item Category Ext" extends "Item Category"
{
    // Fashion Keys:  Division
    // 
    // Fashion NOS,KONSI
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV TK 21.09.16 Felder 5407702 bis 5407706 angelegt da in 2017 BETA entfernt
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 09.12.2018 Feld 5079344Manage Product Groupsim Zuge des Upgrades auf BC 130 CU1 gelöscht
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 5079312 No. Series
    // beterna KWE 19.08.2019 - OnRename(), OnDelete() in COD5407851 ausgelagert

    fields
    {
        field(5079203; "Open Purchase Orders exists"; Boolean)
        {

            CalcFormula = Exist ("Purchase Line" WHERE("Document Type" = CONST(Order),
                                                       Type = CONST(Item),
                                                       "Item Category Code" = FIELD(Code)));
            Caption = 'Open Purchase Orders exists';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079204; "Def. Ident No. Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Ident No. Type';
            Description = 'FN';
            InitValue = EAN;
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;

            trigger OnValidate()
            var
                FashSetup_LT: Record "Fashion Setup";
            begin
                if "Def. Ident No. Type" = "Def. Ident No. Type"::"Single Ident" then begin
                    FashSetup_LT.Get();
                    FashSetup_LT.TestField("Single Ident Allowed");
                    FashSetup_LT.TestField("Disable Reservation", false);
                end;
            end;
        }
        field(5079205; "Def. Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Size Run';
            Description = 'FN';
            TableRelation = "Size Runs Total";
        }
        field(5079215; "Def. Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = Colour;
        }
        field(5079265; "Rounded Prices Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Rounded Prices Code';
            Description = 'FN';
            TableRelation = "Rounded Prices Header";

            trigger OnValidate()
            var
                RoundedPricesHeader_LT: Record "Rounded Prices Header";
            begin
                RoundedPricesHeader_LT.Get("Rounded Prices Code");
                RoundedPricesHeader_LT.TestField("Currency Code", '');
            end;
        }
        field(5079280; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Description = 'FN';
            TableRelation = Division;

            trigger OnValidate()
            var
                MainWaregroup_LT: Record "Main Waregroup";
                FashionSetup_LT: Record "Fashion Setup";
            begin
                if Division <> '' then begin
                    FashionSetup_LT.Get();
                    FashionSetup_LT.TestField("Division used");
                    if "Main Waregroup" <> '' then begin
                        FashionSetup_LT.TestField("Main Waregroups used");
                        MainWaregroup_LT.Get("Main Waregroup");
                        if MainWaregroup_LT.Division <> Division then
                            "Main Waregroup" := '';
                    end;
                end;
            end;
        }
        field(5079281; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Description = 'FN';
            TableRelation = "Main Waregroup";

            trigger OnValidate()
            var
                MainWaregroup_LT: Record "Main Waregroup";
                FashionSetup_LT: Record "Fashion Setup";
            begin
                if "Main Waregroup" <> '' then begin
                    FashionSetup_LT.Get();
                    FashionSetup_LT.TestField("Main Waregroups used");
                    MainWaregroup_LT.Get("Main Waregroup");
                    Division := MainWaregroup_LT.Division;
                end;
            end;
        }
        field(5079282; "Def. VAT Bus. PostingGr.(Pr.)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. VAT Bus. Posting Gr. (Price)';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079310; "Def. Calculation %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Calculation %';
            DecimalPlaces = 1 : 3;
            Description = 'FN';
        }
        field(5079311; "Def. Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Label Type';
            Description = 'FN';
            TableRelation = "Label Type";
        }
        field(5079312; "Def. No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. No. Series';
            Description = 'FN, beterna CLI 15.08.19 #1334';
            TableRelation = "No. Series";
        }
        field(5079313; "Price Class Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Class Code';
            Description = 'FN';
            TableRelation = "Price Classes".Code;
        }
        field(5079314; "Retail Trade Commission %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Trade Commission %';
            Description = 'FN';
        }
        field(5079341; Comment; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
            Description = 'FN';
        }
        field(5079342; "Manage Colours"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manage Colours';
            Description = 'FN';
            InitValue = true;
        }
        field(5079343; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            Description = 'FN';
        }
        field(5079345; "Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079346; "Base Unit of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Base Unit of Measure';
            Description = 'FN';
            TableRelation = "Unit of Measure";
        }
        field(5079347; "Quantity per Unit Of Measure"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity per Unit Of Measure';
            DecimalPlaces = 0 : 2;
            Description = 'FN';
            InitValue = 1;
        }
        field(5079348; "Manage Dimensions"; Boolean)
        {

            CalcFormula = Exist ("Fashion Default Dimension" WHERE("Table ID" = CONST(5722),
                                                                   "No." = FIELD(Code)));
            Caption = 'Manage Dimensions';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079402; Ingredient; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient';
            Description = 'FN';
        }
        field(5407700; "Retail Con. Def. Gen. P. P. G"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Def. Gen. Prod. Posting Group';
            Description = 'FN BEDAV CZ 12.02.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Product Posting Group".Code;
        }
        field(5407701; "Retail Con. Def. Inv. Post. G."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Def. Inventory Posting Group';
            Description = 'FN BEDAV CZ 12.02.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Inventory Posting Group".Code;
        }
        field(5407702; "Def. Gen. Prod. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Gen. Prod. Posting Group';
            Description = 'FN TK 21.09.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Product Posting Group".Code;
        }
        field(5407703; "Def. Inventory Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Inventory Posting Group';
            Description = 'FN TK 21.09.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Inventory Posting Group".Code;
        }
        field(5407704; "Def. Tax Group Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Tax Group Code';
            Description = 'FN TK 21.09.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Tax Group".Code;
        }
        field(5407705; "Def. Costing Method"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Costing Method';
            Description = 'FN TK 21.09.16';
            OptionCaption = 'FIFO,LIFO,Specific,Average,Standard';
            OptionMembers = FIFO,LIFO,Specific,"Average",Standard;
        }
        field(5407706; "Def. VAT Prod. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. VAT Prod. Posting Group';
            Description = 'FN TK 21.09.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Product Posting Group".Code;
        }
    }
}
