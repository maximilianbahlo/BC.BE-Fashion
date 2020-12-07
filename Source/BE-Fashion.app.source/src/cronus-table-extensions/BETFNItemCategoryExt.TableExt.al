/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407859 "BET FN Item Category Ext" extends "Item Category"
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
        field(5079203; "BET FN Open Purch Ords Exist"; Boolean)
        {

            CalcFormula = Exist("Purchase Line" WHERE("Document Type" = CONST(Order),
                                                       Type = CONST(Item),
                                                       "Item Category Code" = FIELD(Code)));
            Caption = 'Open Purchase Orders exists';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079204; "BET FN Def Ident No Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Ident No. Type';
            Description = 'FN';
            InitValue = EAN;
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;

            trigger OnValidate()
            var
                FashSetup_LT: Record "BET FN Fashion Setup";
            begin
                if "BET FN Def Ident No Type" = "BET FN Def Ident No Type"::"Single Ident" then begin
                    FashSetup_LT.Get();
                    FashSetup_LT.TestField("Single Ident Allowed");
                    FashSetup_LT.TestField("Disable Reservation", false);
                end;
            end;
        }
        field(5079205; "BET FN Def Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Size Run';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Total";
        }
        field(5079215; "BET FN Def Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colour";
        }
        field(5079265; "BET FN Rounded Prices Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Rounded Prices Code';
            Description = 'FN';
            TableRelation = "BET FN Rounded Prices Header";

            trigger OnValidate()
            var
                RoundedPricesHeader_LT: Record "BET FN Rounded Prices Header";
            begin
                RoundedPricesHeader_LT.Get("BET FN Rounded Prices Code");
                RoundedPricesHeader_LT.TestField("Currency Code", '');
            end;
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Description = 'FN';
            TableRelation = "BET FN Division";

            trigger OnValidate()
            var
                MainWaregroup_LT: Record "BET FN Main Waregroup";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                if "BET FN Division" <> '' then begin
                    FashionSetup_LT.Get();
                    FashionSetup_LT.TestField("Division used");
                    if "BET FN Main Waregroup" <> '' then begin
                        FashionSetup_LT.TestField("Main Waregroups used");
                        MainWaregroup_LT.Get("BET FN Main Waregroup");
                        if MainWaregroup_LT.Division <> "BET FN Division" then
                            "BET FN Main Waregroup" := '';
                    end;
                end;
            end;
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Description = 'FN';
            TableRelation = "BET FN Main Waregroup";

            trigger OnValidate()
            var
                MainWaregroup_LT: Record "BET FN Main Waregroup";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                if "BET FN Main Waregroup" <> '' then begin
                    FashionSetup_LT.Get();
                    FashionSetup_LT.TestField("Main Waregroups used");
                    MainWaregroup_LT.Get("BET FN Main Waregroup");
                    "BET FN Division" := MainWaregroup_LT.Division;
                end;
            end;
        }
        field(5079282; "BET FN Def VAT Bus Post Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. VAT Bus. Posting Gr. (Price)';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079310; "BET FN Def Calculation Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Calculation %';
            DecimalPlaces = 1 : 3;
            Description = 'FN';
        }
        field(5079311; "BET FN Def Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Label Type';
            Description = 'FN';
            TableRelation = "BET FN Label Type";
        }
        field(5079312; "BET FN Def No Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. No. Series';
            Description = 'FN, beterna CLI 15.08.19 #1334';
            TableRelation = "No. Series";
        }
        field(5079313; "BET FN Price Class Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Class Code';
            Description = 'FN';
            TableRelation = "BET FN Price Classification".Code;
        }
        field(5079314; "BET FN Retail Trade Comm Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Trade Commission %';
            Description = 'FN';
        }
        field(5079341; "BET FN Comment"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
            Description = 'FN';
        }
        field(5079342; "BET FN Manage Colours"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manage Colours';
            Description = 'FN';
            InitValue = true;
        }
        field(5079343; "BET FN Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            Description = 'FN';
        }
        field(5079345; "BET FN Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079346; "BET FN Base Unit Of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Base Unit of Measure';
            Description = 'FN';
            TableRelation = "Unit of Measure";
        }
        field(5079347; "BET FN Quantity Per Ut Of Meas"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity per Unit Of Measure';
            DecimalPlaces = 0 : 2;
            Description = 'FN';
            InitValue = 1;
        }
        field(5079348; "BET FN Manage Dims"; Boolean)
        {

            CalcFormula = Exist("BET FN Fashion Default Dim" WHERE("Table ID" = CONST(5722),
                                                                   "No." = FIELD(Code)));
            Caption = 'Manage Dimensions';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079402; "BET FN Ingredient"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient';
            Description = 'FN';
        }
        field(5407700; "BET FN Rtl Con Def Gen Prod PG"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Def. Gen. Prod. Posting Group';
            Description = 'FN BEDAV CZ 12.02.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Product Posting Group".Code;
        }
        field(5407701; "BET FN Rtl Con Def Inv Prod PG"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Def. Inventory Posting Group';
            Description = 'FN BEDAV CZ 12.02.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Inventory Posting Group".Code;
        }
        field(5407702; "BET FN Def Gen Prod Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Gen. Prod. Posting Group';
            Description = 'FN TK 21.09.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Product Posting Group".Code;
        }
        field(5407703; "BET FN Def Inventory Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Inventory Posting Group';
            Description = 'FN TK 21.09.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Inventory Posting Group".Code;
        }
        field(5407704; "BET FN Def Tax Group Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Tax Group Code';
            Description = 'FN TK 21.09.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Tax Group".Code;
        }
        field(5407705; "BET FN Def Costing Method"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Def. Costing Method';
            Description = 'FN TK 21.09.16';
            OptionCaption = 'FIFO,LIFO,Specific,Average,Standard';
            OptionMembers = FIFO,LIFO,Specific,"Average",Standard;
        }
        field(5407706; "BET FN Def VAT Prod Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Def. VAT Prod. Posting Group';
            Description = 'FN TK 21.09.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Product Posting Group".Code;
        }
    }
}
