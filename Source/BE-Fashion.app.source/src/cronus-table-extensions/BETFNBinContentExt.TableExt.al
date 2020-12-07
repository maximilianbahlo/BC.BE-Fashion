/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407845 "BET FN Bin Content Ext" extends "Bin Content"
{
    // Fashion WHS
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // WHS BEDAV FL 14.03.16 ShowBinContentsForZone
    // BEDAV FL 05.04.16 Fkt. SetInventoryDataOnBinContent
    // BEDAV CLI 06.04.16 Prüfung Lagermitarbeiter
    // beterna USC 28.02.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeGetWhseLocation_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Code-Isolierung: - FN-Events vom 21.03.19 durch Standard-Events aus zukünftigem Release ersetzt
    // beterna CLI 31.07.19 Code-Isolierung: - FN-Funktionen in COD 5138717 "Bin Content Functions" ausgelagert:
    //                                             - ShowBinContentsForZone_FN
    //                                             - SetInventoryDataOnBinContent_FN
    // beterna CLI 12.08.19 Merge BC140RTM auf BC140CU2
    // beterna KWE 26.08.2019 - OnInsert(), OnDelete(), OnRename(), Variant Code - OnValidate(),
    //                          Zone Code - OnValidate(), Item No. - OnValidate() in COD5407787 ausgelagert
    //                        - "OnBeforeCheckManualChange_FN", "OnValidateItemNoOnAfterValidateUoMCode_FN",
    //                          "OnValidateItemNoOnBeforeValidateVariantCode_FN" angelegt
    // beterna KWE 06.01.2020 - Events aus BC15CU2 übernommen

    fields
    {
        field(5232650; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN WHS';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
            begin
                // Fashion WHS...
                WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(Rec, FieldNo("BET FN Size Run"));
                //...Fashion WHS
            end;
        }
        field(5232651; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN WHS';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));

            trigger OnValidate()
            var
                WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
            begin
                // Fashion WHS...
                WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(Rec, FieldNo("BET FN Size"));
                //...Fashion WHS
            end;
        }
        field(5232652; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN WHS BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
            begin
                // Fashion WHS...
                WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(Rec, FieldNo("BET FN Colour"));
                //...Fashion WHS
            end;
        }
        field(5232653; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description';
            Description = 'FN WHS, BEDAV USC 22.09.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232654; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN WHS, beterna USC 28.02.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5232655; "BET FN Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
            Description = 'FN WHS';
        }
        field(5232656; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN WHS';
        }
        field(5232657; "BET FN Zone Description"; Text[100])
        {

            CalcFormula = Lookup(Zone.Description WHERE("Location Code" = FIELD("Location Code"),
                                                         Code = FIELD("Zone Code")));
            Caption = 'Zone Description';
            Description = 'FN WHS, BEDAV USC 22.09.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232658; "BET FN Bin Description"; Text[100])
        {

            CalcFormula = Lookup(Bin.Description WHERE("Location Code" = FIELD("Location Code"),
                                                        Code = FIELD("Bin Code")));
            Caption = 'Bin Description';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232659; "BET FN First EAN"; Code[20])
        {

            CalcFormula = Lookup("BET FN EAN".Code WHERE("Item No." = FIELD("Item No."),
                                                 "Variant Code" = FIELD("Variant Code")));
            Caption = 'First EAN';
            Description = 'FN WHS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232670; "BET FN Last Physical Invt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Date';
            Description = 'FN WHS';
        }
        field(5232671; "BET FN Last Physical Invt User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. User';
            Description = 'FN WHS';
            TableRelation = "Warehouse Employee"."User ID";
        }
        field(5232672; "BET FN Last Physical Invt Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Time';
            Description = 'FN WHS';
        }
        field(5232680; "BET FN Registering Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Registering Date';
            Description = 'FN WHS';
        }
    }
}
