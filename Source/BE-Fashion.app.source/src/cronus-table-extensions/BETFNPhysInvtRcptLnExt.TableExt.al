/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407872 "BET FN Phys Invt Rcpt Ln Ext" extends "Phys. Invt. Record Line"
{
    // Fashion BEM,KONSI
    // 
    // BEDAV BSF 25.02.2015 - Vendor statt House Colour
    // BEDAV SF 29.03.15 Merge
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 22.02.16 Zentrale EAN FKT.
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna CLI 31.07.19 Code-Isolierung: - FN-Funktionen in COD5138721 "Phys. Invt. Record Line Func." ausgelagert:
    //                                                 - GetVariant_FN
    //                                                 - CheckChangeOK_FN
    //                                                 - GetEANValues_FN
    //                                                 - GetEAN_FN
    // beterna CLI 23.08.19 Code-Isolierung: - FN-Code in COD5138721 "Phys. Invt. Record Line Func." ausgelagert
    //                                       - FN-Event "OnAfterInitItemNo_FN" eingefügt
    // beterna KWE 06.09.2019 - Item No. - OnValidate() auf Cronus zurückgesetzt
    // beterna KWE 06.01.2020 - Event aus bc15cu2 übernommen


    fields
    {
        field(5079202; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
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

                    TestField("BET FN Identification Nos Type", Item."BET FN Identification Nos Type");
                end else
                    if "BET FN Item Category Code" <> '' then begin
                        ItemCat_LT.Get("BET FN Item Category Code");
                        TestField("BET FN Identification Nos Type", ItemCat_LT."BET FN Def Ident No Type");
                    end;
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                SizesAssi_LT: Record "BET FN Sizes Assigned";
                PhysInvtRecordLineFunc_LC: Codeunit "BET FN Phys Invt Rec Ln Func";
            begin
                if (CurrFieldNo = FieldNo("BET FN Size Run")) and ("BET FN Size Run" <> xRec."BET FN Size Run") then begin
                    TestField("Lot No.", '');
                    TestField("Serial No.", '');
                    TestField("BET FN EAN Code", '');
                end;

                if "BET FN Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "BET FN Size Run");
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                        Validate("BET FN Size", SizesAssi_LT.Size);
                end;
                PhysInvtRecordLineFunc_LC.GetVariant_FN(Rec);
                PhysInvtRecordLineFunc_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));

            trigger OnValidate()
            var
                PhysInvtRecordLineFunc_LC: Codeunit "BET FN Phys Invt Rec Ln Func";
            begin
                if (CurrFieldNo = FieldNo("BET FN Size")) and ("BET FN Size" <> xRec."BET FN Size") then begin
                    TestField("Lot No.", '');
                    TestField("Serial No.", '');
                    TestField("BET FN EAN Code", '');
                end;

                PhysInvtRecordLineFunc_LC.GetVariant_FN(Rec);
                PhysInvtRecordLineFunc_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                PhysInvtRecordLineFunc_LC: Codeunit "BET FN Phys Invt Rec Ln Func";
            begin
                if (CurrFieldNo = FieldNo("BET FN Colour")) and ("BET FN Colour" <> xRec."BET FN Colour") then begin
                    TestField("Lot No.", '');
                    TestField("Serial No.", '');
                    TestField("BET FN EAN Code", '');
                end;

                PhysInvtRecordLineFunc_LC.GetVariant_FN(Rec);
                PhysInvtRecordLineFunc_LC.CheckChangeOK_FN(Rec, xRec);
            end;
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
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = "BET FN EAN".Code WHERE("Item No." = FIELD("Item No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PhysInvtRecordLineFunc_LC: Codeunit "BET FN Phys Invt Rec Ln Func";
            begin
                if "BET FN EAN Code" <> '' then
                    PhysInvtRecordLineFunc_LC.GetEANValues_FN("BET FN EAN Code", Rec);
            end;
        }
        field(5079221; "BET FN Created From User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created from User';
            Description = 'FN';
        }
        field(5079222; "BET FN Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
            Description = 'FN';
            Editable = false;
        }
        field(5079223; "BET FN Error Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Fehlertext';
            Description = 'FN';
        }
        field(5079224; "BET FN Loc Code Phys Invt File"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Description = 'FN';
            TableRelation = Location;
        }
        field(5079225; "BET FN Quantity Phys Invt File"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity (Phys. Invt. File)';
            Description = 'FN';
        }
        field(5079226; "BET FN EAN Code Phys Invt File"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code (Phys. Invt. File)';
            Description = 'FN';
        }
        field(5079227; "BET FN Inventory Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Zone';
            Description = 'FN';
        }
        field(5079228; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Farbtext';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079229; "BET FN Import Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Type';
            Description = 'FN';
            OptionCaption = ' ,Import File,Purch. Receipt,INVRPT';
            OptionMembers = " ","Import File","Purch. Receipt",INVRPT;
        }
        field(5079230; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN';
        }
        field(5079231; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN';
        }
        field(5079232; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN';
        }
        field(5079233; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Description = 'FN';
        }
        field(5079234; "BET FN Source Subline No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Description = 'FN';
        }
        field(5079235; "BET FN No 2"; Code[20])
        {

            CalcFormula = Lookup(Item."No. 2" WHERE("No." = FIELD("Item No.")));
            Caption = 'No. 2';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407890; "BET FN Recording Fingerprint"; Code[60])
        {
            DataClassification = CustomerContent;
            Caption = 'Recording Fingerprint';
            Description = 'FN BEM RB 28.01.2016';
        }
        field(5407891; "BET FN Orig Data PhysInvt File"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Orig. Data (Phys. Inv. File)';
            Description = 'BEM RB 28.01.2016';
        }
        field(5407892; "BET FN User Recorded"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Recorded by';
            Description = 'BEM RB 28.01.2016';
        }
    }

}
