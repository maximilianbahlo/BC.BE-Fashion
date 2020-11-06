/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407870 "Phys. Invt. Order L. Ext" extends "Phys. Invt. Order Line"
{
    // Fashion KONSI
    // 
    // BEDAV FL 26.09.14 DIM vom Lagerort
    // BEDAV FL 26.09.14 Brutto VK-Preis (MW) aus der VK-Preistabelle über die "Lagerort Preisgruppe" am Lagerort
    // 
    // BEDAV USC 09.10.14 in Fkt. GetEANValues_FN Colour-Feld korrigiert
    // BEDAV SF 29.03.15 Merge
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 22.02.16 Zentrale EAN FKT.
    // Fashion CZ 31.05.16 Testfield auskommentiert
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert
    // beterna CLI 22.05.19 Upgrade BC140RTM: - FN-Code aus altem Objekt (TAB5005351) ³bernommen
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna CLI 01.08.19 Code-Isolierung: FN-Funktionen in COD5138723 "Phys. Invt. Order Line Funct." ausgelagert, Funktionsaufrufe angepasst:
    //                                                 - GetVariant_FN
    //                                                 - CheckChangeOK_FN
    //                                                 - GetEANValues_FN
    //                                                 - CalcCostAmount_FN
    //                                                 - GetEAN_FN
    // beterna CLI 19.08.19 Code-Isolierung: FN-Code in COD5138723 "Phys. Invt. Order Line Funct." ausgelagert:
    //                                                 - Item No. - OnValidate
    //                                                 - Variant Code - OnValidate
    //                                                 - Location Code - OnValidate
    //                                                 - Unit Cost - OnValidate
    // beterna KWE 05.09.2019 - "CreateDim" FN-Code in COD5232613 ausgelagert
    // beterna KWE 06.09.2019 - Location Code - OnValidate() in COD5232613 ausgelagert

    fields
    {
        field(5079204; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;

            trigger OnValidate()
            var
                ItemCat_LT: Record "Item Category";
                Item: Record Item;
            begin
                if ("Item No." <> '') then begin
                    if Item."No." <> "Item No." then
                        Item.Get("Item No.");

                    TestField("Ident Numbers Type", Item."Ident Numbers Type");
                end else
                    if "Item Category Code" <> '' then begin
                        ItemCat_LT.Get("Item Category Code");
                        TestField("Ident Numbers Type", ItemCat_LT."Def. Ident No. Type");
                    end;
            end;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                SizesAssi_LT: Record "Sizes Assigned";
                PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
            begin
                if (CurrFieldNo = FieldNo("Size Run")) and ("Size Run" <> xRec."Size Run") then
                    TestField("EAN-Code", '');

                if "Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "Size Run");
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                        Validate(Size, SizesAssi_LT.Size);
                end;
                PhysInvtOrderLineFunct_LC.GetVariant_FN(Rec);
                PhysInvtOrderLineFunct_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
            begin
                if (CurrFieldNo = FieldNo(Size)) and (Size <> xRec.Size) then
                    TestField("EAN-Code", '');

                PhysInvtOrderLineFunct_LC.GetVariant_FN(Rec);
                PhysInvtOrderLineFunct_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079208; "Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount';
        }
        field(5079209; "No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            TableRelation = Item WHERE("No. 2" = FIELD("No. 2"));
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
            begin
                if (CurrFieldNo = FieldNo(Colour)) and (Colour <> xRec.Colour) then
                    TestField("EAN-Code", '');

                PhysInvtOrderLineFunct_LC.GetVariant_FN(Rec);
                PhysInvtOrderLineFunct_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079217; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            Editable = false;
            TableRelation = "Statistic Colour";
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = IF ("Item No." = FILTER(<> '')) EAN.Code WHERE("Item No." = FIELD("Item No."))
            ELSE
            IF ("Item No." = FILTER(= '')) EAN.Code;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
            begin
                if "EAN-Code" <> '' then
                    PhysInvtOrderLineFunct_LC.GetEANValues_FN("EAN-Code", Rec);
            end;
        }
        field(5079230; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = Season;
        }
        field(5079265; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
        }
        field(5079280; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Code';
            Editable = false;
            TableRelation = Division;
        }
        field(5079281; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "Main Waregroup";
        }
        field(5079310; "Label Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Label Price';
        }
        field(5079315; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
    }
}
